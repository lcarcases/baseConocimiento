-- **Gateways:**

Gateways tienen al menos dos interfaces de red, una de cara a las redes internas de una organización y las otras de cara a las redes externas o internet. Su función es redirigir el tráfico desde el interior de una red hacía el exterior.

-- **Subnet:**

Si el paquete es dirigido a un host al interior de la misma subnet que el host que envía entonces la subnet hace uso de la mac address para enviar el paquete directamente a la máquina de destino

El router hace uso de la subnet mask para saber si la ip de destino pertenece a su misma red o a una externa.

Si tu aplicación está en una subnet y tu BD en otra, lógicamente el tráfico entre tu aplicación web y el servidor de BD va a a pasar por uno o varios routers, y si alguno de esos router está congestionado de tráfico puede ser una de las razones para que tu aplicación tenga una mayor latencia.
En esos casos igual y sería conveniente perdirle a infraestructura si puede colocar el servidor de BD en la misma subnet que el servidor de apliaciones para que de este modo la comunicación entre ambos servidores sea más directa

-- **HTTP 1.1 vs HTTP 2**

![[http1 vs http2.png]]

-- **TLS 1.2 vs TLS 1.3**

Cuando usamos TLS 1.2, una vez que se establece la conexión (flechas grises), vemos como viene la parte de negociar el cifrado que van a usar para mandarse la información (flechas verdes), durante las dos primeras es para negociar que cifrado van a usar y las dos últimas pues se comparten las llaves de cifrado que van a estar usando. Finalmente se manda el request encriptado y se recibe una respuesta por parte del servidor (líneas moradas).

![[tls_1_2.png]]

En la versión TLS 1.3 se logró reducir los 4 pasos anteriores en dos, donde la negociación y el envío de las llaves públicas de cifrado ocurre en estos dos pasos (líneas verdes) lo cual puede ahorrar tiempos, sobre todo si el server y el cliente se encuentran lejos el uno del otro. Y es por esta razón que TLS 1.3 es más rápido que TLS 1.2

![[tls_1_3.png]]

Cuaindo se usa http 3 sobre el protocolo QUIC, el handshake para establecer la conexión y el intercambio de llaves públicas de cifrado ocurren al mismo tiempo (flechas verdes) por tanto es aún más rápido todo este proceso de conexión e intercambio de llaves de cifrado

![[tls_http_3_over_quick.png]]

### Sockets:

   - When a process listens on an IP/Port it produces a socket
   - Socket is a file (at least in linux)
   - The process owns the socket
   - Can be shared during fork

  **SYN AND ACCEPT QUEUE**

   - When a socket (Listening socket) is created we get two queues with it (SYN and Accept Queue)
   - SYN Queue, stores incoming SYNs
   - Accept Queue, stores completed connections
   - The size of the queues is determined by the backlog
![[queue size.png]]
   - Not really queues but hash tables

![[process socket queues.png]]

**Receive and Send Queue:**

- Completed connections are placed in the accept queue
- When a process “accepts” a connection is created 
![[accept function.png]]
    Nota: Esta llamada aunque no la hecmos directamente nosotros, sí la hace el framework o tecnología de backend que estemos usando. Y es muy importante porque evita que el  "Accept Queue" se llene repentinamente.
    
- Accept returns a file desc for the connection
- Two new queues created with the connection 
- Send queue stores connection outgoing data
- Receive queue stores incoming connection data

Una vez que es creada la conexión y la aplicación backend acepta dicha conexión, se genera lo que se conoce como File Descriptor que representa una conexión y  se crean otras dos nuevas Queues en las que se almacena la información que se recibe del cliente (Receive Queue) y la que se va a envíar al cliente (Send Queue)

![[process send and receive queue.png]]

**Connection Stablishment:**

1. Kernel creates a socket & two queues SYN and Accept
2. Client Kernel sends a SYN
3. Server Kernel adds to SYN queue, replies with SYN/ACK
4. Client Kernel replies with ACK
5. Server Kernel finish the connection
6. Server Kernel removes SYN from SYN queue
7. Server Kernel adds full connection to Accept queue
8. Backend accepts a connection, removed from accept queue
9. A file descriptor is created for the connection

![[connection stablishment.png]]

**Send and Receive Queue:** 

Una vez que la aplicación backend acepta la conexión que está en el *Accept Queue* , la elimina de esta y se crea un *File Descriptor* que representa la conexión, a partir de aquí el kernel toda la información que recibe del cliente lo guarda en el *Receive Queue* para ser posteriormente leíada por la aplicación backend. Mientras que toda la información que la apliación quiere enviar al cliente, se la pasa al kernel y este la guarda en la *Send Queue*.

