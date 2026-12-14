
pipeline {
    agent any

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
        withEnv([
            'APP_ENV=test',
            'APP_DEBUG=0',
            'APP_SECRET=jenkins_test_secret',
            'DATABASE_URL=mysql://symfony:SymfonyDb2026Local@database:3306/garage?serverVersion=8.4.0&charset=utf8mb4'
        ]) {
            sh '''
                touch .env
                composer install --no-interaction --prefer-dist
            '''
        }
    }
}


        stage('Tests PHPUnit') {
            steps {
                withCredentials([
                    string(
                        //permet à Jenkins de récupérer le secret MySQL enregistrè
                        credentialsId: 'symfony-database-url',
                        
                        variable: 'DATABASE_URL'
                    )
                ]) {
                    withEnv(['APP_ENV=test']) {
                        sh 'php bin/phpunit'
                    }
                }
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
    }
}
