pipeline{

    agent any

    environment{
        DOCKERIMG="maheshg98/backend:${BUILD_NUMBER}"
        PROJECT="trivia"
    }


    stages{

        stage('Build image and Push'){
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'docker-cred',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {

                    sh '''
                    echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                    docker build -t ${DOCKERIMG} .
                    docker push ${DOCKERIMG}
                    '''
                }
            }
        }

        stage('deployment'){
            steps{
              sh """

                docker compose -p ${PROJECT} --env-file /opt/secretes/.env down || true
                docker compose -p ${PROJECT} --env-file /opt/secretes/.env up -d

              """
            }
        }
    }
}