- Client sends data on a connection
- Kernel puts data in receive queue
- Kernel ACKs (may delay) and update window
- App calls read to copy data

En la imagen a continuación vemos como el cliente envía datos al servidor, esos datos son almacenados por el kernel en el *Receive buffer* , una vez aquí ,  el kernel confirma al cliente que recibió la info (ACK). La aplicación backend invoca el método *read* para leer los datos del *Receive buffer* y copia la información del espacio de Mm del Kernel al de la aplicación.

![[receive buffers.png]]

En la siguiente imagen vemos como cuando la aplicación backend quiere enviar info al cliente ejecuta el método send para copiar la información del espacio de Mm de la aplicación al del Kernel en el *Send Buffer* que luego el kernel lee y manda al cliente quien finalmente confirma de recibida la info (ACK)

![[send buffer.png]]

Si backend es lento leyendo la info del *Receive Buffer* , el cliente por consiguiente disminuye la velocidad con la que envía información y esto hace que aumente la latencia.


-- **Differences between Web Sockets and  Unix Sockets**

WebSockets and Unix sockets serve different purposes and operate at different levels of communication, although both facilitate inter-process communication (IPC). Here’s a breakdown of their differences:

1. **Definition and Scope**

- **WebSockets**
    
    - A **bidirectional communication protocol** over the internet that enables persistent, full-duplex communication between a client (usually a browser) and a server.
    - Operates at the **application layer (Layer 7)** and is typically used for **real-time web applications** (e.g., chat apps, live notifications).
    - Works over **TCP** and **HTTP(S)**.
    - Cross-platform (client and server can reside on different machines).
- **Unix Sockets**
    
    - A **mechanism for inter-process communication (IPC)** on the **same machine (localhost)**.
    - Operates at the **transport layer (Layer 4)** and is used for **local communication** between processes.
    - Bypasses the network stack for faster communication compared to TCP/IP.
    - Limited to **local systems** (does not work across the internet).

---

2. **Use Cases**

- **WebSockets**
    
    - Real-time web apps (chat, notifications, live updates).
    - Multiplayer online games.
    - Collaborative tools (Google Docs).
    - Streaming data from the server to clients.
- **Unix Sockets**
    
    - Fast IPC between local processes (e.g., **Nginx to PHP-FPM**, databases, or microservices on the same server).
    - Used by **databases** like **PostgreSQL** and **Redis** for local access.
    - Communication between **local server components** (e.g., web server and application server).

---

3. **Performance**

- **WebSockets**
    
    - Slightly slower due to the overhead of HTTP(S) and network layers.
    - Requires encryption (TLS/SSL) for security over the internet.
    - Latency is higher compared to Unix sockets.
- **Unix Sockets**
    
    - Extremely fast due to **low overhead** (no network stack).
    - Ideal for **high-speed, low-latency** communication between processes on the same machine.
    - More efficient than TCP/IP for local services.

---

4. **Security**

- **WebSockets**
    
    - Exposed to the internet, requiring **TLS encryption** and **security measures**.
    - Vulnerable to **man-in-the-middle attacks** if not secured.
- **Unix Sockets**
    
    - Not exposed to the network, thus inherently **more secure**.
    - Only processes on the same machine can access it, minimizing attack surface.

---

5. **Implementation Example**

**WebSockets** (Node.js server):

```
const WebSocket = require('ws');
const server = new WebSocket.Server({ port: 8080 });

server.on('connection', socket => {
    socket.on('message', message => {
        console.log(`Received: ${message}`);
    });
    socket.send('Hello Client!');
});

```

  **Unix Sockets** (Nginx to PHP-FPM):

```
upstream php-handler {
    server unix:/run/php/php-fpm.sock;
}

server {
    listen 80;
    server_name localhost;
    location ~ \.php$ {
        fastcgi_pass php-handler;
        include fastcgi_params;
    }
}
```

6. **Key Differences at a Glance**

|Feature|WebSockets|Unix Sockets|
|---|---|---|
|**Scope**|Internet (Remote Communication)|Localhost (Local Communication)|
|**Layer**|Application Layer (Layer 7)|Transport Layer (Layer 4)|
|**Speed**|Moderate|Very Fast (No network overhead)|
|**Security**|Needs TLS for secure connections|Secure by design (local access only)|
|**Platform**|Cross-platform|Local machine only|
|**Examples**|Real-time apps, live data streaming|IPC (Nginx to PHP-FPM, Redis, PostgreSQL)|

---

7. **When to Use Each?**

- **Use WebSockets** if:
    
    - You need **real-time bidirectional communication** over the internet.
    - Your client-server communication is **remote**.
    - **Scaling** across multiple machines is required.
