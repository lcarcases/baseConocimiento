#### Instalación de docker en ubuntu: 

 1-) Instalar docker: 
   1.1-) Instrucciones de instalación:
              https://docs.docker.com/engine/install/ubuntu/
              
   1.2-) Para que no tengas que ejecutar los comandos de docker con sudo, añade tu usuario al grupo de docker con el siguiente comando: 
   
               `sudo usermod -aG docker lisandro` 
               
   El comando anterior añade el usuario `lisandro` al grupo `docker`, pero para que tome efecto el cambio, debemos ejecutar el siguiente comando:

              `newgrp docker`

#### Comandos generales:

-- Listar todas tus imágenes 

```
docker images
```

-- Crear un contenedor que se ejecute en background

docker run -it -d <nombre_imagen>

 Ejemp:
 `docker run -it -d seguridad

-- Listar los contenedores que se están ejecutando

   `docker ps`

-- Ingresar a un contenedor

 `docker exec -it <container_id> sh

 Ejemp:
 `docker exec -it e01b83c64b45 sh

- Instalación de docker en ubuntu:

  1-) Instalar docker: 
 
   1.1-) Instrucciones de instalación:

   https://docs.docker.com/engine/install/ubuntu/

          1.2-) Para que no tengas que ejecutar los comandos de docker con sudo,
  añade tu usuario al grupo de docker con el siguiente comando:

  sudo usermod -aG docker lisandro

  2-) Instala docker machine

      Instrucciones:
          
          https://docs.docker.com/machine/install-machine/ 

  3-) Instalar docker compose

      Instrucciones:

          https://docs.docker.com/compose/install/


- Iniciar Docker:

    sudo systemctl start docker

- Crear un docker con los archivos de tu proyecto:

    1-) Te paras en la carpeta del proyecto y luego ejecutas(Nota: incluye el punto al final):

```
sudo docker build -t nombre_del_container .
```

- Ingresar a un docker:

```
sudo docker run -it nombre_del_container
```


Nota1: Si quieres ejecutarlo en backgound sin meterte al docker añade la opción -d:

```
sudo docker run -it -d nombre_del_container
```

Nota2: Ingresar a un container que está ejecutándose en backgroud ejecuto:

```
sudo docker exec -it hash_del_docker sh
```

         Nota3: Hacer que una url interna de docker apunte a una url de mi maquina

            Por ejemplo: Si desde mi navegador quiero acceder a una aplicacion node dentro de mi
                         docker, ejecuto el siguiente comando

            sudo docker run -it -p 3000:3000 superawesomecontainer

            Aquí estoy diciendo al momento de iniciar mi máquina que el puerto 3000 de mi docker apunte al       puerto 3000 de mi máquina , entonces al poner en mi navegador localhost:3000, esto me va a               redireccionar a la aplicación que se esté ejecutando en el puerto 3000 dentro de mi docker 
            
         Nota: Limitar los recursos de la máquina anfitriona de los que puede hacer uso un contenedor 
         
         docker run --cpus=1 --memory=512m <image-name>


- Conocer los Docker que se están ejecutando en background

   sudo docker ps

   Nota: si quiero mostrar mis contenedores aunque no se estén ejecutando en este momento, ejecuto

   sudo docker ps -a 

   Nota: Mostrar todos los procesos, inclusos los de contenedores que se estan ejecutando

     ps -fea

     Luego si quiero matar el proceso de un contenedor, ejecuto: 

      sudo docker kill id_proceso

- Parar la ejecución de un docker

   sudo docker stop hash_del_docker

- Instalar docker-compose 

1-) sudo curl -L https://github.com/docker/compose/releases/download/1.21.2/docker-compose-`uname -s`-`uname -m` -o /usr/local/bin/docker-compose

2-) sudo chmod +x /usr/local/bin/docker-compose

3-) docker-compose --version

Una vez instalado hago el build:

```
sudo docker-compose build
``` 
 ó
```
sudo docker-compose up --build
```

  sudo docker-compose run -p 3000:3000 smart-brain-api

- Parar cualquier docker-compose que tengamos ejecutando con el fin de evitar conflictos

   sudo docker-compose down
   
-- Ingresar a uno de los contenedores creados con docker-compose

   docker-compose exec nombre_app bash

   El nombre_app es que pusiste dentro del docker-compose.yaml en la sección de *services:*
   
   Ejemp:
   
   docker-compose exec app-csv bash

   docker-compose exec php-fpm bash

- Conocer los metadatos de un contenedor (Regresa un json con todos los metadatos del json)

    sudo docker inspect id_contenedor
               ó
    sudo docker inspect nombre_contenedor

    Nota: Para buscar algo especifico dentro del json, por ejemplo, el contenido de Env:

        sudo docker inspect -f '{{ json .Config.Env }}' nombre_contenedor
         
- Renombrar un contenedor

    sudo docker rename nombre_actual_contenedor nombre_nuevo_contenedor

- Eliminar un contenedor

    sudo docker rm nombre_contenedor

- El siguiente comando me crea un contenedor con la version 14:04 de ubuntu y me abre en una consola de bash
 para que ya pueda usar el ubuntu. El --rm significa que cuando de exit en la consola, el contendor se
 elimina en automático

   sudo docker container run --rm -it ubuntu:14:04 bash

- Listar los contenedores que tengo:

  sudo docker ps -a

- Ingresar a contenedores nginx que están montados sobre alpine:

   docker exec -it NGINX_container_ID sh

  Ejemplo: docker exec -it bigfoot_nginx_1 sh

  Nota: Observar que se ingresa con sh, no con bash

- Nginx y docker:

   https://www.nginx.com/blog/deploying-nginx-nginx-plus-docker/
   
- Comandos de red
      
     - Lista las redes que están configuradas
         
        docker network ls
        
     - Para inspeccionar una red y los contenedores que están asociados a ella
     
          docker network inspect nombre_red
        
        
     - Desconectar una red:
     
         docker network disconnect network_id
         
-- Comunicacion docker container con la máquina host:

    https://stackoverflow.com/questions/24319662/from-inside-of-a-docker-container-how-do-i-connect-to-the-localhost-of-the-mach
    
-- En ubuntu como no puedes usar host.docker.internal por defecto para referirte a la  ip de  la máquina host tienes que hacer lo siguiente para determinar como un contenedor puede alcanzar la maquina anfitriona (ESto aplica cuando estás usando una red definida por ti dentro de tu docker-compose.yaml que hereda del network bridge(ejemp:bigfoot_laravel), usa el comando docker network ls para validar esto):

Desde la máquina anfitriona ejecuta el siguiente comando:
        
            sudo ip addr show docker0
            
La ip es donde dice: inet 172.17.0.1/16 brd 172.17.255.255 scope global docker0
            
En este caso la ip a la que van hacer referencia los contenedores conectados a la red bigfoot_laravel para comunicarse con cualquier servicio que esté ejecutándose en la máquina anfitriona es 172.17.0.1
            
Por tanto si una de esas aplicaciones que está dockenizada es de laravel y quiere conectarse a la BD bigfoot que reside en un postgres de la máquina anfitriona, el .env quedaría de la siguiente manera:
            
            DB_CONNECTION=pgsql
            DB_HOST=172.17.0.1
            DB_PORT=5432
            DB_DATABASE=bigfoot
            DB_USERNAME=postgres
            DB_PASSWORD=postgres
            
-- Tener mucho cuidado en los volumenes que configuras en docker-compose porque sobreescribe todo lo que copies en el dockerfile dentro del contenedor. Me pasó en el proyecto de scrappingStocks, resulta que en el proyecto del git no tiene node_modules, por lo tanto al descargarlo viene sin el node_modules y aún cuando en el dockerfile copiaba el package.json y durante el docker-compose build se generaba el node_modules en el contenedor, esta carpeta se eliminaba al momento que docker-compose pasaba por la siguiente linea del docker-compose:
   
     volumes:
       - ./:/var/www/html/localhost/scrappingStocks 
       
ya que el proyecto descargado de github no cuenta con node_modules. Esto ocurre porque esta última orden del docker-compose sobreescribe cualquier cosas que hayas indicado en el dockerfile y tiene que ver con el orden en el que se ejecutan las instrucciones, primero se ejecuta el dockerfile y luego el volumen indicado en el docker-compose.
Tuve que comentar la linea del volumen del docker-compose porque al momento de decir docker-compose up -d me salia un error que decía no encontraba ningún módulo (Ejm: mongoose)
   
-- Para ver las métricas (CONTAINER_ID, NAME, MEM USAGE, MEM %, PIDS) de consumo de los contenedores que tienes activos ejecuta el siguiente comando

   docker stats
   
   Para ver las estadisticas de un contenedor en específico:
   
   docker container stats <container-name-or-id>
   
-- En relación a NGINX y php-fpm en un docker compose:

   NGINX sólo reconoce  fastcgi_pass php:9000; cuando configuras FROM php:8.0-fpm en el dockerfile de php
   en caso contrario si usas culaquier otra imagen que no sea de fpm te va dar un error como el siguiente:
   
   nginx host not found in upstream "php-fpm"
   
-- Generar imagenes sin que tenga en cuenta la caché:

 docker build --no-cache -t micro-common .

-- Tagear una imagen local a un repo de docker hub y subir los cambios de la imagen al
   repo de docker hub:

 1-) docker tag micro-common dgtic/micro-common
 
 2-) docker push dgtic/micro-common
 
 -- Actualizar un pod con las imagenes actualizadas en el register container

   kubectl rollout restart deployment micro-ppb-depl
 
- Eliminar imágenes por id:

  docker rmi image_id_1 image_id_2

  y para forzar la eliminación podemos ejecutar el siguiente comando:

   docker rmi -f <image_id_or_name>

  
- Eliminar todas aquellas imágenes que no se estén usando (útil para liberal espacio):

  docker system prune
  
  https://docs.docker.com/engine/reference/commandline/system_prune/
  
  
-- Verificar los tamaños de las imágenes y el espacio que ocupan en disco

   - El siguiente comando muestra lo que ocupa cada contenedor en disco y
     sirve para detectar si algún contenedor está ocupando espacio desproporcionadamente:
   
     docker ps -s
     
   - El siguiente comando muestra métricas generales del espacio que ocupan las imágenes,
     los contenedores y los volúmenes:
   
     docker system df
     
     
-- Abrir tunel para que una app dockenizada pueda interactuar con minikube

ssh -i $(minikube ssh-key) docker@$(minikube ip) -L 0.0.0.0:32653:0.0.0.0:32653


 Nota: En este caso el puerto 32653 es por donde escucha el api gateway kong que es el punto de entrada a mi cluster
       Una vez que haces esto en ejecutas el comando netstat -nlt y debes ver lo siguiente:
       
       Proto  Recib Enviad   Dirección local         Dirección remota       Estado      
       tcp     0              0 0.0.0.0:32653           0.0.0.0:*           ESCUCHAR

 Referencia: https://stackoverflow.com/questions/61990418/unable-to-access-application-through-minikube-tunnel

-- How docker use cgroups and namespaces of Ubuntu ?

Docker uses **cgroups** (control groups) and **namespaces**, which are features of the Linux kernel, to isolate and manage containerized applications. These mechanisms enable Docker to provide process isolation, resource control, and security while running containers. Here's how they work:


1. **Namespaces: Process Isolation**

Namespaces isolate processes so that a container operates as if it has its own independent system. This creates the illusion that each container is running on its own operating system. Docker uses the following namespaces:

- **PID (Process ID) Namespace**: Isolates the process tree of a container so that processes in one container cannot see or affect processes in another.
- **UTS (UNIX Timesharing System) Namespace**: Allows a container to have its own hostname and domain name, independent of the host system.
- **Network Namespace**: Provides isolated network interfaces for each container, giving each container its own IP address, routing tables, and firewall rules.
- **Mount Namespace**: Gives each container its own view of the file system, so changes to the filesystem in one container do not affect others.
- **IPC (Interprocess Communication) Namespace**: Isolates shared memory segments and semaphores, preventing IPC mechanisms from being shared between containers.
- **User Namespace**: Maps user and group IDs inside a container to different IDs on the host, providing an additional layer of security.

2. **Control Groups (cgroups): Resource Management**

cgroups allow Docker to control and limit the resource usage (CPU, memory, disk I/O, etc.) of containers. This ensures fair resource distribution and prevents any single container from consuming too many resources.

- **CPU Control**: Limits the amount of CPU resources a container can use.
    - For example, Docker might use `cpu.shares` or `cpu.cfs_quota_us` to limit CPU time.
- **Memory Control**: Restricts the maximum amount of memory a container can consume.
    - For example, Docker sets memory limits using `memory.limit_in_bytes`.
- **Block I/O Control**: Controls disk I/O bandwidth to ensure fair sharing of the storage subsystem.
- **Network Control**: Restricts network bandwidth (less commonly used directly via Docker).

Each container runs in its own cgroup, and Docker uses these cgroups to monitor and enforce the resource limits defined in the container configuration.

3. **How Docker Leverages cgroups and Namespaces on Ubuntu**

Ubuntu, like other Linux distributions, includes cgroups and namespaces in the Linux kernel. Docker interfaces with these features through the **container runtime** (e.g., `containerd` or `runc`) and the Linux API.

- **When a container is started**:
    
    1. **Namespace Setup**:
        - Docker creates new namespaces for the container using system calls like `clone()` or `unshare()`.
        - These namespaces isolate processes, network interfaces, and filesystems for the container.
    2. **cgroup Configuration**:
        - Docker sets up a new cgroup for the container, configuring resource limits and quotas based on the container configuration.
    3. **Process Execution**:
        - Docker uses the configured namespaces and cgroups to start the container's main process, ensuring isolation and resource control.
- **On Ubuntu**:
    
    - cgroups are managed under `/sys/fs/cgroup/`.
    - Namespace configurations can be explored using tools like `lsns` and `/proc/<pid>/ns`.

---

### 4. **How to Explore Docker's Use of cgroups and Namespaces**

- **List Namespaces for a Running Container**:
    
    `docker inspect <container_id>`
    
    You can view the PID of the container's main process, then check its namespaces:
    
    bash
    
    Copiar código
    
    `lsns | grep <PID>`
    
- **Check cgroup Settings for a Container**: Find the container's cgroup using:
    
    bash
    
    Copiar código
    
    `cat /proc/<container_pid>/cgroup`
    
    Then, explore the cgroup hierarchy in `/sys/fs/cgroup/`.
    
 - **Monitor Resource Usage**: Use the `docker stats` command to monitor real-time resource usage:

```
docker stats
```

Summary

Docker utilizes **cgroups** to enforce resource limits and **namespaces** to isolate container environments. These features, integrated into the Linux kernel, form the backbone of Docker's lightweight virtualization. On Ubuntu, Docker uses these kernel features directly via system calls, making it efficient and robust.



-- Conectarse a un servicio web ejecutandose en una ip en lugar de un dominio 

    Ejemp: [http://10.1.35.193:8041/api/rules/execute

    1-) En nuestro .env de laravel colocamos lo siguiente: 
      
        MOTOR_REGLAS_URL="http://host.docker.internal:8041/api/rules/execute"
   
	2-) Luego en nuestro host machine en el firewall de linux habilitamos el puerto 8041 en nuestro caso: 
	
	# Check if firewall is active
	   sudo ufw status 
	   
	# If active, allow port 8041
	 sudo ufw allow 8041/tcp 
	 
	 3-) Luego en nuestro host machime hacemos un tunnel o proxy hacia la ip y puerto que queremos conectarnos, esto lo hacemos mediante socat: 
	 
     socat TCP-LISTEN:8041,fork,reuseaddr,bind=0.0.0.0  TCP:10.1.35.193:8041 &