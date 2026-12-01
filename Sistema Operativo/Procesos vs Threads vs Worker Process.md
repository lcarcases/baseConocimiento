
-- **Difference between process, worker process and threads:**

Processes, worker processes, and threads are all fundamental concepts in operating systems and concurrent programming. Here's an explanation of their differences:

1. **Process**:
    
    - A process is an independent instance of a running program in the operating system.
    - Each process has its own memory space, resources, and execution context, which means they cannot directly access the memory of other processes.
    - Processes are isolated from each other, providing a higher level of security and stability for the system. If one process crashes, it generally does not affect other processes.
    - Inter-process communication (IPC) mechanisms, such as pipes, sockets, or shared memory, are used to enable communication and data exchange between processes.
    - Processes are relatively heavy in terms of resource consumption because they have their own memory space and system resources.
2. **Worker Process**:
    
    - The term "worker process" is not a specific OS-level concept; rather, it often refers to a specific type of process used in certain software architectures, such as web servers or task-based applications.
    - In some contexts, a worker process is a separate process spawned by the main application to handle specific tasks concurrently.
    - Worker processes are commonly used in scenarios where a task can be parallelized, such as processing incoming web requests, and each worker process handles a portion of the workload to achieve better performance and scalability.
    - These worker processes typically run on different CPU cores and can communicate with each other using IPC mechanisms or other communication channels.

      Nota: Los Worker Process los podemos ver como subprocesos o procesos hijos que son creados por el Proceso Master o Padre (Proceso principal de nuestra aplicación).
       
1. **Thread**:
    
    - A thread is the smallest unit of execution within a process.
    - Threads share the same memory space and resources of the parent process, allowing them to directly access and modify the same data.
    - Since threads share the same address space, communication between threads is often more efficient than between processes.
    - Threads are lighter in terms of resource consumption compared to processes because they share the same memory space and resources.
    - However, this shared memory space also means that care must be taken to avoid race conditions and other synchronization issues when multiple threads access the same data concurrently.
    - Threads are commonly used in multithreaded programming to achieve concurrency, where different threads perform different tasks concurrently within a single process.

In summary, a process is an independent instance of a program with its own memory space and resources. Worker processes are specific instances of processes used in certain software architectures for concurrent task handling. Threads are smaller units of execution within a process that share the same memory space and resources, providing a way to achieve concurrency within a single process. Each has its own advantages and use cases, depending on the requirements of the application or system being developed.

-- What are the difference between threads and goroutines ?

Threads and goroutines are both mechanisms for achieving concurrency in programming, but they have some key differences:

1. **Concurrency Model**:
    
    - Threads: Threads are part of the operating system's concurrency model. They are managed by the OS kernel, and the scheduler decides when and how to switch between threads. Threads are relatively heavy in terms of resource consumption due to their association with OS-level constructs.
    - Goroutines: Goroutines are part of the Go programming language's concurrency model. They are managed by the Go runtime scheduler, which is a lightweight, user-space scheduler. Goroutines are much lighter in terms of resource consumption compared to threads.
2. **Creation and Destruction**:
    
    - Threads: Creating and destroying threads is relatively expensive due to the involvement of the OS kernel. It usually requires system calls, which can slow down the process.
    - Goroutines: Creating and destroying goroutines is very cheap and efficient because it's managed within the Go runtime, avoiding the overhead of OS-level thread creation.
3. **Concurrency Control**:
    
    - Threads: When using threads, developers must manually handle synchronization mechanisms, such as locks, mutexes, and condition variables, to control access to shared resources and prevent race conditions.
    - Goroutines: Goroutines use channels, which are built-in communication primitives, to achieve safe communication and synchronization between concurrent functions. Channels make it easier to avoid common concurrency issues like race conditions.
4. **Communication and Coordination**:
    
    - Threads: Communication between threads typically involves shared memory, which can lead to synchronization challenges and potential data races.
    - Goroutines: Goroutines communicate through channels, which provide a clear, safe, and easy way to pass data between concurrent functions without worrying about race conditions.
5. **Debugging**:
    
    - Threads: Debugging multithreaded programs can be more complex due to potential race conditions and deadlocks.
    - Goroutines: Goroutines and channels simplify debugging since they encourage a communication-based approach to concurrency, which can help avoid many typical concurrency-related issues.
6. **Scalability**:
    
    - Threads: As the number of threads increases, the overhead of managing them at the OS level can become a bottleneck.
    - Goroutines: Goroutines are more lightweight, allowing them to scale efficiently, often into the thousands or even millions, without a significant performance hit.

In summary, goroutines offer a more efficient, safe, and user-friendly way to achieve concurrency compared to traditional threads. Go's concurrency model encourages developers to use channels for communication and coordination between goroutines, making it easier to write correct concurrent programs without worrying about low-level thread management and synchronization.

-- Examples of technologies that usually use worker process ?

Worker processes are commonly used in various technologies and software architectures to handle specific tasks concurrently. Here are some examples of technologies that typically use worker processes:

1. **Web Servers**:
    
    Many web servers use worker processes to handle incoming client requests. Each worker process is responsible for processing one or multiple requests independently. This allows the web server to handle multiple requests simultaneously and improve performance.
    
2. **Task Queues and Message Brokers**:
    
    Systems that utilize task queues and message brokers often employ worker processes to consume tasks or messages from the queue. Each worker process picks up a task from the queue and processes it, allowing for distributed and parallel task processing.
3. **Job Schedulers**:
    
    Job schedulers, which manage and execute scheduled tasks or jobs, often use worker processes to run these tasks concurrently. Each worker process executes a specific task or job according to the scheduling configuration.
4. **Load Balancers**:
    
    Load balancers distribute incoming network traffic across multiple worker processes or backend servers. Each worker process handles a portion of the traffic, effectively balancing the load and improving overall system performance.
5. **Parallel Processing**:
    
    In parallel processing applications, such as scientific simulations or data processing tasks, worker processes are often utilized to divide the workload among multiple processing units (e.g., CPU cores) to speed up the computation.

6. **Distributed Systems**:
    
    Distributed systems, where different components of an application or service are spread across multiple nodes, can employ worker processes on each node to perform local tasks and communicate with other nodes to achieve distributed processing.

7. **Container Orchestration**:
    
    In container orchestration platforms like Kubernetes, worker processes (also known as worker nodes) form the cluster's worker layer, responsible for running and managing containers scheduled by the control plane.

8. **Asynchronous Task Execution**:
    
    Systems that need to execute time-consuming or non-blocking tasks asynchronously can use worker processes to perform these tasks without blocking the main application flow.

These examples demonstrate the versatility and importance of worker processes in enabling concurrent task execution and improving system performance in various software architectures and technologies.

-- Arquitectura de Apache Web Server y como hace uso de los worker process:

Apache HTTP Server is a popular web servers that utilize the concept of worker processes to handle incoming client requests efficiently. However, they have different architectures for handling these processes.

![[apache_web_server_characteristic.png]]

En la imagen anterior vemos como Apache es muy bueno para generar contenido dinámico sobre todo con lenguajes como PHP y Python. Es por eso que cuando instalamos php en linux muchas veces nos pide que reiniciemos nuestro servidor de Apache ya que están estrechamente relacionados y casi no hay que hacer configuraciones adicionales en nuestro Apache para que reconozca e interactúe con PHP, lo cual no sucede con NGINX, ya que al no ser muy bueno en la creación de contenido dinámico, se necesita configurarle un procesador de PHP como php-fpm para que pueda procesar código php, ya que por sí solo no puede, todo lo contrario con Apache que si puede procesar sin configurarle ninguna otra herramienta código PHP.

**Apache HTTP Server:**

