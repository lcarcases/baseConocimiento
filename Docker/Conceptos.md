-- Entrypoint Vs CMD in Dockerfile

Referencia: https://programacionymas.com/blog/docker-diferencia-entrypoint-cmd

In a Dockerfile, **`ENTRYPOINT`** and **`CMD`** both define what command or application should run when a container starts. However, they serve slightly different purposes and work together in flexible ways. Here’s the breakdown:In a Dockerfile, ENTRYPOINT and CMD both define what command or application should run when a container starts. However, they serve slightly different purposes and work together in flexible ways. Here’s the breakdown:

### **1. CMD** – Default Command

- **Purpose**: Provides **default** arguments or commands to execute when the container starts.
    
- **Overridable**: When you run the container (`docker run`), the user can **override** the `CMD` by specifying a command directly.
    
- **Format**:
    
 Shell form (executes in `/bin/sh -c`):
        
```
CMD echo "Hello World"
```
        
   Exec form (recommended – executes directly as a command):

```
CMD ["echo", "Hello World"]   
```
 
- **Example**:

```
FROM ubuntu 
CMD ["sleep", "10"]
```
 
 Running this:

```
docker run mycontainer
```
    
   Sleep 10 is executed.  
    
However, if you do:

```
docker run mycontainer echo "Override CMD"
```
    
   echo "Override CMD"  overrides the default CMD.
    

---

### **2. ENTRYPOINT** – Fixed Command

- **Purpose**: Specifies a **fixed, mandatory** executable that will always run when the container starts.
    
- **Non-overridable**: `ENTRYPOINT` cannot be fully overridden by the user, but additional parameters can be passed to it.
    
- **Format**:
    
 Shell form (executes in `/bin/sh -c`):

```
    ENTRYPOINT echo "Running..."
```

   Exec form (recommended – directly executed):

```
ENTRYPOINT ["echo", "Running..."]
```
        
- **Example**:

```
 FROM ubuntu 
 ENTRYPOINT ["ping"] 
 CMD ["google.com"]
```
    
 Running this:

```
docker run mycontainer
```


   ➝ Runs `ping google.com`.  

 If you try:

```
docker run mycontainer example.com
```

➝ Runs `ping example.com`.
    

---

### **Key Differences**

|Feature|ENTRYPOINT|CMD|
|---|---|---|
|**Purpose**|Defines a **fixed, non-optional** command|Defines a **default, overridable** command|
|**Overridable**|Cannot be fully overridden|Fully overridable by `docker run <command>`|
|**Best Use Case**|Mandatory processes (e.g., `nginx`, `java`)|Default arguments or scripts|
|**Exec vs Shell**|Prefer **exec** form for consistency|Supports **both shell and exec** forms|
|**Parameters Passing**|Uses `CMD` or `docker run` args|Overwritten by `docker run`|

---

### **How They Work Together**:

- **ENTRYPOINT** is the main executable.
    
- **CMD** supplies default arguments to the entrypoint.
    
- If both are defined:

```
  ENTRYPOINT ["ping"] 
  CMD ["google.com"]
```

    
 ➝ Runs `ping google.com` by default.
    
- To override:

```
docker run mycontainer example.com
```
    
➝ Runs `ping example.com`.
    

---

### **When to Use What**:

- **Use `ENTRYPOINT`** when your container should always run a specific executable (like `nginx` or `java`).
- **Use `CMD`** when you want to provide default arguments that the user can easily override.
- **Combine both** for flexibility:
    - `ENTRYPOINT` to define the fixed application.
    - `CMD` to define default arguments.

Examples:

**1. Nginx (Web Server)**

Nginx should always start the web server process when the container runs.

**Dockerfile**:

```
FROM nginx:alpine
COPY ./nginx.conf /etc/nginx/nginx.conf
ENTRYPOINT ["nginx", "-g", "daemon off;"]

```

- **Why**:  
    `nginx -g "daemon off;"` ensures Nginx runs in the foreground, keeping the container alive.
- **Override Example**:

```
docker run my-nginx-container nginx -T
```

➝ Prints the nginx configuration (`-T`).

**2. Java (JAR Application)**

Run a specific `.jar` file for Java-based applications.

**Dockerfile**:

```
FROM openjdk:17-jdk-alpine
COPY myapp.jar /usr/src/myapp/myapp.jar
WORKDIR /usr/src/myapp
ENTRYPOINT ["java", "-jar", "myapp.jar"]
```

- **Why**:  
    This ensures that the Java app (`myapp.jar`) always launches when the container starts.
- **Override Example**

```
docker run my-java-container --server.port=8081
```

➝ Passes additional arguments to the `java` command.

**3. Redis (In-Memory Database)**

Redis should always start as the main process.

**Dockerfile**:

```
FROM redis:alpine
ENTRYPOINT ["redis-server"]
```

- **Why**:  
    `redis-server` is the main executable. It runs the Redis database.
- **Override Example**

```
docker run my-redis-container redis-cli
```

**4. Postgres (Relational Database)**

Postgres must start the database server when the container launches.

**Dockerfile**:

```
FROM postgres:16-alpine
ENV POSTGRES_USER=myuser
ENV POSTGRES_PASSWORD=mypassword
ENV POSTGRES_DB=mydatabase
ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["postgres"]
```

- **Why**:  
    `docker-entrypoint.sh` is the official Postgres entrypoint script that initializes the database, applies configurations, and starts the server.
- **Override Example**

```
docker run my-postgres-container postgres --version
```

➝ Returns the version instead of starting the DB.

**Key Takeaways**:

- **Nginx**: Needs `daemon off;` to keep the container running.
- **Java**: Runs a JAR file directly.
- **Redis**: Simple `redis-server` as entrypoint.
- **Postgres**: Uses a script to handle complex initialization.



-- **Working directory**:  Determines the point from which relative pathnames are
interpreted.