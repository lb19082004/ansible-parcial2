FROM ubuntu:24.04

# Instalar paquetes necesarios
RUN apt update && apt install -y openssh-server sudo python3 nginx

# Crear usuario ansible con sudo
RUN useradd -ms /bin/bash ansible && echo 'ansible:ansible' | chpasswd && adduser ansible sudo

# Crear carpeta de SSH
RUN mkdir /var/run/sshd

# Exponer puertos SSH y HTTP
EXPOSE 22 80

# CMD para iniciar SSH y nginx juntos
CMD service ssh start && nginx -g 'daemon off;'