1. In the traditional pre-fork MPM (Multi-Processing Module) mode:
    
    - Apache creates a fixed number of worker processes during startup, each independent of the others.
    - Each worker process runs in its own memory space and handles one client request at a time.
    - When a client connects, the main Apache process hands off the connection to an available worker process to handle the request.
    - Once the request is served, the worker process becomes available to handle the next incoming request.
    - This mode is simple and suitable for small to medium-sized web applications, but it consumes more memory due to the fixed number of worker processes.

2. In the worker MPM mode:
    
    - Apache creates multiple worker processes similar to the pre-fork mode, but each worker process uses multiple threads to handle client requests.
    - Each worker process creates a pool of threads that can simultaneously handle multiple connections independently.
    - This mode is more memory-efficient compared to the pre-fork mode since multiple threads can share the same memory space within a single process.
    - The worker MPM mode is suitable for handling a larger number of concurrent connections and is commonly used in modern Apache installations.

![[apache_web_server_architecture.png]]

En la imagen anterior vemos diferentes clientes que se conectan al proceso principal de apache (columna persistent connections) que se encarga de crear las conexiones. 
El proceso principal de Apache, a su vez, crea varios Worker Process (representado por la columna Thread Pool), dentro de cada Worker Process se crean varios hilos de ejecución (Threads) que atienden cada una de las conexiones.
Tanto las conexiones creadas (C1,C2..,C5) y los Threads viven en la Mm.
Los hilos pueden estar o procesando contenido dinámico en el CPU (Ejemp: creando la página html o realizando operaciones), en la imagen anterior vemos como dos núcleos del CPU están procesando tareas de los Threads 2 y 4. 
Adicional a lo anterior, los hilos también pueden estar leyendo infromación de la Mm, consultando información de la BD o leyendo archivos estáticos del Disco Duro (imágenes, escribiendo o loyendo logs, etc). 
Apache configura un número determinado de Worker Process, estuve leyendo que en sistemas linux su valor por defecto es 256. La variable de configuración *MaxRequestWorkers* es la que controla el número de Worker Process creados por Apache, en este sentido hay que ser cuidadosos porque un número alto de Worker Process puede incrementar el *Context Switching* e impactar el performance de nuestra aplicación.
Un número grande de conexiones puede consumir nuestro CPU si nuestra aplicación ejecuta cálculos o renderiza páginas complejas o nuestra memoria si hace un uso intensivo de recursos estáticos que son cacheados en la Mm.
Precisamente por la arquitectura de Apache no es muy bueno recomendable como Reverse Proxy, ya que como crea un hilo por cada conexión que recibe , esto ante un aumento de tráfico puede desbordar la Mm.

-- Arquitectura de NGINX Web Server y como hace uso de los worker process:

**Nginx:**

Nginx follows an event-driven, asynchronous architecture with a single master process and multiple worker processes:

![[nginx_we_server_characteristic.png]]

En la imagen anterior observamos que no es muy bueno para la generación de contenido dinámico y por tanto para generar contenido dinámico, por ejemplo, mediante php, necesita de php-fpm. El hecho también de que cada worker process sea single thread, no lo hace conveniente para procesar request que hagan un uso intensivo del CPU. Sin embargo como reverse process es genial porque como todas la peticiones que recibe se las pasa a un servidor de aplicaciones como php-fpm o si es de lectura/escritura hace uso de su modelo asíncrono, pues puede recibir un número alto de peticiones.

1. **Master Process**:
    
    - The master process is responsible for managing the worker processes and the overall server configuration.
    - It reads the configuration files, binds to the necessary sockets, and sets up the basic server structure.
    - The master process also monitors the worker processes and restarts them if they crash or become unresponsive.

2. **Worker Processes**:
    
    - Nginx creates multiple worker processes that handle client requests concurrently in an event-driven, non-blocking manner.
    - Each worker process is designed to be single-threaded and non-blocking, enabling it to handle multiple connections at once without creating separate threads for each connection.
    - When a client request arrives, the master process dispatches it to an available worker process, and the worker process uses an event loop to efficiently handle I/O operations (e.g., reading from or writing to sockets) without waiting.

The use of worker processes in Nginx allows it to scale efficiently, handle a large number of concurrent connections, and efficiently serve static content and proxy requests to backend servers. Its non-blocking, event-driven architecture provides excellent performance and low resource consumption.

In summary, both Apache and Nginx use worker processes to handle incoming client requests, but Nginx's event-driven, asynchronous architecture provides better scalability and performance for high-concurrency scenarios. Apache offers different MPMs to suit different use cases, but each MPM follows a similar worker process model to handle client requests independently.

![[nginx_architecture.png]]

En la imagen anterior vemos como varios clientes que se conectan a Nginx, el proceso principal de NGINX (representado por la columna de las conexiones) se encarga de establecer las conexiones 
Al igual que Apache crea varios Worker Process pero a diferencia de Apache checa el número de núcleos del procesador para crear igual número de Worker Process, lo cual permite que los Worker Process se aferren al CPU  y con esto logra disminuir el *Context Switching* 
Otra diferencia con Apache es que por cada Worker Process sólo crea un Thread lo cual permite hacer un uso más adeucado de la Mm y por tal razón permite recibir un mayor tráfico. Para ello se apoya en una arquitectura *Event-Driven* y *Async IO Model* que permite que mientras un request está haciendo una tarea de lectura/escritura en el disco duro o leyendo de una BD o comunicándose con otro servicio o aplicación por la red, el Thread lo suelta y agarra otro conexión que necesite tiempo de CPU para procesar sus info. 
Nótese como las flechas en el Worker Process (Single Thread) apuntan hacía las conexiones, lo cual indica que cuando una conexión no está haciendo uso del CPU, el Thread lo suelta y va por otra conexión, lo cual no ocurre en apache donde se crea un thread nuevo por cada nueva conexión.
Todas las operaciones asíncronas que no necesitan del CPU se hacen mediante el componente *Asynchronous IO Request*
NGINX es muy eficiente cuando los request que procesa no necesitan tanto del CPU y hacen más tareas de lecturas al disco duro , BD, etc.

-- Why NGINX is used together with php-fpm ?

  
NGINX is commonly used together with PHP-FPM (FastCGI Process Manager) to serve PHP-based web applications. The combination of NGINX and PHP-FPM offers several benefits that make it a popular choice for hosting PHP websites and applications:

1. **High Performance**: Both NGINX and PHP-FPM are designed for high-performance and low resource usage. NGINX is known for its efficient and lightweight architecture, while PHP-FPM provides a FastCGI-based PHP process manager that efficiently handles PHP requests.
    
2. **Asynchronous and Non-Blocking**: NGINX uses an event-driven, non-blocking architecture, which allows it to efficiently handle a large number of concurrent connections without consuming excessive resources. PHP-FPM, when configured correctly, can handle PHP requests asynchronously, further enhancing performance.
    
3. **Separation of Concerns**: Using NGINX to serve static files and handle incoming connections and then passing PHP requests to PHP-FPM helps separate the responsibilities of each component. This separation simplifies the configuration and makes it easier to scale and optimize the PHP and web server components independently.
    
4. **Security**: NGINX provides strong security features, such as reverse proxy capabilities and configurable access controls, which can help protect PHP applications from various types of attacks.
    
5. **Load Balancing and Scaling**: When used in a load-balanced environment, NGINX can efficiently distribute PHP requests to multiple PHP-FPM instances, helping distribute the processing load and ensuring high availability.
    
6. **FastCGI**: PHP-FPM is an implementation of the FastCGI protocol, which allows PHP to operate as a separate process, improving performance and providing better control over PHP processes.
    
7. **Resource Management**: PHP-FPM allows fine-tuning and configuration of PHP process pools, enabling efficient management of PHP processes based on the server's available resources.
    
