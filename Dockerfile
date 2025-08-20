FROM openjdk:21-jdk-bookworm

# Install SSH server
RUN apt-get update && apt-get install -y openssh-server

# Create jenkins user
RUN useradd -m -d /home/jenkins -s /bin/bash jenkins

# Create symbolic links to make java available in standard PATH
RUN ln -sf /usr/local/openjdk-21/bin/java /usr/bin/java
RUN ln -sf /usr/local/openjdk-21/bin/javac /usr/bin/javac
RUN ln -sf /usr/local/openjdk-21/bin/jshell /usr/bin/jshell
RUN ln -sf /usr/local/openjdk-21/bin/jstack /usr/bin/jstack

# Set password
RUN echo "jenkins:jenkins" | chpasswd

# Create SSH directory
RUN mkdir -p /var/run/sshd

# Fix permissions
RUN chown -R jenkins:jenkins /home/jenkins

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]