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

        // Nom de l'image Docker Hub
        DOCKER_IMAGE = 'anissabr/api_symfony:latest'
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

        // Étape 4 : Génération des clés JWT nécessaires à l'application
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
            steps {
                sh 'docker build -t $DOCKER_IMAGE .'
            }
        }

        // Étape 8 : Connexion et publication de l'image sur Docker Hub
        stage('Publication sur Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKERHUB_USERNAME',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        # Connexion à Docker Hub avec le token Jenkins
                        echo "$DOCKERHUB_TOKEN" | docker login \
                            --username "$DOCKERHUB_USERNAME" \
                            --password-stdin

                        # Envoi de l'image Docker sur Docker Hub
                        docker push $DOCKER_IMAGE

                        # Déconnexion de Docker Hub
                        docker logout
                    '''
                }
            }
        }

        // Étape 9 : Déploiement local avec Docker Compose
        stage('Deploiement Docker local') {
            steps {
                sh '''
                    docker compose \
                        -p api_symfony \
                        -f /workspace/API_SYMFONY/compose.yaml \
                        up -d --no-build --no-deps app
                '''
            }
        }
    }

    // Actions exécutées après la fin du pipeline
    post {

        // Exécuté si toutes les étapes sont réussies
        success {
            echo 'Pipeline Symfony termine avec succes !'
            echo "Image publiee sur Docker Hub : ${DOCKER_IMAGE}"
            echo 'Application disponible sur http://localhost:8082'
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