8. **Reverse Proxying**: NGINX can act as a reverse proxy for PHP-FPM, handling incoming HTTP requests and forwarding them to PHP-FPM for PHP processing. This configuration allows better control over PHP application execution and enables additional features like caching and load balancing.
    

In summary, combining NGINX with PHP-FPM provides a performant, scalable, and secure solution for hosting PHP-based web applications. NGINX's efficient event-driven architecture complements PHP-FPM's FastCGI-based process management, making it a popular choice for serving PHP websites in modern web hosting setups.

-- How does php-fpm use worker process ?

PHP-FPM (FastCGI Process Manager) uses worker processes to handle incoming PHP requests efficiently. PHP-FPM is a FastCGI-based manager for PHP processes, and it operates independently of the web server (such as NGINX or Apache) to handle PHP requests. Here's how PHP-FPM uses worker processes:

1. **Master Process**:
    
    - PHP-FPM starts with a master process responsible for managing the worker processes and coordinating their activities.
    - The master process reads the PHP-FPM configuration file, sets up the necessary resources, and spawns the required number of worker processes.
2. **Worker Processes**:
    
    - PHP-FPM creates multiple worker processes, also known as PHP-FPM child processes.
    - Each worker process is designed to handle incoming PHP requests independently.
    - When a request arrives, the master process passes it to an available worker process, and the worker process then executes the PHP code to generate the response.
3. **Process Pools**:
    
    - PHP-FPM organizes worker processes into process pools, also known as PHP-FPM pools.
    - Each process pool typically corresponds to a specific PHP application or virtual host, allowing for better isolation and resource management.
    - PHP-FPM can have multiple process pools, each with its own settings and configuration.
4. **Dynamic Process Management**:
    
    - PHP-FPM employs dynamic process management to adjust the number of worker processes based on the current load and system resources.
    - The number of worker processes in each pool can be dynamically scaled up or down based on configuration settings like `pm.max_children`, `pm.start_servers`, `pm.min_spare_servers`, and `pm.max_spare_servers`.
5. **Asynchronous Handling**:
    
    - PHP-FPM uses an asynchronous and non-blocking approach to handle incoming PHP requests.
    - Each worker process can handle multiple PHP requests simultaneously, avoiding the overhead of creating and destroying separate PHP processes for each request.
    - Asynchronous handling allows PHP-FPM to efficiently manage multiple connections without consuming excessive resources.
6. **FastCGI Protocol**:
    
    - PHP-FPM communicates with the web server using the FastCGI protocol.
    - The web server acts as a reverse proxy, passing incoming PHP requests to the appropriate PHP-FPM worker process through the FastCGI interface.

By using worker processes and dynamic process management, PHP-FPM can efficiently handle multiple PHP requests concurrently, improving performance and resource utilization. The ability to manage PHP processes independently from the web server makes PHP-FPM a versatile and widely used option for serving PHP applications in modern web hosting environments.

-- In php-fpm each worker process work with one thread or multiple thread ?

In PHP-FPM, each worker process typically operates with a single thread. PHP-FPM follows a traditional process-based architecture rather than a threaded one. Each worker process is designed to handle one PHP request at a time, in a single-threaded manner.

Here's how the PHP-FPM worker process works:

1. **Single-Threaded Execution**:
    
    - When a PHP request is passed to a PHP-FPM worker process, it is executed in a single thread within that process.
    - PHP-FPM is built on the FastCGI protocol, which allows it to handle PHP requests efficiently without the need for threading. Each PHP-FPM worker process is a separate PHP interpreter instance, capable of handling PHP requests independently.
2. **Asynchronous and Non-Blocking**:
    
    - Although PHP-FPM uses single-threaded worker processes, it leverages asynchronous and non-blocking I/O operations.
    - While a PHP script is waiting for I/O operations (e.g., reading from a file or waiting for a response from a database), the PHP-FPM worker process can handle other PHP requests simultaneously, thereby improving overall concurrency.
3. **Multiple Worker Processes for Concurrency**:
    
    - PHP-FPM achieves concurrency by spawning multiple worker processes, each capable of handling multiple PHP requests simultaneously.
    - The number of worker processes and the configuration settings determine the level of concurrency PHP-FPM can handle.

While PHP-FPM itself uses a process-based model with single-threaded worker processes, the web server (such as NGINX or Apache) that interfaces with PHP-FPM can operate using threads in its own architecture. For example, NGINX can use an event-driven, non-blocking, and multi-threaded model to handle incoming connections and proxy requests to PHP-FPM. However, the PHP-FPM worker processes themselves still operate in a single-threaded manner.

The combination of the process-based architecture of PHP-FPM and the event-driven, non-blocking architecture of the web server (e.g., NGINX) allows for efficient handling of concurrent PHP requests while avoiding the complexities of traditional multi-threaded PHP execution.

-- So php-fpm create a worker process for virtual host or application or can create more than worker process fro application or virtual host ? Could you dive deep on the point of how Process Pools and Dynamic Process Management work ?

In PHP-FPM, multiple worker processes are typically used to handle PHP requests for different virtual hosts or applications. PHP-FPM can create more than one worker process for a single virtual host or application, and it organizes these worker processes into process pools.

**Process Pools:**

- Process pools in PHP-FPM group together worker processes that handle PHP requests for specific virtual hosts or applications. Each process pool is associated with a unique PHP-FPM configuration.
- The concept of process pools allows PHP-FPM to manage PHP requests more effectively by providing better isolation and resource management for different applications.
- For example, you can have one process pool for a high-traffic website and another for a low-traffic website, each with its own configuration settings such as the number of worker processes, maximum requests per process, and other performance-related parameters.

**Dynamic Process Management:**

- PHP-FPM employs dynamic process management to adapt the number of worker processes in each process pool based on the current server load and available resources.
- The following key configuration directives control dynamic process management:

1. `pm`: Determines the process manager strategy. Common values are `dynamic`, `static`, and `ondemand`.
    
    - `dynamic`: The number of worker processes in the pool can change dynamically based on demand. PHP-FPM will maintain a certain number of idle processes (`pm.min_spare_servers`) and scale up to a maximum number of processes (`pm.max_children`) when under high load.
    - `static`: The number of worker processes remains fixed and is set by `pm.max_children`.
    - `ondemand`: PHP-FPM starts worker processes on demand, and they remain idle until they are needed to handle a request. The number of idle processes is limited by `pm.max_spare_servers`.
2. `pm.max_children`: Specifies the maximum number of worker processes allowed in a pool when using the `dynamic` or `static` process manager strategy.
    
3. `pm.start_servers`: Defines the number of worker processes that should be created when PHP-FPM starts.
    
4. `pm.min_spare_servers`: Sets the minimum number of idle worker processes that PHP-FPM tries to maintain in the pool when using the `dynamic` process manager strategy.
    
5. `pm.max_spare_servers`: Specifies the maximum number of idle worker processes that PHP-FPM will keep in the pool when using the `ondemand` process manager strategy.
    

The dynamic process management allows PHP-FPM to adapt its worker process count based on the load and traffic, ensuring that there are enough worker processes available to handle incoming PHP requests efficiently without wasting resources.

By combining process pools and dynamic process management, PHP-FPM can effectively handle different PHP applications or virtual hosts while optimizing resource utilization and responsiveness according to the server's workload. The configuration of these parameters is essential to achieving optimal performance based on the specific server environment and application requirements.

### PROCESS CONTROL BLOCK (PCB)
  
A Process Control Block (PCB), also known as a Task Control Block, is a data structure in the operating system kernel that contains information about a specific process. The PCB is essential for the management and control of processes in a multitasking operating system. The contents of a PCB can vary slightly between different operating systems, but generally, it includes the following information:

1. **Process State:** Indicates whether the process is running, ready, blocked, etc. This field represents the current status of the process.
    
2. **Program Counter (PC):** The address of the next instruction to be executed by the process.
    
