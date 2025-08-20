# CodeAlpha_Task2 - Jenkins Remoting Project

This project completes the Jenkins Remoting task for CodeAlpha. It sets up a Jenkins master with multiple remote agents using Docker to demonstrate distributed builds and node isolation.

## 🎯 Task Requirements Completed

- ✅ Set up **Jenkins Remoting** to connect remote Jenkins nodes.
- ✅ Distribute build loads across different machines securely.
- ✅ Run jobs on **various architectures** remotely (simulated).
- ✅ Improve security using **node isolation** via labels.
- ✅ Gained hands-on experience with Jenkins’ **remote execution** capabilities.

## 📁 Project Structure

```
codealpha_task2/
├── Dockerfile           # Recipe to build the Jenkins agent image
├── Docker-compose.yml   # Recipe for Jenkins master
├── jenkins-pipelines/   # Folder with the Jenkins jobs
│   ├── parallel-job.Jenkinsfile
│   └── arm-job.Jenkinsfile
└── README.md            (This file)
```

## 🚀 How to Run This Project

### Prerequisites
- Docker installed on your machine
- Basic knowledge of Jenkins

### Setup Steps

1. **Build the Jenkins Agent Image:**
   ```bash
   docker build -t jenkins-ssh-agent .
   ```

2. **Create a Docker Network:**
   ```bash
   docker network create jenkins
   ```

3. **Run Agent Containers:**
   ```bash
   docker run -d --name agent-1 --network jenkins jenkins-ssh-agent
   docker run -d --name agent-2 --network jenkins jenkins-ssh-agent
   docker run -d --name agent-arm --network jenkins jenkins-ssh-agent
   ```

4. **In Jenkins UI:**
   - Add nodes pointing to `agent-1`, `agent-2`, and `agent-arm`
   - Use labels: `amd64` for the first two, `arm64` for the last one
   - Use SSH credentials (username: `jenkins`, password: `jenkins`)

## 📋 Evidence of Completion

- **Node Management Screen:** Shows all agents connected successfully.
- **Parallel Job Console Output:** Shows build steps running simultaneously on different agents.
- **ARM Job Console Output:** Shows job execution isolated to the `arm64`-labeled agent.

## 👨‍💻 Author

mohamed amine smounate
- CodeAlpha Intern
- [mohamedamine.smounate@gmail.com]