// Déclaration du pipeline Jenkins
pipeline {
    // Jenkins utilise un agent disponible pour exécuter le pipeline
    agent any

    // Variables d'environnement utilisées pendant l'exécution
    environment {
        APP_ENV        = 'test'
        APP_SECRET     = 'jenkins_test_secret'
        DEFAULT_URI    = 'http://localhost'

        // Récupération de l'URL de connexion MySQL depuis les Credentials Jenkins
        DATABASE_URL   = credentials('symfony-database-url')

        // Chemins des clés JWT utilisées par Symfony
        JWT_SECRET_KEY = "${WORKSPACE}/config/jwt/private.pem"
        JWT_PUBLIC_KEY = "${WORKSPACE}/config/jwt/public.pem"

        // Phrase secrète utilisée pour protéger la clé privée JWT
        JWT_PASSPHRASE = 'jenkins_test_passphrase'

        // Dépôt Docker Hub et image "latest" (la plus récente)
        DOCKER_REPO  = 'anissabr/api_symfony'
        DOCKER_IMAGE = "${DOCKER_REPO}:latest"

        // Adresse du serveur AWS
        AWS_HOST = '13.53.205.152'
    }

    stages {

        // Étape 1 : Vérification de l'environnement Jenkins
        stage('Verification de l environnement') {
            steps {
                sh 'php -v'
                sh 'composer --version'
                sh 'php -m'
            }
        }

        // Étape 2 : Récupération du code source depuis GitHub
        stage('Recuperation du code') {
            steps {
                checkout scm
            }
        }

        // Étape 3 : Installation des dépendances du projet Symfony
        stage('Installation des dependances') {
            steps {
                sh '''
                    # Crée un fichier .env si celui-ci est absent
                    touch .env

                    # Installe les dépendances définies dans composer.json
                    composer install --no-interaction --prefer-dist
                '''
            }
        }

        // Étape 4 : Génération des clés JWT nécessaires aux tests
        stage('Generation des cles JWT') {
            steps {
                sh 'php bin/console lexik:jwt:generate-keypair --skip-if-exists --no-interaction'
            }
        }

        // Étape 5 : Exécution des tests automatisés PHPUnit
        stage('Tests PHPUnit') {
            steps {
                sh 'php bin/phpunit'
            }
        }

        // Étape 6 : Vérification de la syntaxe des fichiers PHP
        stage('Verification syntaxe PHP') {
            steps {
                sh '''
                    # Recherche les fichiers PHP dans src et tests
                    # Vérifie leur syntaxe avec php -l
                    find src tests -name "*.php" -print0 | xargs -0 -n1 php -l
                '''
            }
        }

        // Étape 7 : Construction de l'image Docker de l'application
        stage('Construction image Docker') {
            // Uniquement sur la branche "jenkins" (remplace par 'main' plus tard)
            when { branch 'jenkins' }
            steps {
                // Deux étiquettes : "latest" et le numéro du build (retour arrière possible)
                sh 'docker build -t $DOCKER_IMAGE -t $DOCKER_REPO:${BUILD_NUMBER} .'
            }
        }

        // Étape 8 : Connexion à Docker Hub avec le jeton enregistré dans Jenkins
        stage('Connexion Docker Hub') {
            when { branch 'jenkins' }
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKERHUB_USERNAME',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        echo "$DOCKERHUB_TOKEN" | docker login \
                            --username "$DOCKERHUB_USERNAME" \
                            --password-stdin
                    '''
                }
            }
        }

        // Étape 9 : Envoi de l'image sur Docker Hub
        stage('Publication sur Docker Hub') {
            when { branch 'jenkins' }
            steps {
                sh '''
                    docker push $DOCKER_IMAGE
                    docker push $DOCKER_REPO:${BUILD_NUMBER}
                '''
            }
        }


        // Étape 10 : Déconnexion de Docker Hub
        stage('Deconnexion Docker Hub') {
            when { branch 'jenkins' }
            steps {
                sh 'docker logout'
            }
        }

        // Étape 11 : Déploiement sur le serveur AWS en SSH
        stage('Deploiement AWS') {
            when { branch 'jenkins' }
            steps {
                withCredentials([sshUserPrivateKey(
                    credentialsId: 'aws-ssh',
                    keyFileVariable: 'SSH_KEY',
                    usernameVariable: 'SSH_USER'
                )]) {
                    // Le serveur télécharge la nouvelle image puis remplace
                    // uniquement le conteneur "back" (base et proxy intacts)
                    sh '''
                        ssh -o StrictHostKeyChecking=accept-new -i "$SSH_KEY" $SSH_USER@$AWS_HOST \
                            "cd ~/app && docker compose pull back && docker compose up -d --no-deps back"
                    '''
                }
            }
        }
    }

    // Actions exécutées après la fin du pipeline
    post {

        // Exécuté si toutes les étapes sont réussies
        success {
            echo 'Pipeline Symfony termine avec succes !'
            echo "Image publiee : ${DOCKER_REPO}:latest et ${DOCKER_REPO}:${BUILD_NUMBER}"
            echo "Application disponible sur http://${AWS_HOST}/api/cars"
        }

        // Exécuté si une étape échoue
        failure {
            echo 'Echec du pipeline Symfony.'
            echo 'Le deploiement ne sera pas execute si une etape precedente echoue.'
        }


        // Exécuté dans tous les cas : succès ou échec
        always {
            echo 'Execution du pipeline terminee.'
        }
    }
}