3. **CPU Registers:** The values of the CPU registers at the time of the process interruption. This information is crucial for saving and restoring the state of a process during context switches.
    
4. **CPU Scheduling Information:** Contains details about the process's priority, scheduling state, and other scheduling-related information.
    
5. **Memory Management Information:** Includes information about the process's memory, such as the base and limit registers, page tables, and segment tables.
    
6. **Accounting Information:** May include information about CPU usage, time limits, account numbers, etc., for tracking resource utilization by the process.
    
7. **I/O Status Information:** Contains details about the process's I/O status, including open files, pending I/O requests, etc.
    
8. **Process ID (PID):** A unique identifier assigned to each process in the system.
    
9. **Parent Process ID (PPID):** The PID of the process's parent.
    
10. **Inter-Process Communication (IPC) Information:** Data structures or flags related to communication and synchronization between processes.
    

The PCB is crucial for the operating system's ability to manage multiple processes efficiently. When a context switch occurs (a switch from one process to another), the operating system saves the current process's PCB and loads the PCB of the next process to be executed. This allows the system to maintain the illusion of concurrent execution for multiple processes, even on a single-processor system.

#### Stack Memory:

El Stack memory está compuesto por varias secciones

*Text/Code:* Es donde se encuentra el código de la funciones que estamos ejecutando

*Data:* Es done van las variables estáticas y globales de las funciones que se están en el stack

*Frame Function:* Es donde viven las variables locales a nuestros métodos, tal como los parámetros que le pasamos a nuestras funciones
![[stack_memory_1.png]]

La imagen a continuación muestra un ejemplo de la sección *Text/Code*:

![[stack_code_seccion.png]]

Al momento que un proceso inicia los registros del CPU son inicializados tal como vemos en la imagen a continuación en el recuadro morado.



*Program Counter register (PC):* Siempre apunta a la siguiente línea de código a ser ejecutada

Base Pointer register (BC): Siempre está apuntando al incio de la función 

*Stack Pointer register (SP):* Se utiliza para allocate ( se mueve hacía abajo en el stack) y deallocate (se mueve hacía arriba en el stack) memoria. 

Siempre apunta  hasta el final del frame function. En la siguiente imagen en la parte inferior vemos como se asigna memoria (allocate) cuando en el frame de la función *main* se  añade la variable *int b* y *int c*. Mientras  se libera memoria (deallocate) cuando el *sp* deja de apuntar a *int c* para apuntar a *int b*.

![[stack_pointer.png]]

*Link Register (LR)*: Cuando en una funcción llamamos a otra, este registro apunta a la siguiente línea de código que quedó pendiente de ejecutar al momento de llamar a la segunda función con el fin de cuando esta última termine de ejecutarse el sistema operativo sepa en que línea de código tiene que seguir la ejecución de la primera función.

Por ejemplo, en la siguiente imagen vemos como desde main se invoca la función *func1* y en el registro *lr* el se almacena la línea que se tiene que ejecutar una vez que se regrese a main que en este caso es la 394.

![[link_register.png]]

En la imagen anterior también podemos observar como en el frame de *func1* guardamos en memoria el bp register de la función main para regresarlo a ese punto cuando termine la ejecución de *func1*

**Data Section:** Es donde se almacenan las variables estáticas y globales de las funcionres que se están ejecutando en el stack. Esta sección es compartida por todas las funciones del stack. Hay que ser cuidadoso en el tema de la concurrencia con las varaibles que viven aquí porque si un hilo lee mientras otro modifica podemos tener temas de inconsistencia, en  estos casos hay que usar mutexes para mitigar este escenario.

![[stack_data_section.png]]

**Memory Heap:**

![[memory_heap.png]]

**Limitations of Physical Memory:**

- **Fragmentation:** Occurs when memory is used inefficiently, leading to wasted space. There are two main types of fragmentation:

1. **External Fragmentation:**
    
    - This happens when free memory is divided into small, non-contiguous blocks scattered throughout physical memory.
    - Over time, as programs are loaded and unloaded, memory allocations and deallocations cause gaps between used memory blocks, making it difficult to allocate large contiguous memory blocks.

![[external_fragmentation_1.png]]

En la imagen anterior tenemos tres procesos en Mm (Física), después de un rato terminar los procesos 1 y 3 la Mm (Física) que ocupaban se libera tal como se ve en la siguiente imagen
![[external_fragmentation_2.png]]
Después de un rato llega un proceso 4 pero este no se puede ubicar en la Mm física aún cuando hay espacio porque dicho espacio no es contiguo, a esto se le conoce como external fragmentation

2. **Internal Fragmentation:**
    
    - This occurs when allocated memory blocks are larger than needed.
    - The unused portions of these blocks are wasted, even though they are within allocated memory regions.

  **Impact:**

  - Reduced available memory for new allocations.
  -  Decreased overall system performance due to inefficient memory utilization.

En la siguiente imagen podemos ver como el kernel del sistema operativo reserva bloques de memoria más grande (área gris) de lo que la aplicación necesita (área roja, verde, amarilla) y el kernel ni enterado de esta situación. Y como es de esperar esas zonas grises son desperdiciadas
![[internal_fragmentation.png]]


- **Shared Memory:** Allows multiple processes to access the same physical memory space, which is beneficial for inter-process communication. However, it introduces several challenges:

1. **Synchronization Issues:**
    
    - When multiple processes access shared memory simultaneously, it can lead to race conditions, where the outcome depends on the sequence or timing of processes.
2. **Security Concerns:**
    
    - Shared memory can expose sensitive data if proper access controls are not in place, leading to potential security vulnerabilities.
3. **Complex Management:**
    
    - Properly managing shared memory, including allocation, deallocation, and ensuring consistency, adds complexity to the operating system.

- **Isolation:** Is crucial for ensuring that processes do not interfere with each other's memory. However, physical memory has inherent limitations in providing complete isolation:

1. **Memory Protection:**
    
    - Without sophisticated memory management techniques, such as virtual memory, processes can potentially access and modify each other's memory, leading to instability and security issues.

1. **Limited Address Space:**
    
    - In systems without virtual memory, the physical address space is limited, making it challenging to isolate processes effectively, especially in systems with many processes.

   **Impact:**
   - Security risks due to potential unauthorized access.
   - Stability issues if one process corrupts the memory of another process.

- **Large Programs:** Present a significant challenge for physical memory management

    1. **Limited Physical Memory:**
    
     - Physical memory is finite, and large programs may require more memory than is available, leading to performance issues or the inability to run the program.
 
    1. **Difficulty in Allocation:**
    
     - Allocating large contiguous blocks of memory for big programs can be difficult, especially in fragmented memory environments.

    3. **Swapping and Paging:**
    
    - To run large programs, operating systems often use techniques like swapping or paging, where parts of the program are temporarily moved to disk storage.
    - This can lead to increased latency and reduced performance due to the slower speed of disk storage compared to RAM.

     **Impact:**
     - Inability to run large applications effectively.
     - Decreased system performance due to frequent swapping and paging.


**Virtual Memory:**

- Let us use fixed block size call it paging
- Each process has virtual address space
- We map logical page to physical page
- Mapping stored in process page table
- Page size is often 4kb
- Many to 1 (Un espacio de dirección física puede contener varios espacios de Mm virtual)

En la siguiente imágen podemos ver como la memoría virtual nos permite ubicar las diferentes pages de un proceso en espacios de Mm que no son necesariamente contiguos y mediante un proceso de Mapping (pages tables) el kernel del SO sabe  en que espacio o dirección física de Mm se encuentra un page de la Mm virtual. 

