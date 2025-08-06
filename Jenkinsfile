pipeline {
    agent any

    environment {
        CONFIGURATION = 'Release'
        DOTNET_ROOT = tool name: 'dotnet-sdk-8.0', type: 'com.cloudbees.jenkins.plugins.customtools.CustomTool'
    }

    stages {
        stage('Build') {
            steps {
                dir('IISDeployApp') {
                    bat '"%DOTNET_ROOT%\dotnet.exe" build -c %CONFIGURATION%'
                }
            }
        }

        stage('Publish') {
            steps {
                dir('IISDeployApp') {
                    bat '"%DOTNET_ROOT%\dotnet.exe" publish -c %CONFIGURATION% -o ../published'
                }
            }
        }

        stage('Deploy to IIS') {
            steps {
                bat 'powershell.exe -File deploy.ps1'
            }
        }
    }
}