- **Use Unix Sockets** if:
    
    - The processes are on the **same server**.
    - You need **high-speed, low-latency IPC**.
    - Security and simplicity are priorities.

---

**In short:**

- **WebSockets** = Cross-machine, internet-based, and for web apps.
- **Unix Sockets** = Same machine, local IPC, and for backend/server processes.

Unix sockets are faster for inter-process communication (IPC) because they bypass much of the overhead associated with network communication. Here’s a deeper look into why Unix sockets outperform other IPC mechanisms, particularly TCP/IP sockets:

---

1. **Bypassing the Network Stack**

- **Unix Sockets** communicate **directly between processes** within the kernel, avoiding the network stack's overhead.
- **TCP/IP Sockets** (even for localhost communication) involve traversing the entire network stack, which includes:
    - IP routing.
    - Packet segmentation and reassembly.
    - Protocol handling (TCP/UDP).
    - Error checking, retransmissions, etc.

**In Unix sockets:**

- Data is **copied directly** between processes' memory buffers within the kernel.
- There are **no headers**, no packetization, and no need for retransmissions.

---

2. **Shared Memory Communication**

- Unix domain sockets operate like a **shared memory mechanism**.
- Instead of sending data through a network interface, data transfer happens **via kernel buffers**.
- This results in minimal **context switching** and significantly lower latency.

---

3. **Reduced Overhead**

- **Network protocols (TCP/IP)** involve managing congestion, flow control, and packet integrity, even for local communication.
- Unix sockets, being **local IPC mechanisms**, skip these checks, reducing CPU cycles and boosting performance.
- **TCP checksums, IP headers, and MTU fragmentation** are unnecessary for Unix sockets.

---

4. **Zero-Copy Optimization**

- Unix sockets can leverage **zero-copy techniques** to avoid data duplication between user space and kernel space.
- When two processes communicate, data is **moved via pointers or references** rather than physically copied.
- This greatly improves throughput for large data transfers.

---

5. **File Descriptor Transfer**

- Unix sockets can transfer **file descriptors (FDs)** between processes.
- This allows processes to **share open files, pipes, and resources** without duplicating them, enhancing efficiency in scenarios like web servers communicating with application servers (e.g., Nginx to PHP-FPM).

---

6. **Lower Latency**

- Local IPC through Unix sockets introduces **minimal latency** because:
    
    - No network buffering.
    - No retransmissions.
    - No protocol negotiation overhead.
- TCP loopback communication (via `localhost`) typically has **latencies in the millisecond range**, while Unix sockets often achieve **microsecond latencies**.
    

---

7. **Simpler Addressing**

- Unix sockets use **file paths** (`/var/run/myapp.sock`) rather than IP addresses and port numbers.
- This simplifies connection management, reducing address parsing and connection overhead.

---

8. **Example: Nginx and PHP-FPM**

Consider this configuration using Unix sockets in Nginx:

```
upstream php-handler {
    server unix:/run/php/php-fpm.sock;
}
```

Compared to TCP in Nginx:

```
upstream php-handler {
    server 127.0.0.1:9000;
}
```

**Why the Unix socket is faster:**

- No need for IP routing.
- Direct file-based communication inside the kernel.
- Faster request-response cycle due to reduced overhead.

---

9. **Benchmark: Performance Comparison**

|Communication Type|Latency (Typical)|Throughput (Typical)|Overhead|
|---|---|---|---|
|**TCP/IP (localhost)**|0.1 – 1 ms|Medium|High|
|**Unix Socket**|< 50 µs|High|Low|
|**Shared Memory**|< 10 µs|Very High|Very Low|

---

10. **When is TCP/UDP Better?**

- **Distributed Systems:** Unix sockets only work for **local communication**.
- **Scalability Across Machines:** For communication between servers or clients across the network, TCP/IP is necessary.
- **Remote Access:** Applications like **databases** need to expose TCP endpoints for remote access.

---

11. **Real-World Example**

- **Nginx + PHP-FPM**:
    
    - **Unix socket**: Faster, lower latency for serving PHP requests locally.
    - **TCP socket**: Necessary if Nginx and PHP-FPM run on **different machines**.
- **PostgreSQL**:
    
    - **Unix socket**: Preferred for local database connections (default for PostgreSQL).
    - **TCP/IP**: Required for remote connections.

---

12. **Key Takeaways**

- **Unix Sockets are faster** for IPC because they avoid the network stack.
- They excel in **low-latency, high-throughput** local communication.
- For distributed or remote systems, **TCP/IP** remains essential.

**Unix sockets are the ideal choice** for IPC within the same machine, particularly in environments like web servers, databases, and microservices communicating locally.