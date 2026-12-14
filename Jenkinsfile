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
                    'DEFAULT_URI=http://localhost'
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
                        credentialsId: 'symfony-database-url',
                        variable: 'DATABASE_URL'
                    )
                ]) {
                    withEnv([
                        'APP_ENV=test',
                        'APP_SECRET=jenkins_test_secret',
                        'DEFAULT_URI=http://localhost'
                    ]) {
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

        always {
            echo 'Execution du pipeline terminee.'
        }
    }
}
