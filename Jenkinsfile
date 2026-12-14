pipeline {
    agent any

    environment {
        APP_ENV        = 'test'
        APP_SECRET     = 'jenkins_test_secret'
        DEFAULT_URI    = 'http://localhost'
        DATABASE_URL   = credentials('symfony-database-url')
        JWT_SECRET_KEY = "${WORKSPACE}/config/jwt/private.pem"
        JWT_PUBLIC_KEY = "${WORKSPACE}/config/jwt/public.pem"
        JWT_PASSPHRASE = 'jenkins_test_passphrase'
    }

    stages {

        stage('Verification de l environnement') {
            steps {
                sh 'php -v'
                sh 'composer --version'
                sh 'php -m'
            }
        }

        stage('Recuperation du code') {
            steps {
                checkout scm
            }
        }

        stage('Installation des dependances') {
            steps {
                sh '''
                    touch .env
                    composer install --no-interaction --prefer-dist
                '''
            }
        }

        stage('Generation des cles JWT') {
            steps {
                sh 'php bin/console lexik:jwt:generate-keypair --skip-if-exists --no-interaction'
            }
        }

        stage('Verification DATABASE_URL') {
    steps {
        sh '''
            php -r '
            $url = parse_url(getenv("DATABASE_URL"));
            echo "Hote : " . ($url["host"] ?? "ABSENT") . PHP_EOL;
            echo "Port : " . ($url["port"] ?? "ABSENT") . PHP_EOL;
            echo "Base : " . ltrim($url["path"] ?? "", "/") . PHP_EOL;
            '
        '''
    }
}

        stage('Tests PHPUnit') {
            steps {
                sh 'php bin/phpunit'
            }
        }

        stage('Verification syntaxe PHP') {
            steps {
                sh '''
                    find src tests -name "*.php" -print0 | xargs -0 -n1 php -l
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline Symfony termine avec succes !'
        }

        failure {
            echo 'Echec du pipeline Symfony.'
        }

        always {
            echo 'Execution du pipeline terminee.'
        }
    }
}