![[virtual_memory_and_fragmentation.png]]
En la imagen anterior, de lado izquierdo vemos 3 procesos, el  A en color rojo con 4 pages de Mm Virtual (P1-P4), el B en verde con 3 pages de Mm virtual (P1-P3) y el C en amarillo con 5 Pages de Mm virtual (P1-P5). Mientras que del lado derecho vemos como  el Kernel del SO fue ubicando dichas páginas en diferentes zonas no necesariamente continuas de la Mm física.


**CPU**

En la imagen a continuación vemos la arquitectura de un microprocesador de dos núcleos

![[cpu_architecture.png]]

    
  **ALU (Arithmetic Logic Unit)**:

- **Description**: The ALU is a critical component of the CPU that performs arithmetic and logical operations (e.g., addition, subtraction, AND, OR).
- **Role**: It handles all mathematical computations and logical decisions that the CPU must perform.

  Arithmetic +-/*
  Logic XOR/OR/AND
  Core of compute

**CU (Control Unit)**:

- **Description**: The Control Unit directs the operation of the processor. It interprets instructions from memory and orchestrates the work of the ALU, registers, and other components.
- **Role**: It fetches, decodes, and executes instructions, controlling the flow of data within the CPU.

1. **Fetch:**
    
    - The Control Unit fetches an instruction from the memory (RAM) to the CPU. This instruction is stored in the Instruction Register, a special register within the CPU.
2. **Decode:**
    
    - **Decoding** is the process of interpreting the binary code of the fetched instruction. Each instruction is composed of a specific sequence of bits that represent an operation the CPU must perform.
    - The Control Unit reads the opcode (operation code) portion of the instruction, which indicates what operation the CPU should perform (e.g., add, subtract, move data).
    - It then determines what additional data is needed, such as operands, which might be other parts of the instruction, or which registers or memory locations will be involved.
3. **Execute:**
    
    - After decoding the instruction, the CU signals other parts of the CPU to perform the required action, such as the ALU to perform arithmetic operations or the MMU to access memory.
4. **Write-back:**
    
    - The results of the executed instruction are written back to a register, memory, or another location as specified by the instruction.

### Example: Decoding a Simple Instruction

Consider an instruction in a simplified machine language like `ADD R1, R2, R3`, which means "add the contents of registers R1 and R2, and store the result in R3."

- **Fetch**: The CU fetches this instruction from memory.
- **Decode**: The CU decodes the instruction:
    - It recognizes `ADD` as the operation to be performed (opcode).
    - It identifies `R1`, `R2`, and `R3` as the operands involved.
    - It determines that the CPU needs to perform an addition operation using the contents of `R1` and `R2` and then store the result in `R3`.
- **Execute**: The CU then directs the ALU to perform the addition operation on the contents of `R1` and `R2`.
- **Write-back**: The result is stored in `R3`.

### Importance of Decoding

- **Instruction Interpretation**: Decoding is crucial because the CPU must understand what each instruction means in terms of operations to be performed.
- **Control Signals**: During decoding, the CU generates the appropriate control signals to direct other components of the CPU (like the ALU, registers, or memory) on what to do next.
- **Execution Flow**: The correct decoding of instructions ensures that the CPU follows the program’s logic accurately, executing instructions in the right sequence and using the correct data.


**Registers**:
        - **Description**: Registers are small, fast storage locations within the CPU core. They temporarily hold data that the CPU is currently processing.
        - **Role**: Registers store intermediate data, addresses, and instructions that are immediately needed by the ALU or CU.

   Small ultrafast unit of storage	
     32 or 64 bit
   In the CPU core
   Many registers types
     PC, IR, SP, BP
   General purpose

 **MMU (Memory Management Unit)**:
        - **Description**: The MMU is responsible for translating virtual memory addresses to physical memory addresses.
        - **Role**: It facilitates memory virtualization, enabling each process to believe it has its own contiguous block of memory. The MMU handles memory protection, translation, and access control.
    
 - The MMU is responsible for handling all memory-related operations within the CPU. It acts as an interface between the CPU and the memory system.
  - The MMU plays a critical role in translating virtual memory addresses (used by applications) into physical memory addresses (used by the hardware).

- **Responsibilities**:
    
    - **Memory Access**: The MMU controls and manages access to the physical memory. It ensures that each process running on the system can only access its allocated memory space, providing memory protection.

    - **Translation**: The MMU translates virtual addresses (used by applications) to physical addresses (used by the hardware). This allows applications to use a simplified and consistent address space, while the actual data may be located in different physical memory locations.

  **Translation Lookaside Buffer (TLB)**

-   **TLB (Translation Lookaside Buffer)**:
    
    - The TLB is a small, fast cache located within the MMU. It stores recent translations of virtual memory addresses to physical memory addresses.
    - The TLB significantly speeds up the translation process by caching the most frequently used address mappings, reducing the need to perform a full address translation every time a memory access occurs.

-   **TLB Flush on Context Switch**:
    
    - **Context Switch**: A context switch occurs when the CPU switches from executing one process to another. Since each process may have its own virtual address space, the TLB entries may no longer be valid when the context switch happens.
    - **TLB Flush**: To ensure the new process uses the correct memory mappings, the TLB is often flushed (cleared) during a context switch. This prevents the use of stale or incorrect address mappings from the previous process.

**Cache Memory**

- **Description**: Caches are small, fast memory locations closer to the CPU cores. They store frequently accessed data to reduce latency.
- **Cache Levels**:
    1. **L1 Cache**:
        - **Description**: The L1 cache is the fastest and smallest cache, located directly within the CPU core.
        - **Role**: It stores the most frequently accessed data and instructions. Each core typically has its own dedicated L1 cache.
    2. **L2 Cache**:
        - **Description**: L2 is larger and slightly slower than L1. It is usually shared between cores or is dedicated per core, depending on the CPU architecture.
        - **Role**: It serves as a secondary cache to store data that is not found in L1 but is still likely to be needed by the CPU.
    3. **L3 Cache**:
        - **Description**: L3 cache is larger and slower compared to L1 and L2. It is typically shared among all the cores in the CPU.
        - **Role**: It provides a final caching layer before accessing the main memory. It helps to improve performance by reducing the time spent accessing data from the main memory.

**Bus**

- **Description**: The bus is a communication system that transfers data between components inside or outside of a computer.
- **Role**: In this context, the bus connects the CPU cores, L3 cache, and main memory. It facilitates data transfer between these components, allowing the CPU to retrieve and store data efficiently.


**Process vs Thread**

Process Control Block (PCB) 
   • Kernel needs metadata about the process 
   • PCB Contains:
      - PID, Process State, Program counter, registers 
      - Process Control info (running/stopped, priority) 
      - Page Table (Virtual memory to physical mapping) 
      - Accounting (CPU/memory usage) 
      - Memory management info (Pointer to code/stack etc.) 
      - I/O info (File descriptors) 
      - IPC info, semaphores, mutexes, shared memory, messages.

En la imagen a continuación se observa como el Kernel del sistema operativo cuenta con una tabla donde para cada proceso guarda la dirección de Mm donde está su PCB.

![[kernel_proccess_table.png]]


Thread 
   • A thread is a light weight process 
   • Shared code/heap,data and PCB 
   • Stack is different and pc 
   • Thread Stack lives in same VM

En la imagen a continuación vemos como el *Main Process* se divide en dos Threads (Thread 1 y Thread 2). Cada Thread tiene su propio Stack Mm, porque pueden estar ejecutando diferentes funciones y su propio PC (Program Counter Register) ya que van ejecutando diferentes líneas de código. Pero comparten todo lo demás Text/Code Mm, Data (Static) Mm, PCB y Heap Mm, es precisamente por porque comparten el Heap Mm y que se le conoce como sección crítica, que existen mecanismos de sincronización y de exclusión mutua como son los semáforos, para evitar que dos threads accedan a la misma dirección de Mm en el Heap al mismo tiempo. Y podríamos preguntarnos porque el sistema operativo comparte estos recursos del proceso padre entre los hilos ?. La respuesta es, porque a nivel de sistema operativo, crear y mantener un proceso es costoso, por eso el sistema operativo cuando se crea un thread reutiliza todo lo que puede del proceso padre entre los threads y lo único que vuelve a recrear es lo que no puede reutilizar, que en este caso es Stack y el PC.

![[thread.png]]
Los threads tienen sus propios Control Block para manejar sus propios datos específicos, a continuación vemos como entre esos datos  tienen un puntero al PCB del proceso padre, fíjate también como , el TCB no incluye el Page Table, ni los I/O info (File descriptors) , semáforos, etc, porque eso ya lo incluye el PCB en el padre y es común para todos los hilos.

Thread Control Block (TCB) 
     • Kernel needs metadata about the thread 
     • TCB Contains 
     • TID, Thread State, Program counter, registers 
     • Process Control info (running/stopped, priority) 
     • Accounting (CPU/memory usage) 
     • Memory management info (Pointer to stack etc.) 
     • Pointer to parent PCB

En la imagen a continuación se observa como el Kernel del sistema operativo cuenta con una tabla donde para cada thread guarda la dirección de Mm donde está su TCB. También vemos como cada thread tiene su propio PC (Program Counter)

Nota: Los threads reutilizan todo el espacio de Mm de su proceso padre, excepto el Stack Mm y el PC register, que son diferentes para cada Thread.

![[kernel_thread_table.png]]

**Process State**

Kernel processes, like user processes, go through various states during their lifecycle. Here are the different states a kernel process can be in and what each state means:
### 1. **New**

- **Description**: The process is being created. It has been admitted to the system but has not yet been loaded into memory.
- **Action**: The operating system is setting up the process’s data structures, such as the Process Control Block (PCB).

### 2. **Ready**

- **Description**: The process is ready to run and waiting for CPU time. It has all the resources it needs, except for the CPU.
- **Action**: The process is waiting in the ready queue to be scheduled by the CPU scheduler.

### 3. **Running**

- **Description**: The process is currently executing on the CPU.
- **Action**: The process is actively using the CPU to perform computations or other operations.

### 4. **Blocked/Waiting**

- **Description**: The process cannot continue executing until some event occurs, such as waiting for I/O completion, a semaphore, or a signal.
- **Action**: The process is not using the CPU and is instead waiting for a resource or event. Once the event occurs, the process is moved back to the ready state.

### 5. **Suspended (Blocked Suspended / Ready Suspended)**

- **Description**: The process is not currently eligible for execution, even if the CPU is free. It can be in either of two states:
    - **Blocked Suspended**: The process is in the blocked state but has also been swapped out of main memory to disk to free up memory.
    - **Ready Suspended**: The process is in the ready state but has been swapped out of main memory to disk.
- **Action**: The process is temporarily not eligible for execution until it is swapped back into memory.

### 6. **Terminated**

- **Description**: The process has finished executing or has been terminated by the operating system. It is no longer eligible for execution.
- **Action**: The OS cleans up the resources used by the process, and its PCB is removed.

### Additional Kernel-Specific States:

#### 7. **Zombie**

- **Description**: The process has completed execution, but its parent process has not yet read its exit status. The process's resources have been released, but its PCB remains.
- **Action**: The kernel retains minimal information about the process to allow the parent process to retrieve its exit status. Once the status is retrieved, the PCB is removed.

#### 8. **Interruptible Sleep**

- **Description**: The process is waiting for an event (like I/O completion) and can be interrupted by signals.
- **Action**: The process can be awakened by signals, moving it back to the ready state.

#### 9. **Uninterruptible Sleep**

- **Description**: The process is waiting for a non-interruptible event (e.g., waiting for disk I/O). It cannot be awakened by signals.
- **Action**: The process will only leave this state when the event it's waiting for completes.

### Summary

The states of a kernel process reflect its journey through creation, execution, waiting, and termination. Understanding these states is crucial for managing process lifecycles, optimizing CPU scheduling, and ensuring efficient system operation.


#### **Context Switching**

Ocurre cuando el kernel quita un proceso del CPU para colocar otro

TLB flush 
    • TLB stores Virtual memory mapping cache 
    • Processes CANNOT share VM mapping
    • Slow 
    • *Threads of same process are faster to switch
        • Same memory, paging 
        • As long as threads of the same process*

Nota: Context switching entre threads del mismo proceso son rápidos, pero context switching entre threads de diferentes procesos, es lento.

En la siguiente imagen vemos como el CPU tiene cargada la información del Process 100

![[context_switching_example_1.png]]

Después de un rato el CPU hace un *Context Switching* y carga la información del *Process 200*

![[context_switching_example_2.png]]

**Preemptive:**

*Preemptive* refers to a type of multitasking where the operating system has the ability to interrupt or suspend a currently running process to assign the CPU to another process. This is done based on priority, time slices, or other scheduling criteria, ensuring that all processes receive a fair share of CPU time.

   **Key Aspects of Preemptive Multitasking:**

1. **Process Interruption**:
    
    - The operating system can interrupt a running process, even if the process has not completed its current task or reached a natural stopping point (like waiting for I/O).
    - This interruption allows the OS to allocate CPU time to higher-priority processes or to ensure that all processes make progress, avoiding CPU monopolization by a single process.
2. **Scheduler Control**:
    
    - The OS scheduler is in control of deciding which process runs at any given time. It uses algorithms (like Round Robin, Priority Scheduling, etc.) to determine when to preempt a running process and switch to another one.
     
3. **Time Slices (Quanta)**:
    
    - In many preemptive systems, each process is assigned a time slice or quantum, which is the maximum amount of time it can run before the scheduler considers preempting it.
    - When the time slice expires, the process may be preempted if there are other processes in the ready queue, allowing the CPU to be shared more equitably.
4. **Fairness and Responsiveness**:
    
    - Preemptive multitasking ensures that critical or high-priority tasks get timely CPU access, improving system responsiveness, especially for real-time applications.
    - It also prevents low-priority or long-running processes from starving higher-priority or interactive processes of CPU time.

### Example:

In a preemptive system, if a process is performing a CPU-bound task but a high-priority process needs to run (e.g., a system daemon or a user-initiated action), the OS can preempt the CPU-bound task to allow the high-priority process to execute immediately.

### Summary:

**Preemptive** multitasking enhances the operating system's control over process scheduling, leading to better responsiveness and more efficient CPU utilization, especially in systems with multiple interactive or time-sensitive processes.

**Scheduling algorithms:**

Scheduling algorithms in operating systems are strategies used by the CPU scheduler to determine the order in which processes or threads are executed. The primary goal of these algorithms is to allocate CPU time efficiently, fairly, and according to specific performance criteria like response time, throughput, or fairness.

### Common Types of Scheduling Algorithms

1. **First-Come, First-Served (FCFS)**
    
    - **Description**: Processes are scheduled in the order they arrive in the ready queue. The first process that arrives is the first to be executed.
    - **Characteristics**: Simple and easy to implement, but can lead to the "convoy effect," where short processes wait for long processes to complete.
    - **Use Case**: Suitable for batch systems where processes run without needing user interaction.
2. **Shortest Job Next (SJN) / Shortest Job First (SJF)**
    
    - **Description**: The process with the shortest burst time (CPU time required) is executed next.
    - **Characteristics**: Minimizes average waiting time, but requires knowledge of future burst times, which is not always possible.
    - **Use Case**: Ideal in scenarios where process lengths are known beforehand.
3. **Priority Scheduling**
    
    - **Description**: Each process is assigned a priority, and the process with the highest priority is executed first. If two processes have the same priority, FCFS is typically used.
    - **Characteristics**: Can be preemptive or non-preemptive. Preemptive priority scheduling can lead to starvation, where low-priority processes may never execute.
    - **Use Case**: Suitable for systems where some processes are more critical than others, like real-time systems.
4. **Round Robin (RR)**
    
    - **Description**: Each process is assigned a fixed time slice (quantum). The CPU cycles through processes in the ready queue, giving each process a turn. If a process doesn't finish within its time slice, it is moved to the back of the queue.
    - **Characteristics**: Ensures fairness and good response time but can lead to higher average turnaround times if the quantum is too small or too large.
    - **Use Case**: Widely used in time-sharing systems like interactive and desktop environments.
5. **Multilevel Queue Scheduling**
    
    - **Description**: The ready queue is divided into multiple queues, each with different priority levels and scheduling algorithms. Processes are permanently assigned to a queue based on their characteristics (e.g., system processes, interactive processes).
    - **Characteristics**: Provides flexibility by allowing different types of processes to be scheduled according to different criteria.
    - **Use Case**: Used in systems that must manage a mix of process types with different performance requirements.
6. **Multilevel Feedback Queue Scheduling**
    
    - **Description**: Similar to Multilevel Queue Scheduling, but processes can move between queues based on their behavior and needs (e.g., if a process uses too much CPU, it might be moved to a lower-priority queue).
    - **Characteristics**: Provides a balance between the needs of I/O-bound and CPU-bound processes and can adapt to changing process requirements.
    - **Use Case**: Suitable for general-purpose operating systems that must handle a wide range of workloads efficiently.
7. **Shortest Remaining Time First (SRTF)**
    
    - **Description**: Preemptive version of SJF where the process with the shortest remaining time to completion is selected to run next.
    - **Characteristics**: Minimizes waiting time but requires precise knowledge of remaining burst times.
    - **Use Case**: Efficient in environments where future execution times are predictable.
8. **Earliest Deadline First (EDF)**
    
    - **Description**: A dynamic scheduling algorithm used in real-time systems where the process closest to its deadline is executed first.
    - **Characteristics**: Ensures that critical processes are completed before their deadlines but can be complex to implement.
    - **Use Case**: Ideal for real-time systems requiring strict timing guarantees.


**Multi-threaded vs Multi-process** 

   Multi-process 
    • Spin multiple processes 
    • Isolated 
    • e.g. NGINX, Postgres 
    
   Multi-threaded 
     • parent process spins multiple threads 
     • Share memory with parent 
     • E.g. MySQL, libuv

 **Concurrency Issues**

• With concurrency comes challenges 
• Two threads touching the same variable (thread safety) 
• Two processes writing to the same shared memory
![[concurrency_issues.png]]
• Two threads, both increments a global variable 
• T1 reads a value 1, T2 reads a value 1 
• T1 increments a in register, T2 also increments, 
• T1 stores 2 to memory, T2 also stores 2, (should be 3)

**Mutexes**

  • Mutex is binary lock (mutual exclusion) 
  • Thread 1 acquires a mutex succeeds. 
  • Thread 2 tries to acquire the same mutex, waits(blocks) 
  • Thread 1 does the change and release 
  • Thread 2 immediately unblocks, gets the mutex and change

![[mutexes.png]]

En la imagen anterior la *M* representa un tipo de variable espcial conocido como mutex que sólo puede ser controlada y manipulada por un thread a la vez, hasta que el thread que la está usando no la libera, otro thread no puede hacer uso de la misma.


**Semaphore**: 

Es una variable que sólo puede ser accedida en kernel mode (mientras se ejecuta código sistema opreativo). Existen dos tipos de semáforos, *Binary Semaphore* y *Counting Semaphore*

Semáforo binario: 

También conocido como MUTEX porque garantiza la exclusión mutua.

```
Struct Semaphore {
   Boolean value;
   Queue L;
}
```

A continuación vemos un fragmento de código de un programa de usuario que antes de entrar a una sección crítica (SC) llama al método wait del sistema operativo pasándole como parámetro un semáforo,bloqueando con esto la SC para que ningún otro proceso pueda leerla y posteriormente llama al método signal del SO para liberar la SC

```
while(1) 
{
  wait(s);
  CS
  signal (s) ;
}

```

Nota: Mientras se ejecuta código del Kernel, nunca va a ocurrir Preemption (Interrupción del código que se está ejecutando ) por tal razón mientras se ejecutan las funciones wait y signal nunca se va interrumpir la ejecución de ese proceso, lo cual evita que haya deadlock.

A continuación vemos la implementación de la función wait:

```
wait (Semaphose s) {
  if (s.value == 1) {
    s.value = 0;
  }  else {
    put the proces's PCB in S.L; 
    sleep ();
  } 
} 
```

Si el atributo value del semáforo está en 1 significa que el semáforo está libre y ningún proceso está usando la SC,en dicho caso el proceso pone el valor de value a 0 y entra en la SC en caso contrario si el valor de value es 0, significa que la SC está siendo ocupada por otro proceso y el proceso actual se forma en la cola del semáforo y se manda a dormir (pasa al estado Block State)

Nota: La función wait también se le puede llamar P() or Down()

A continuación vemos la implementación del método signal:

```
signal (Semaphose s) {
  if(s.L is empty) {
     s.value = 1;
  } else {
     select a process from s.L;
     wakeup();
  }
}

```

En este caso vemos como mientras la cola no esté vacía lo que hace el semáforo es ir agarrando procesos de la cola respetando el orden de llegada para permitir el acceso a
la SC, una vez que cola queda completamente vacía ahora sí el valor de value pasa a 1 para indicar que el semáforo y la SC están libres para ser usados.

Nota: El método wakeup, pasa el estado del proceso a Ready State.
      La función signal también se le puede llamar V() o Up()
    

El semáforo siempre va a garantizar el *Mutual Exclusion* porque al mandar a una cola  y a dormir los procesos cuando la SC está ocupada me garantiza esto.  También me va a garantizar el *Progress* porque nunca va a pasar que un proceso que no esté  usando la SC impida que otro proceso haga uso de la misma, esto porque cada vez que un proceso sale de la sección crítica ejecuta la función signal, que le da paso a un siguiente proceso para usar la SC. También se garantiza el que no ocurra el *Bounding Waiting* que es cuando un proceso entra una y otra vez a la sección crítica y no deja que otros procesos entren, esto se garantiza mediante la Queue en la que el semáforo va encolando a los procesos en la medida que van llegando. 

#### Compiler vs Linker vs Interpreted language vs Just In Time Compilation (JIT) vs Transpilers

Let's break down the world of compilers, linkers, interpreters, and JIT compilation! 🚀

## 1. Compiler ⚙️

**Main Components:**

- **Lexical Analyzer (Scanner):** Breaks the source code into tokens (keywords, identifiers, operators, etc.). Think of it like separating words in a sentence.
- **Syntax Analyzer (Parser):** Builds an Abstract Syntax Tree (AST) representing the structure of the code, checking for syntax errors. Like understanding the grammar of the sentence.
- **Semantic Analyzer:** Checks for meaning and type errors. Ensures the sentence makes sense logically.
- **Intermediate Code Generator:** Creates an intermediate representation (IR) of the code, often platform-independent. Like translating the sentence into a simpler form.
- **Code Optimizer:** Improves the IR for performance (e.g., removing redundant code). Like refining the sentence for clarity.
- **Code Generator:** Translates the IR into machine code (or assembly code) specific to the target platform. Like translating the sentence into another language.

**Key Concepts:**

- **Compilation:** The entire source code is translated into machine code in one go.
- **Executable File:** The output of the compiler is an executable file that can be run directly by the computer.

**Use Cases:**

- Applications where performance is critical (e.g., operating systems, games, device drivers).
- Languages: C, C++, Go, Rust

**Advantages:**

- **Fast Execution:** Compiled programs are generally faster because the code is already in machine language.
- **Early Error Detection:** Many errors are caught during the compilation process.

**Challenges:**

- **Longer Compilation Time:** The compilation process can take time, especially for large projects.
- **Platform Dependence:** Compiled code is specific to a platform, requiring recompilation for different systems.

**End-to-End Example (C):**

```
// hello.c #include <stdio.h> 
int main() { 
       printf("Hello, world!\n"); return 0; 
}
```

Compilation: `gcc hello.c -o hello` 
Execution: `./hello`

## 2. Linker 🔗

**Main Components:**

- **Object Files:** The compiler produces object files (.o or .obj) containing machine code for individual modules or compilation units.
- **Linker:** Combines these object files, along with necessary libraries, into a single executable file. Resolves references between different modules.

**Key Concepts:**

- **Linking:** The process of combining compiled code from different sources.
- **Libraries:** Pre-compiled code that can be reused in different programs.

**Use Cases:**

- Building large applications that are divided into multiple modules.
- Using external libraries.

**Advantages:**

- **Modularity:** Allows code to be organized into separate modules.
- **Code Reusability:** Libraries can be reused across different projects.

**Challenges:**

- **Link Errors:** Can occur if there are unresolved references or conflicting symbols.

**End-to-End Example (C):**

Imagine you have two files: `main.c` and `functions.c`. You compile them separately:

```
gcc -c main.c -o main.o 
gcc -c functions.c -o functions.o
```

Then, the linker combines them:

```
gcc main.o functions.o -o myprogram
```

## 3. Interpreted Language 📖

**Main Components:**

- **Interpreter:** Executes the source code line by line, without compiling it into machine code first.

**Key Concepts:**

- **Interpretation:** Code is executed directly by the interpreter.
- **Runtime Environment:** Requires an interpreter to be present at runtime.

**Use Cases:**

- Scripting, rapid prototyping, web development.
- Languages: Python, JavaScript, Ruby

**Advantages:**

- **Faster Development Cycle:** No compilation step, so changes can be tested quickly.
- **Platform Independence:** Interpreted code can run on any platform with an interpreter.

**Challenges:**

- **Slower Execution:** Interpreted programs are generally slower than compiled programs.
- **Runtime Errors:** Some errors may not be detected until runtime.

**End-to-End Example (Python):**

```
# hello.py 
print("Hello, world!")
```

Execution: `python hello.py`
## 4. Just-In-Time Compilation (JIT) 🔥

**Main Components:**

- **Interpreter:** Initially interprets the code.
- **JIT Compiler:** During runtime, frequently executed parts of the code are compiled into machine code for better performance.

**Key Concepts:**

- **Hybrid Approach:** Combines the benefits of interpretation and compilation.
- **Dynamic Compilation:** Code is compiled during runtime, based on execution patterns.

**Use Cases:**

- Languages that aim for both fast development and reasonable performance.
- Languages: Java, JavaScript (V8 engine)

**Advantages:**

- **Good Performance:** Can achieve performance close to compiled languages for frequently used code.
- **Faster Startup Time:** Starts quickly like an interpreter, then optimizes during runtime.

**Challenges:**

- **Complexity:** JIT compilation is complex to implement.
- **Warm-up Period:** Performance might be slower initially until the JIT compiler kicks in.

**End-to-End Example (Java - Simplified):**

```
// HelloWorld.java
public class HelloWorld {
  public static void main(String[] args) {
    System.out.println("Hello, world!");
  }
}
```

Compilation: `javac HelloWorld.java` (creates bytecode)
Execution: `java HelloWorld` (JVM interprets bytecode, then JIT compiles frequently used parts)

## 5. Transpilation 🔄

**Main Components:**

- **Transpiler (Source-to-Source Compiler):** Reads source code written in one programming language (or a specific version of a language) and translates it into equivalent source code in another language (or an older version of the same language).

**Key Concepts:**

- **Source-to-Source Translation:** The input and output are both source code.
- **Compatibility:** Often used to make newer code compatible with older environments or to bridge between different languages.

**Use Cases:**

- **Modern JavaScript to Older JavaScript:** Transpiling modern JavaScript (ES6+) to ES5 for compatibility with older browsers. Babel is a popular tool for this.
- **TypeScript to JavaScript:** TypeScript is a superset of JavaScript that adds static typing. It's transpiled to regular JavaScript before it can be run in a browser or Node.js.
- **CoffeeScript to JavaScript:** CoffeeScript is a language that compiles down to JavaScript.
- **JSX to JavaScript:** JSX, used in React, is a syntax extension that looks like HTML within JavaScript. It's transpiled to regular JavaScript.

**Advantages:**

- **Use Modern Features:** Developers can use the latest language features and syntax, even if the target environment doesn't support them.
- **Cross-Platform Compatibility:** Can help bridge the gap between platforms or environments with different language support.
- **Improved Code Quality:** Transpilers can sometimes enforce coding standards or perform optimizations during the translation process.

**Challenges:**

- **Added Build Step:** Introduces an extra step in the build process.
- **Debugging Complexity:** Debugging can be more difficult because the code running in the browser might not be the same as the code you wrote. Source maps help with this.
- **Potential Performance Overhead:** The transpiled code might not be as efficient as code written specifically for the target environment.

**End-to-End Example (TypeScript):**

```
// greeter.ts (TypeScript)
function greet(name: string) {
  return "Hello, " + name;
}

let message = greet("World");
console.log(message);
```

Transpilation: `tsc greeter.ts` (TypeScript compiler)

This will produce `greeter.js` (JavaScript) that browsers can understand, even if they don't natively support TypeScript.

**Key Differences Compared to Other Tools:**

- **Compiler vs. Transpiler:** Compilers translate to lower-level code (machine code or bytecode), while transpilers translate between source code languages.
- **Interpreter vs. Transpiler:** Interpreters execute code directly, while transpilers generate code that needs to be executed separately (by an interpreter or other means).

## Comparison Table 📝

| Feature         | Compiler       | Linker           | Interpreter  | JIT                 | Transpiler       |
| --------------- | -------------- | ---------------- | ------------ | ------------------- | ---------------- |
| Translation     | Entire program | Combines objects | Line by line | Dynamic, hybrid     | Source-to-source |
| Execution       | Fast           | Fast             | Slow         | Near compiled speed | Varies           |
| Error Detection | Early          | During linking   | Runtime      | Runtime             | Early            |
| Platform        | Dependent      | Dependent        | Independent  | Mostly independent  | Varies           |
| Development     | Slower         | Moderate         | Faster       | Moderate            | Moderate         |
| Use Cases       | Performance    | Large projects   | Scripting    | Java, modern JS     | Compatibility    |
Java and C# fit into the category of **Just-In-Time Compiled (JIT)** languages.  

Here's why:

- **Compilation to Bytecode/Intermediate Language:** Both Java and C# are first compiled from source code into an intermediate form. For Java, this is bytecode, and for C#, it's Common Intermediate Language (CIL). This intermediate code is platform-independent.  
    
- **Virtual Machine Execution:** This intermediate code is then executed by a virtual machine. For Java, it's the Java Virtual Machine (JVM), and for C#, it's the Common Language Runtime (CLR).  
    
- **JIT Compilation at Runtime:** The virtual machine doesn't directly interpret the bytecode/CIL. Instead, it uses a Just-In-Time (JIT) compiler to translate frequently used portions of the intermediate code into native machine code
    
    _during runtime_. This allows for performance optimization based on the specific hardware and execution patterns.

**DLLs and JIT Compilation:** DLLs contain the intermediate language code (CIL in .NET). The JIT compiler, running within the CLR, then compiles portions of this CIL code into native machine code at runtime, regardless of whether that CIL came from the main executable or a DLL.