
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
    }

    // Définition des différentes étapes du pipeline
    stages {

        // Étape 1 : Vérification de l'environnement Jenkins
        stage('Verification de l environnement') {
            steps {
                // Affiche la version de PHP
                sh 'php -v'

                // Vérifie la version de Composer
                sh 'composer --version'

                // Affiche les extensions PHP installées
                sh 'php -m'
            }
        }

        // Étape 2 : Récupération du code source depuis GitHub
        stage('Recuperation du code') {
            steps {
                // Récupère le code de la branche sélectionnée par Jenkins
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
                // Génère les clés si elles n'existent pas déjà
                sh 'php bin/console lexik:jwt:generate-keypair --skip-if-exists --no-interaction'
            }
        }

        // Étape 5 : Exécution des tests automatisés PHPUnit
        stage('Tests PHPUnit') {
            steps {
                // Lance les tests du projet Symfony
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

        // Étape 7 : Construction de l'image Docker après validation des tests
        stage('Construction image Docker') {
            steps {
                // Construit l'image à partir du code récupéré dans WORKSPACE
                sh 'docker build -t api_symfony-app:latest .'
            }
        }

        // Étape 8 : Déploiement de l'application Symfony
        stage('Deploiement Docker') {
            steps {
                // Met à jour le conteneur Symfony avec l'image construite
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
            echo 'Application deployee sur http://localhost:8082'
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