
-- Página de Arturo Velazquez  donde publica Reels de System Design. Tiene ejemplos de errores de TicketMaster, Twitter, etc y sus soluciones

https://www.facebook.com/profile.php?id=100008563876807&sk=reels_tab

-- Video donde Ashish explica las estrategías y etapas a abordar en una entrevista de System Design

https://www.youtube.com/watch?v=l3X1t3kpmwY

-- Tipos de bases de datos y cuando usarlas:

https://blog.algomaster.io/p/15-types-of-databases

-- Pasos para abordar un problema de System Design

   1. Functional Requirements
   2. No Functional Requirements
   3. Resources Estimation
   4. Api Design
   5. Data Models
   6. High-level Design
   7. Design Deep Dive



![[software_design_architecture_stack.png]]

**1. Clean Code**

- **Definition**: Clean code refers to code that is easy to understand, easy to change, and easy to maintain. It follows best practices and coding standards to ensure readability and quality.
- **Focus**: Readability, maintainability, simplicity.

**2. Programming Paradigms**

- **Definition**: Programming paradigms are styles or approaches to programming based on distinct concepts and principles. Examples include procedural programming, functional programming, and object-oriented programming.
- **Focus**: Methodologies and principles for writing and structuring code.

  **2.1. Imperative Programming**

	- **Definition**: A paradigm that uses statements to change a program's state. It focuses on describing **how** a program operates through a sequence of commands.
	- **Key Concepts**: Variables, loops, conditionals, functions/procedures.
	- **Languages**: C, Fortran, Python (can also be used in other paradigms).
	- **Example**:

```
int sum = 0;
for (int i = 1; i <= 10; i++) {
    sum += i;
}
```

 **2.2 Procedural Programming**

- **Definition**: A subset of imperative programming that structures programs into procedures or functions. It focuses on **reusability** and **modularity**.
- **Key Concepts**: Procedures/functions, code reuse, modularity.
- **Languages**: C, Pascal, Ada.
- **Example**:

```
void add(int a, int b) {
    printf("%d\n", a + b);
}
add(2, 3);
```

 **2.3 Object-Oriented Programming (OOP)**
   
- **Definition**: A paradigm that organizes software design around data, or objects, rather than functions and logic. Objects are instances of classes, which can encapsulate data and behavior.
- **Key Concepts**: Classes, objects, inheritance, polymorphism, encapsulation, abstraction.
- **Languages**: Java, C++, Python, Ruby.
- Example:

```
class Animal {
    String name;
    void speak() {
        System.out.println("Generic animal sound");
    }
}
class Dog extends Animal {
    void speak() {
        System.out.println("Bark");
    }
}
Animal myDog = new Dog();
myDog.speak();  // Output: Bark
```

**2.4 Functional Programming**

- **Definition**: A paradigm that treats computation as the evaluation of mathematical functions and avoids changing state and mutable data. It emphasizes **what** to solve rather than **how** to solve it.
- **Key Concepts**: Pure functions, immutability, first-class functions, higher-order functions, recursion.
- **Languages**: Haskell, Lisp, Erlang, Scala, F#.
- **Example**:

```
add a b = a + b
main = print (add 2 3)

```

**2.5 Declarative Programming**

- **Definition**: A paradigm that expresses the logic of computation without describing its control flow. It focuses on **what** the program should accomplish rather than **how** to accomplish it.
- **Key Concepts**: High-level statements, lack of explicit control flow.
- **Languages**: SQL, HTML, CSS.

```
SELECT name FROM users WHERE age > 21;
```

**2.6 Event-Driven Programing**

- **Definition**: A paradigm in which the flow of the program is determined by events such as user actions, sensor outputs, or message passing from other programs.
- **Key Concepts**: Event handlers, listeners, callbacks.
- **Languages**: JavaScript, C#, VB.NET.
- **Example**:

```
document.getElementById("myButton").addEventListener("click", function() {
    alert("Button clicked!");
});

```

**2.7 Concurrent Programming**

- **Definition**: A paradigm that deals with the execution of multiple computations at the same time. It focuses on managing multiple threads or processes to achieve parallelism.
- **Key Concepts**: Threads, synchronization, locks, concurrent data structures.
- **Languages**: Java, C#, Go.
- **Example**:

```
class MyRunnable implements Runnable {
    public void run() {
        System.out.println("Thread is running");
    }
}
Thread thread = new Thread(new MyRunnable());
thread.start();
```

**2.8 Reactive Programming**

- **Definition**: A paradigm oriented around data flows and the propagation of change. It deals with asynchronous data streams and the time-varying nature of data.
- **Key Concepts**: Observables, observers, streams, event-driven architecture.
- **Languages**: JavaScript (RxJS), Java (Reactor), Scala (Akka).
- **Example**:

```
const { fromEvent } = rxjs;
fromEvent(document, 'click')
    .subscribe(event => console.log(event));

```

**Differences Between Event Driven and Reactive Paradigm**

**Event-Driven Programming**

1. **Focus**:
    
    - **Event Handling**: Event-driven programming primarily focuses on responding to events such as user actions (clicks, keystrokes), messages from other programs, or sensor outputs. Each event has an associated handler that processes the event.
    - **Control Flow**: The flow of the program is determined by the occurrence of events and the corresponding event handlers.

1. **Key Concepts**:
    
    - **Events**: Actions or occurrences recognized by the software.
    - **Event Handlers/Listeners**: Functions or methods that get executed in response to an event.
    - **Event Loop**: A mechanism that listens for events and dispatches them to the appropriate handlers.
3. **Usage**:
    
    - **User Interfaces**: GUI applications, web development (JavaScript).
    - **Network Servers**: Servers that handle incoming requests as events (Node.js).
4. **Examples**:

```
document.getElementById("myButton").addEventListener("click", function() {
    alert("Button clicked!");
});
```

**Reactive Programming**

1. **Focus**:
    
    - **Data Streams and Change Propagation**: Reactive programming focuses on asynchronous data streams and the propagation of change. It deals with the continuous flow of data and the dynamic nature of data over time.
    - **Declarative Style**: It emphasizes a declarative style where you specify what to do with data streams rather than how to handle individual events.
2. **Key Concepts**:
    
    - **Observables**: Data sources that can emit multiple values over time.
    - **Observers**: Consumers of the data emitted by observables.
    - **Subscriptions**: Connections between observables and observers.
    - **Operators**: Functions that allow you to transform, filter, combine, and manage data streams.
3. **Usage**:
    
    - **Complex Asynchronous Systems**: Systems requiring complex asynchronous data flows and event handling, such as real-time data processing, interactive applications, and complex user interfaces.
    - **Reactive Extensions**: Libraries like RxJS (JavaScript), Reactor (Java), and Akka Streams (Scala) that provide tools for reactive programming.

4. **Example (RxJS)**:

```
const { fromEvent } = rxjs; 
const { map } = rxjs.operators; 
const clicks = fromEvent(document, 'click'); 
const positions = clicks.pipe(map(event => event.clientX)); positions.subscribe(x => console.log(x));
```

**Comparison**:

1. **Granularity**:
    
    - **Event-Driven**: Deals with discrete events and handlers. Each event is processed individually.
    - **Reactive**: Deals with continuous streams of data. Emphasizes the flow and transformation of data over time.
2. **Abstraction Level**:
    
    - **Event-Driven**: Lower level, focusing on individual events and handlers.
    - **Reactive**: Higher level, focusing on data streams and the relationships between them.
3. **Programming Style**:
    
    - **Event-Driven**: Imperative style, specifying explicit actions for each event.
    - **Reactive**: Declarative style, specifying what should happen with data streams.

4. **Use Cases**:
    
    - **Event-Driven**: Suitable for simpler event-handling scenarios, like GUIs or network servers.
    - **Reactive**: Suitable for more complex scenarios involving asynchronous data flows, like real-time data processing or interactive UIs.

In summary, while both paradigms handle events and asynchronous operations, event-driven programming is more about individual events and their handlers, whereas reactive programming is about managing and transforming streams of data over time. Reactive programming provides a more powerful and flexible approach for dealing with complex asynchronous data flows and change propagation.

**3. Object-Oriented Programming (OOP)**

- **Definition**: OOP is a programming paradigm based on the concept of objects, which contain data and methods. It promotes principles such as encapsulation, inheritance, and polymorphism, abstraction.
- **Focus**: Code organization around objects and classes.

**4. Design Principles**

- **Definition**: Design principles are guidelines for writing code that is clean, understandable, and maintainable. Examples include SOLID principles, DRY (Don't Repeat Yourself), and KISS (Keep It Simple, Stupid).
- **Focus**: Best practices for writing high-quality code.

**5. Design Patterns**

- **Definition**: Design patterns are reusable solutions to common software design problems. Examples include Singleton, Factory, Observer, and Strategy patterns.
- **Focus**: Solutions to specific, recurring problems in software design.

**6. Architectural Principles**

- **Definition**: Architectural principles are fundamental guidelines for designing the overall structure of a software system. Examples include separation of concerns, modularity, and scalability.
- **Focus**: High-level guidelines for system architecture.

**7. Architectural Styles**

- **Definition**: Architectural styles define the overall layout and interaction patterns of a software system. Examples include client-server, microservices, and event-driven architecture.
- **Focus**: Structuring and organizing the system.

**8. Architectural Patterns**

- **Definition**: Architectural patterns are general, reusable solutions to commonly occurring problems in software architecture. Examples include Layered Architecture, MVC (Model-View-Controller), and CQRS (Command Query Responsibility Segregation).
- **Focus**: Templates for solving architectural challenges.

**9. Enterprise Patterns**

- **Definition**: Enterprise patterns are specialized design patterns that address the needs of enterprise-level applications. Examples include Unit of Work, Repository, and Service Locator patterns.
- **Focus**: Solutions for complex, large-scale enterprise applications.


## System performance

El performance hace referencia a la eficiencia y capacidad de un sistema para procesar y entregar resultados, teniendo en cuenta el volumen de peticiones que está recibiendo, el voumen de datos que maneja y la capacida de hardware que tiene.

Aspectos que  pueden desestabilizar el performance de nuestro sistema:
     - Volumen de datos que manejamos.
     -  Volumen de peticiones que recibimos.
     -  Hardware sobre el que se ejecuta nuestro sistema.

En este sentido, nuestro objetivo es tratar de incrementar nuestra carga de trabajo manteniendo nuestro performance estable buscando que se degrade lo menos posible.

Principios para alcanzar un buen performance:

-- Alto grado de eficiencia para procesar una solicitud que se alcanza al: 

  - Optimizar el uso de nuestros recursos de cómputo (CPU, Memoria Red, Disco)
  - Optimizar el código que escribimos, de aquí la importancia de hacer uso de estructuras de datos y algoritmos adecuados a la problemática que estemos resolviendo. 
  - Optimizar nuestros sistemas de almacenamiento. De aquí la importancia de seleccionar la BD que mejor se adecue al problema que estamos resolviendo, junto con el diseño de un buen esquema de BD de datos, así como, los tipos de datos y el uso de índices de manera responsable.
  -  Eficientar las queries que escribimos para recuperar la información de nuestras BD. De aquí la importancia del uso del EXPLAIN en sistemas de BD como MySQL y Postgres para entender como el motor de base de datos procesa nuestras queries y poder optimizarlas en caso de que el resultado no sea el óptimo, por ejemplo, un alto número de lectura en rows implica un mayor número de lecturas al disco duro, lo cual no es bueno para el rendimiento de nuestro sistema.
  -  Hacer uso de sistemas de caché.

-- Alto grado de concurrencia para procesar varias solicitudes que se alcanza al:

- Contar con hardware y software que nos permita recibir, encolar y ejecutar múltiples peticiones simultáneamente.

-- Adecuada capacidad de harware (CPU, Memoría, Disco y Red) que se alcanza al:

 - Incrementar estos recursos una vez que identificamos que son la causa del deterioro de nuestro performance. Aquí la importancia de contar con herramientas que nos permitan monitorizar estos recursos de los servidores donde se ejecutan nustras aplicaciones. 

Cuales son los problemas de performance que podemos llegar a  afrontar ?

 **Latency:** 
 
 Como minizamos la latencia en nuestro sistema ?
 
   CPU: Como  maximizamos el uso del CPU?
   Memory: Como minimizamos la latencia relacionada a la Mm ?
   Network: Como minimizamos la latencia relacionada a la transferencia relacionada por la red
   Disk: Como mejoramos la utilizanción del disco duro y la latencia relacionada a la escritura y lectura de datos ?
       
 **Concurrency:** 
 
 Como la concurrencia puede impactar en el rendimiento de nuestro sistema  y como un buen manejo del Locking y Coherence puede ayudarnos a mantener un buen rendimiento ?
 
   Locking: 
   
   Como podemos usar el pessimistic locking y el optimistic locking para mejorar nuestro sistema ?
     Pessimistic
     Optimistic
 
   Coherence

 **Caching:** 
 
 Como los diferentes tipos de cache nos pueden ayudar a mejora el rendimiento de nuestro sistema ?
        Static Data: Como cacheamos datos estáticos  ?
        Dynamic Data: Como cacheamos datos dinámicos ?

-- Objetivos del System Performance:

  Minimizar la latencia en el ciclo de Request/Response. Esta se mide en unidades de tiempo que depende en el tiempo de espera y el tiempo de procesamiento.

  Maximizar el redimiento (throughtput) de nuestra aplicación que se refiere al número de request que un sistema puede procesar en un período de tiempo (Rate of request processing). Que a su vez depende de la latencia y la capacidad de nuestro servidor (CPU,Memoria, Disco Duro, etc )

-- Métricas para medir el perfmance de nuestro sistema:

Latency: Afecta la experiencia de usuario y deseamos que sea lo más bajo posible

![[latencia.png]]
En la imagen anterior observamos en el eje Y el número de request y en el X el tiempo (latencia) en milisegundos que el sistema tarda en responder. Se puede ver que la mayoría de los request se responden en menos de 4000 ms. El tail latency agrupa aquellas request que tardan más de lo común y es importante indentificarlas para poder determinar las causas y disminuirlas al máximo posible. 


Throughtput (Rendimiento): Impacta en el número de usuarios que soporta simultáneamente nuestro sistema

Errors (Timeouts): Impacta en el correcto funcionamiento de nuestro sistema y deseamos que no hay ninguno

Resources Staturation: Se refiere a la capacidad de hardware de nuestro servidor y nos ayuda a saber si nuestro hardware se está ejecutando por debajo de sus capacidades o se encuentra sobresaturado.

**Latency:**

**Network latency:**

*Elementos que influyen en la latencia de red:* 

  Data transfer(Globlal/Regional/Local Network)
  TCP Connection
  SSL/TLS Connection

*Mecanismos de mitigación de la latencia de red:*

Para mitigar la latencia en red, debemos ser cuidadosos en el volumen de datos que transmitimos sobre la red, de aquí la importancia de evitar en las consultas los SELECT * ya que pudiéramos traer columnas que en realidad no vamos a necesitar en el cliente. 
Hacer uso de mecanismos eficientes  de formato y compreción(Gzip) de datos y de protocolos. Por ejemplo para la comunicación entre microservicios podemos usar GRPC que por debajo hace uso de http2 y formato binario para el intercambio de los datos

Por otro lado, una forma que tenemos de mitigar la creación de conexiones es reutilizando conexiones que se hayan creado previamente (Pool Connections. Ejemp: Crear un Pool de conexiones entre el servidor web y servidor de BD para reutilizar estas conexiones en diferentes requests. Verificar o validar que las librerías que utilicemos para comunicarnos con servicios externos hagan uso de conexiones persistentes (Persistent conexions) para atender varios request. Los navegadores muchas veces hacen uso de las conexiones persistentes para atender varios requests.

**Memory Latency:**

*Situaciones que influyen en la latencia de memoria:*

  Se está por llenar la memoria (Finite Heap Memory): Cuando un proceso está a punto de quedarse si memoria el Garbage Collector se comienza a ejecutar más agresivamente lo cual puede impactar en el performance y hacer que disminuya. 
  
  Se rebasa la memoria (Large Memory Heap): Cuando se rebasa la memoria física disponible el sistema operativo hace uso de lo que se conoce como swapping que nos es más que hacer uso del disco duro para acomodar los datos excedentes en la memoria.

  Ejecución del Garbage Collector: La ejecución del algoritmo del Garbage Collector hace que se incremente el consumo de recursos y si este tiene que liberar una gran cantidad de objetos de la memoria puede provocar que disminuya el rendimiento de nuestro sistema.

   Database Buffer Memory: Todas las operaciones sobre la base de datos son procesadas primeramente a nivel de memoria, cada vez que ejecutamos una consulta el motor de base datos primero verifica si esa información se ha cargado previamente y se encuentra en memoría. Los índices y páginas de datos que son frecuentemente accedidas, se guardan en memoria.

*Estrategías de mitigación de la latencia de memoria:*

  Hacer uso del garbage collector para limpiar la memoria.

  Hacer un uso eficiente de las caché (Redis y Memcahed) invalidando aquellas variables que ya estén caducadas.

   Cerrar adecuadamente aquellos Files Handles (Manejadores de archivos) y Network Connections (Conexiones de red) que ya no estemos ocupando.

   Hacer uso de estructuras de datos eficientes que no ocupen demasiada memoria.

   Hacer uso de las Weak/Soft References para que un objeto sea más facilmente elegible para ser eliminado o limpiado de la memoria por el Garbage collector

   Weak References:

   A weak reference is a reference that does not prevent the garbage collector from collecting the object. If the only references to an object are weak references, the garbage collector can still collect the object. Weak references are useful when you want to keep a reference to an object, but you don't want to prevent it from being garbage collected.

  Soft References:

   A soft reference is a reference that is stronger than a weak reference, but weaker than a strong reference. Soft references allow the garbage collector to collect the object, but only if the system is low on memory. Soft references are useful when you want to keep a reference to an object, but you're willing to let the garbage collector collect it if memory is low.

   Evitar procesos que consuman grandes cantidades de memoria (Ejemp: Batch Processing) porque esto hace que el garbage collector tenga que trabajar más, de ser posible dividir esos grandes procesos en otros más pequeños.

   Siempre que sea posible y el lenguaje de programación nos lo permita hacer uso de un algoritmo de garbage collector que mejor se adecue a nuestro sistema o proceso. Por ejemplo hay algoritmos que se adecuan mejor a procesos de batching y otros a proceso que se ejecutan en vivo constantemente

   Optimizar el buffer de memoria de la BD lo cual podemos lograr al mantener normalizada nuestra BD, ya que esto reduce la duplicación de datos y por consigujente el uso del buffer de memoria. 
   Otra forma en la que podemos disminuir el uso del buffer de Mm de la BD es priorizar Compute over Storage, es decir, siempre que un campo pueda ser facilmente calculado, debemos evitar guardarlo, ya que sería un dato menos a tener en el buffer de Mm. 

*Estrategías de mitigación de la latencia de acceso a disco:*

  ![[disk_latency_approches.png]]

   Hay tres momentos principales en los que necesitamos leer del disco 

   *Web Content Files:* 
   
   La lectura de archivos html, css, javascript, imágenes, desde el disco duro puede generar latencia. Un Reverse Proxy como Nginx aunque no es su fuerte, puede cachear contenido estático como el anterior y servirlo de manera más rapida. Otra solución para evitar leer contenido del web server es hacer uso de un sistema de cache como Varnish puede cachear páginas enteras.

   *Logging:* 
   
   Escribimos en un archivo de logs. Cada vez que nuestro proceso intenta escribir en un archivo es muy probable que el cpu lo suelte para atender a otro proceso que está esperando en ser atendido, a esto se le conoce como Context Switching y trae un costo en el uso del CPU. Para minimizar esto pudiéramos agrupar varias escrituras y escribir en batch al archivo de logs. 

   Otra estrategía para minimizar el context switching es ejecutar las escrituras en los logs en un hilo de ejecución por aparte que haga esa tarea, de este modo el hilo principal no es forzado hacer el context switch, a esto se le concoce como *Asynchronous Logging*. La desventaja de este enfoque es que si nuestro hilo de ejecución falla es posible que nuestro hilo hijo que hace el logging puede fallar también.

   *DB Disk Access:* 
   
   Otro momento en el que podemos generar latencia es cuando hacemos queries y el motor de base de datos necesita leer los datos del disco duro. Para minimizar esto podemos apoyarnos en una cache como redis para acceder a datos que son frecuentemente accedidos y no varían mucho en el tiempo.
   
   En  caso de que identifiquemos que la cantidad I/O operations está generando gran parte de la latencia, una opción sería denormalizar los datos, ya que si bien tener los datos normalizados nos ayuda en temas de la optimización de la Mm (Buffer BD) ya que hay menos datos duplicados, por otro lado implica que los datos estén más dispersos lo cual genera un mayor cantidad de operaciones de lectura y escritura sobre el disco duro. 
   
   El uso de índices también nos ayuda a disminuir la posibilidad de que el motor de base de datos haga un full scan sobre la tabla lo cual es muy costoso en temas de lectura y escritura y que en su lugar el motor pueda leer directamente las filas solicitadas.

   Podemos hacer uso de la optimización de nuestras consultas para ayudar al motor de base de datos durante su fase de *Execution Planning* a eficientar la lectura de datos.

   Adicional a lo anterior ya a nivel de hardware podemos hacer uso de discos de estados sólidos(SSD) que manejen un alto nivel de rendimiento en operaciones de escrituras y lectura (IOPS). De igual forma el uso de configuraciones RAID donde se tiene la información de forma redundante en diferentes discos duros, nos puede ayudar a disminuir la latencia ya que se puede hacer lecturas de datos en paralelo.

*Estrategías de mitigación de la latencia en el CPU:*

   Algoritmos ineficientes: 
   
   Como desarrolladores de software debemos ser conscientes de este punto para que siempre busquemos hacer uso de estructuras de datos y algoritmos que le faciliten al CPU la ejecución de nuestra programa o tarea. 

   Context Switching: 
   ![[context_switching.png]]
   
   Es una situación que se da al momento de que el CPU deja de atender a un proceso para darle tiempo de procesamiento a otro, durante ese momento el CPU tiene guardar el estado del proceso actual en Memoria, lo que se conoce como Process Control Block (PCB) que entre otras cosas contiene el identificador del proceso, la línea que estaba ejecutando al momento de la interrupción, los valores almacenados en los registros, etc, adicional a esto tiene que recuperar de la memoria el PCB del proceso que va a ejecutar y todo esta dinámica puede implicar que se gasten varios milisegundos en este tipo de tareas. 
   
   Cada vez que nuestro programa hace una operación de I/O ( Escritura o de lectura ) puede estar provocando una situación de context switching, ejemplo de esto tenemos cuando escribimos o leemos de un archivo (Logs), hacemos un request al endpoint de un API, leemos datos del disco duro tal como cuando ejecutamos una query en nuestra base de datos, etc.

   Para minimizar el impacto del context switching podemos hacer uso de los siguientes mecanismos:

  *Batch/Async IO:* Ejecutar procesos de escrituras en los logs, así como lecturas/escrituras a la  BD en Batch en lugar de uno en uno.  Realizar tareas como la escritura en logs de manera asíncrona en un hilo de ejecución aparte para que el CPU no interrumpa el hilo principal de ejecución.

 *Single Threaded Model:* Consiste en tener un hilo principal de ejecución que recibe todos los request de nuestro sistema y mandar a hilos secundarios todas aquellas operaciones de I/O, esto es algo que ya hacen Node.js y Nginx.

 *Thread Pool Size:* Aquí se hace referencia al número de hilos que creamos en un momento determinado, evitar caer en la trampa de creer que por el hecho de que tengamos más hilos creados significa que nuestra aplicación va a ir más rápida, ya que el número de Core del CPU es limitado y no va a poder atender a todos al mismo tiempo,  por tal razón lo ideal es tener una cantidad de hilos similar al número de Core con los que cuenta nuestro CPU.


*Costos de Latencia:*

|                                     | Operation      | ns         | µs     | ms                          | note |
| ----------------------------------- | -------------- | ---------- | ------ | --------------------------- | ---- |
| L1 cache reference                  | 0.5 ns         |            |        |                             |      |
| Branch mispredict                   | 5 ns           |            |        |                             |      |
| L2 cache reference                  | 7 ns           |            |        | 14x L1 cache                |      |
| Mutex lock/unlock                   | 25 ns          |            |        |                             |      |
| Main memory reference               | 100 ns         |            |        | 20x L2 cache, 200x L1 cache |      |
| Compress 1K bytes with Zippy        | 3,000 ns       | 3 µs       |        |                             |      |
| Send 1K bytes over 1 Gbps network   | 10,000 ns      | 10 µs      |        |                             |      |
| Read 4K randomly from SSD*          | 150,000 ns     | 150 µs     |        | ~1GB/sec SSD                |      |
| Read 1 MB sequentially from memory  | 250,000 ns     | 250 µs     |        |                             |      |
| Round trip within same datacenter   | 500,000 ns     | 500 µs     |        |                             |      |
| Read 1 MB sequentially from SSD*    | 1,000,000 ns   | 1,000 µs   | 1 ms   | ~1GB/sec SSD, 4X memory     |      |
| Disk seek                           | 10,000,000 ns  | 10,000 µs  | 10 ms  | 20x datacenter roundtrip    |      |
| Read 1 MB sequentially from disk    | 20,000,000 ns  | 20,000 µs  | 20 ms  | 80x memory, 20X SSD         |      |
| Send packet CA -> Netherlands -> CA | 150,000,000 ns | 150,000 µs | 150 ms |                             |      |

![[cost_access_time.png]]
  
-- Coherence Delays

![[coherence_delays.png]]
   
## End System Performance Section


-- CAP Theorem

**Consistency** refers to a system's ability to ensure that all nodes read the same data after a write operation. 

Example: If the system prioritizes consistency, it may wait for all replicas to be updated before committing a write, making it less available.

**Availability** means that a read or write request always succeeds, even if the result is inconsistent. 

Example: If the system prioritizes availability, it may commit a write immediately and return a result to the client, but it cannot guarantee consistency as there may be a delay in updating the replicas.

**Partition Tolerance** is the ability of a distributed system to continue functioning when network partitions occur, preventing nodes from communicating with each other.

Note: In Distributed architecture, Partition Tolerance seems to be a must-have feature. it is necessary to choose between Consistency or Availability. In microservices architectures choose Partition Tolerance with High Availability and follow Eventual Consistency.

https://www.youtube.com/watch?v=KmGy3sU6Xw8

In the YouTube video "My thoughts on the [CAP theorem](https://www.amazon.com/gp/search?ie=UTF8&tag=summarizetech-20&index=aps&keywords=CAP%20theorem)," Hussein Nasser discusses the significance of the CAP theorem for back-end engineers working with distributed systems. The CAP theorem, which stands for Consistency, Availability, and Partition Tolerance, sets conflicting goals for distributed systems. Consistency ensures that all nodes read the same data after a write operation, while availability guarantees that read or write requests always succeed. Partition Tolerance allows a distributed system to function when network partitions occur. Nasser explains that if a system has the possibility of partitioning, it cannot be both consistent and available at the same time. He uses examples to illustrate the trade-offs between consistency and availability and discusses a system design approach that prioritizes consistency over availability. Nasser also clarifies the difference between consistency in the context of the CAP theorem and consistency in the context of ACID properties and emphasizes the importance of consistency in certain contexts. Overall, Nasser emphasizes that consistency is an important consideration in designing distributed systems but may not always be achievable.

See less

- **[00:00:00](https://youtube.com/watch?v=KmGy3sU6Xw8&t=0)** In this section of the YouTube video titled "My thoughts on the CAP theorem," the host, Hussein Nasser, explains the importance of the CAP theorem for back-end engineers working with distributed systems. The CAP theorem stands for Consistency, Availability, and Partition Tolerance. **Consistency refers to a system's ability to ensure that all nodes read the same data after a write operation. Availability means that a read or write request always succeeds, even if the result is inconsistent. Partition Tolerance is the ability of a distributed system to continue functioning when network partitions occur, preventing nodes from communicating with each other.** The host emphasizes that consistency, availability, and partition tolerance are conflicting goals, and engineers must make trade-offs based on their specific requirements.
- **[00:05:00](https://youtube.com/watch?v=KmGy3sU6Xw8&t=300)** In this section of the YouTube video titled "My thoughts on the CAP theorem," the speaker discusses the implications of the CAP theorem, which states that in a distributed system, a choice must be made between consistency, availability, and partition tolerance. The speaker explains that if a system has the possibility of partitioning, then it cannot be both consistent and available at the same time. 
- He uses an example of a master node and two read replicas to illustrate this point. If the system prioritizes availability, it may commit a write immediately and return a result to the client, but it cannot guarantee consistency as there may be a delay in updating the replicas. Conversely, if the system prioritizes consistency, it may wait for all replicas to be updated before committing a write, making it less available. The speaker also mentions an example from YouTube's early days where a replication issue led to inconsistencies between the master node and read replicas, resulting in an available but inconsistent system.
- **[00:10:00](https://youtube.com/watch?v=KmGy3sU6Xw8&t=600)** In this section of the YouTube video titled "My thoughts on the CAP theorem," the speaker discusses a system design approach that prioritizes consistency over availability. In this design, when a user makes a request, the system writes to multiple replicas and only commits the change once all replicas confirm. If a user tries to read during this process, they will receive the old result, but the system remains consistent. However, this approach may result in unavailability if a network error occurs during the synchronous update process. The designer has two choices: either fail the request and remain consistent but unavailable, or retry the request until it succeeds, remaining eventually available but with increased latency. The speaker concludes that in the context of the CAP theorem, the system can be consistent and partition tolerant, but not essentially available.
- **[00:15:00](https://youtube.com/watch?v=KmGy3sU6Xw8&t=900)** In this section of the YouTube video titled "My thoughts on the CAP theorem," the speaker discusses the concept of consistency in the context of the CAP theorem and how it differs from consistency in the context of ACID (Atomicity, Consistency, Isolation, Durability) properties. The speaker explains that consistency in ACID refers to maintaining data consistency within a single transaction, while the consistency in the CAP theorem refers to maintaining consistency in reads across the entire system. The speaker also discusses the importance of consistency in certain contexts, such as banking systems, where maintaining data accuracy is crucial. Overall, the speaker emphasizes that consistency is an important consideration in designing distributed systems, but it may not always be achievable in every situation.


-- Polygot Persistence:


   **Polyglot Persistence** in microservice architecture refers to the practice of using different types of databases or storage technologies for different microservices, depending on their specific needs. Instead of relying on a single database type for the entire application, each microservice selects the best-fit database to optimize performance, scalability, and data modeling.

---

### **Why Polyglot Persistence?**

Microservices are designed to be independently developed, deployed, and scaled. Each microservice may have unique requirements for data storage, and using the same database type across all services can lead to inefficiencies. Polyglot persistence allows:

- **Flexibility** – Choose the right database for the right job.
- **Scalability** – Scale different parts of the system independently.
- **Performance Optimization** – Use databases that fit the workload (e.g., caching with Redis, transactions with PostgreSQL).
- **Data Modeling** – Store data in formats best suited for the service (e.g., documents, graphs, key-value pairs).

---

### **Examples of Polyglot Persistence in Microservices**

1. **User Service** – Uses **PostgreSQL** or **MySQL** for relational data and transactions.
2. **Search Service** – Uses **Elasticsearch** for full-text search.
3. **Recommendation Service** – Uses **Neo4j** for graph-based recommendations.
4. **Session Management** – Uses **Redis** for in-memory caching and session data.
5. **Order Processing** – Uses **MongoDB** for flexible schema and order data storage.
6. **Analytics Service** – Uses **Apache Cassandra** for time-series data and scalability.

---

### **Benefits**

- **Optimized Performance**: Tailor the database to the microservice’s workload.
- **Fault Isolation**: Database issues in one service don’t affect others.
- **Technology Agnostic**: Teams can choose different tech stacks based on expertise.

---

### **Challenges**

- **Complexity**: Managing multiple databases increases operational overhead.
- **Consistency**: Distributed databases may lead to eventual consistency issues.
- **Data Duplication**: Same data might exist in multiple forms across databases.

---

### **When to Use Polyglot Persistence?**

- Large-scale distributed systems.
- Applications with diverse data storage needs.
- Systems that require high performance for specific operations (search, analytics, etc.).
- Domains that handle structured and unstructured data together.

---

**Example**:  
In an **e-commerce system**, the catalog service might use **MongoDB** for product descriptions, while the payment service uses **PostgreSQL** for secure, transactional data. This separation ensures that the strengths of each database are fully utilized.

-- Backend for Frontend Pattern:

**Backend for Frontend (BFF)** is a design pattern in microservices architecture that involves creating dedicated backend services tailored specifically for the needs of individual frontends (web, mobile, IoT, etc.). Instead of having a single general-purpose backend that serves all frontend clients, each frontend has its own backend that provides optimized data and orchestrates calls to other microservices.

---

### **Why Use BFF?**

1. **Frontend-Specific Needs** – Different frontends (mobile, web, or third-party apps) often have unique requirements for data and interaction patterns. A BFF tailors backend responses to fit the exact needs of each frontend.
2. **Reduced Complexity** – BFF simplifies the frontend by handling orchestration, aggregation, and transformations at the backend layer.
3. **Optimized Performance** – Mobile apps might need fewer, compressed responses, while web apps may need more detailed data. The BFF can filter and aggregate data based on the frontend type.
4. **Independent Evolution** – Frontend and backend teams can evolve independently without affecting one another directly.

---

### **How BFF Works**

- **Frontend Sends Requests to BFF**: Each frontend (e.g., a mobile app) communicates with its corresponding BFF.
- **BFF Orchestrates Calls**: The BFF fetches data from multiple microservices, aggregates the results, and formats the response to match frontend expectations.
- **Tailored Response**: The BFF returns the response, often optimized for performance, reducing the need for heavy processing on the frontend.

---

### **Example**

Consider an **e-commerce** platform with the following frontends:

- **Mobile App**
- **Web App**
- **Admin Dashboard**

Each of these frontends may have different UI/UX and data needs:

- **Mobile BFF**: Returns compressed product listings with minimal details to save bandwidth.
- **Web BFF**: Provides full product listings with rich metadata and filtering options.
- **Admin BFF**: Fetches additional admin-specific data like sales reports and analytics.

The BFF handles these requests by querying different services (product, user, order services), consolidating the data, and returning the appropriate response.

---

### **Benefits of BFF**

- **Decoupling** – Frontends are decoupled from microservices, reducing direct dependencies.
- **Customization** – Each frontend receives data tailored to its needs.
- **Scalability** – BFFs can scale independently based on frontend demand.
- **Faster Development** – Teams can develop frontend features without waiting for general backend updates.

---

### **Challenges of BFF**

- **Code Duplication** – Multiple BFFs can lead to redundant logic.
- **Maintenance Overhead** – More services to manage and deploy.
- **Inconsistency** – Different BFFs might return slightly different data for the same entities.

---

### **When to Use BFF?**

- Applications with multiple frontends (web, mobile, etc.).
- Frontends with significantly different user experiences and data needs.
- Large-scale applications where performance and optimization are critical.
- Teams following **micro-frontend** approaches.

---

**Real-World Example**:  
**Netflix** uses the BFF pattern extensively. Their mobile app BFF focuses on low-bandwidth, lightweight responses, while the web app BFF handles richer data and more detailed content delivery.

An **API Gateway** plays a crucial role in the **Backend for Frontend (BFF)** pattern by acting as the entry point for all client requests, managing routing, security, and load balancing. However, in the BFF architecture, the **API Gateway and the BFF serve distinct but complementary purposes**.

---

### **Role of API Gateway in BFF**

1. **Routing Requests to the Right BFF**

- The API Gateway handles incoming requests from different frontend clients (web, mobile, admin) and directs them to the appropriate BFF.
- Example:
    - Requests from the mobile app → **Mobile BFF**
    - Requests from the web app → **Web BFF**

2. **Security and Authentication**

- The gateway performs **authentication and authorization** before passing requests to BFFs.
- Common techniques include:
    - **OAuth 2.0**
    - **JWT (JSON Web Tokens)**
    - **API Keys**

3. **Rate Limiting and Throttling**

- Protects backend services by enforcing **rate limits** and throttling requests. This prevents abuse and ensures fair usage across different frontend clients.

4. **Caching and Compression**

- The gateway can cache common requests, reducing the load on BFFs.
- It can also **compress responses** to improve performance, especially for mobile clients.

5. **Logging and Monitoring**

- Provides centralized **logging, tracing, and analytics** for all requests, giving insights into how frontend clients interact with BFFs.

6. **Load Balancing**

- Distributes incoming traffic evenly across multiple instances of a BFF, ensuring high availability and scalability.

---

### **How BFF and API Gateway Work Together**

- The **API Gateway** sits at the front, handling global concerns (security, traffic control).
- The **BFF** focuses on **frontend-specific logic** – orchestrating microservices, aggregating data, and formatting responses tailored to the frontend.
- **API Gateway → BFF → Microservices**

---

### **Example**

Imagine a ride-sharing app:

- **API Gateway** routes requests to the **Mobile BFF** for passengers or the **Driver BFF** for drivers.
- The **Mobile BFF** fetches ride data, while the **Driver BFF** retrieves driver earnings and ride requests.
- Each BFF then queries microservices like **User Service**, **Ride Service**, and **Notification Service**.

---

### **Why Not Use Only an API Gateway?**

- An API Gateway alone is **too generic** to handle the diverse, frontend-specific needs that BFFs address.
- BFFs allow tailored orchestration and **frontend-optimized responses** that an API Gateway cannot easily manage without becoming overloaded with complex business logic.

---

### **Key Differences**

|**API Gateway**|**BFF (Backend for Frontend)**|
|---|---|
|Manages cross-cutting concerns globally|Manages client-specific logic|
|Routes to services or BFFs|Orchestrates calls to microservices|
|Focuses on security, rate limiting|Focuses on aggregating and transforming data|
|Generic for all clients|Custom-built for each frontend (web, mobile)|

---

### **When to Use API Gateway + BFF**

- When you have **multiple frontends** (web, mobile, admin).
- If frontend clients have **different performance, security, and data needs**.
- For **large-scale, distributed systems** that require client-specific optimizations.

In essence, the **API Gateway is the traffic cop**, and the **BFF is the personal assistant** for each frontend, ensuring every client gets the exact data it needs.

![[BFF.png]]


-- Separation of Concerns (SoC):

**Separation of Concerns (SoC)** is a **design principle** in software engineering that promotes organizing code into distinct sections, each responsible for a specific piece of functionality. This separation makes the system easier to **develop, maintain, and scale** by ensuring that each part focuses on **a single aspect or concern** of the application.

**Examples in Software Architecture:**

1. **MVC (Model-View-Controller)**
    - **Model** – Manages data and business rules.
    - **View** – Handles UI and presentation.
    - **Controller** – Manages input and updates the model/view.
2. **Layered Architecture**
    - **Presentation Layer** – Manages user interactions.
    - **Application Layer** – Coordinates business logic.
    - **Domain Layer** – Encapsulates core business logic.
    - **Infrastructure Layer** – Deals with database and external services.
3. **Microservices**
    - Each microservice handles a **specific domain** (e.g., Payment Service, User Service).


**Common Patterns that Enforce SoC:**

- **Hexagonal Architecture (Ports and Adapters)**
- **Backend for Frontend (BFF)**
- **Event-Driven Architecture**
- **Domain-Driven Design (DDD)**

---

In essence, **Separation of Concerns** is about keeping things **organized, modular, and scalable** – ensuring that the system is **simpler to manage and evolve over time**.

-- Beneficios de las Clean Architecture:

 1. Maintability
 2. Flexibility
 3. Testability


-- Ejemplo de Non Functional Requirements:

![[Non Functional Requirements.png]]

**Scalability:**

▪ Scalability is the number of requests an application can
handle
▪ Measured by the number of requests and it can effectively
support simultaneously.
▪ If no longer handle any more simultaneous requests, it has
reached its scalability limit.
▪ To prevent downtime, and reduce latency, you must
scale
▪ Horizontal scaling and vertical scaling both involve adding
resources to your computing infrastructure
▪ Horizontal scaling by adding more machines
▪ Vertical scaling by adding more power



-- Reservation Strategies in a Booking System:

Referencia: https://www.hellointerview.com/learn/system-design/problem-breakdowns/ticketmaster

**Bad Solution: Pessimistic Locking**
###### Approach

A bad solution many candidates propose for this problem is to use long-running database locks (sometimes referred to as "interactive transactions"). In this method, the database is directly utilized to lock a specific ticket row, ensuring exclusive access to the first user trying to book it. This is typically done using the SELECT FOR UPDATE statement in PostgreSQL, which locks the selected row(s) as part of a database transaction. The lock on the row is maintained until the transaction is either committed or rolled back. During this time, other transactions attempting to select the same row with SELECT FOR UPDATE will be blocked until the lock is released. This ensures that only one user can process the ticket booking at a time.

When it comes to unlocking, there are two cases we need to consider:

1. If the user finalizes the purchase, the transaction is committed, the database lock is released, and the ticket status is set to "Booked".
    
2. If the user takes too long or abandons the purchase, the system has to rely on their subsequent actions or session timeouts to release the lock. This introduces the risk of tickets being locked indefinitely if not appropriately handled.
    

###### Challenges

Why is this a bad idea? Well, database locks are meant to be used for short periods of time (a single, near-instant, transaction). Keeping a transaction open for a long period (like the 5-minute lock duration) is generally not advisable. It can strain database resources and increase the risk of lock contention and deadlocks. Additionally, SQL DBs like PostgreSQL doesn't natively support lock timeouts within transactions. Implementing a timeout would require application-level management and additional complexity. Finally, this approach may not scale well under high load, as prolonged locks can lead to increased wait times for other users and potential performance bottlenecks. Handling edge cases, such as application crashes or network issues, becomes more challenging, as these could leave locks in an uncertain state.

**Good Solution: Status & Expiration Time with Cron**

###### Approach

A better solution is to lock the ticket by adding a status field and expiration time on the ticket table. The ticket can then be in 1 of 3 states: available, reserved, booked. This allows us to track the status of each ticket and automatically release the lock once the expiration time is reached. When a user selects a ticket, the status changes from "available" to "reserved", and the current timestamp is recorded.

Now lets think about how we handle unlocking with this approach:

1. If the user finalizes the purchase, the status changes to "booked", and the lock is released.
    
2. If the user takes too long or abandons the purchase, the status changes back to "available" once the expiration time is reached, and the lock is released. The tricky part here is how we handle the expiration time. We could use a cron job to periodically query for rows with "reserved" status where the time elapsed exceeds the lock duration and then set them back to "available". This is much better, but the lag between the elapsed time and the time the row is changed is not ideal for popular events. Ideally, the lock should be removed almost exactly after expiration.
    

###### Challenges

Whether we use the cron job or on-demand approach, they both have significant drawbacks:

Cron Job Approach:

- Delay in Unlocking: There's an inherent delay between the ticket expiration and the cron job execution, leading to inefficiencies, particularly for high-demand events. Tickets might remain unavailable for purchase even after the expiration time, reducing booking opportunities.
    
- Reliability Issues: If the cron job experiences failures or delays, it can cause significant disruptions in the ticket booking process, leading to customer dissatisfaction and potential revenue loss.
    

**Great Solution: Implicit Status with Status and Expiration Time**

###### Approach

We can do even better than our cron-based solution by recognizing the the status of any given ticket is the combination of two attributes: whether it's available OR whether it's been reserved but the reservation has expired. Rather than using long-running interactive transactions or locks, we can create short transactions to update the fields on the ticket record (e.g. changing "available" to "reserved" and setting expiration to +10 minutes). Inside these transactions we can confirm the ticket is available before reserving it or that the expiration on the previous reservation has passed.

So, in pseudocode, our transaction looks like this:

1. We begin a transaction
    
2. We check to see if the current ticket is either AVAILABLE or (RESERVED but expired)
    
3. We update the ticket to RESERVED with expiration now + 10 minutes.
    
4. We commit the transaction.
    

This guarantees only one user will be able to reserve or book a ticket _and_ that users will be able to claim tickets from expired reservations.

###### Challenges

Our read operations are going to be be slightly slower by needing to filter on two values. We can partly solve this by utilizing materialized views or other features of modern RDBMS's together with a compound index. Our database table is also less legible for other consumers of the data, since some reservations are actually expired. We can solve that problem by utilizing a cron or periodic sweep job like above, with the very important difference that our system behavior will not be effected if that sweep is delayed.

**Great Solution: Distributed Lock with TTL**

###### Approach

Another great solution is to implement a [distributed lock](https://www.hellointerview.com/learn/system-design/in-a-hurry/key-technologies#distributed-lock) with a TTL (Time To Live) using a distributed system like [Redis](https://www.hellointerview.com/learn/system-design/deep-dives/redis). Redis is an in-memory data store that supports distributed locks and is well-suited for high-concurrency environments. It offers high availability and can be used to implement a distributed lock mechanism for the ticket booking process. Here is how it would work:

1. When a user selects a ticket, acquire a lock in Redis using a unique identifier (e.g., ticket ID) with a predefined TTL (Time To Live). This TTL acts as an automatic expiration time for the lock.
    
2. If the user completes the purchase, the ticket's status in the database is updated to "Booked", and the lock in Redis is manually released by the application after the TTL.
    
3. If the TTL expires (indicating the user did not complete the purchase in time), Redis automatically releases the lock. This ensures that the ticket becomes available for booking by other users without any additional intervention.
    

Now our Ticket table only has two states: available and booked. Locking of reserved tickets is handled entirely by Redis. The key-value pair in Redis is the ticket ID and the value is the user ID. This way we can ensure that when a user confirms the booking, they are the user who reserved the ticket.

###### Challenges

The main downside comes with handling failures. If our lock goes down for any reason, then we have a period of time where user experience is degraded. Note that we will still never have a "double booking" since our database will use OCC or any other concurrency control to ensure this. The downside is just that users can get an error after filling out their payment details if someone beats them to it. This sucks, but I would argue that it is a better outcome than having all tickets appear unavailable (as would be the case if the cron job in our previous solution failed).


-- **When to use GraphQL over Rest API**

Using **GraphQL** over **REST API** depends on your application's requirements and the challenges you face. Here's a breakdown of when to use GraphQL and how it compares to REST APIs:

---

### **When to Use GraphQL**

1. **Flexible Data Fetching Needs**
    
    - **Problem with REST:** REST APIs often return fixed data structures, which may contain more data than needed or miss specific fields, requiring additional API calls.
    - **GraphQL Advantage:** Clients can request exactly the data they need, reducing over-fetching and under-fetching. We use GraphQL APIs when structured flexible data in microservices is needed
    
    **Use Case:**
    
    - A mobile app wants a lightweight response with only the fields it needs, while a desktop app needs detailed information from the same endpoint.

---

2. **Complex Relationships Between Resources**
    
    - **Problem with REST:** Fetching related resources often requires multiple endpoints (e.g., `/users`, `/users/{id}/posts`).
    - **GraphQL Advantage:** GraphQL allows nested queries, enabling clients to retrieve all related data in a single request.
    
    **Use Case:**
    
    - A banking dashboard displays a user's account, transaction history, and loan details in one view. With GraphQL, the client can query all this data in a single request.

---

3. **Rapid Iteration and Evolving Requirements**
    
    - **Problem with REST:** Adding or modifying fields in REST APIs may require versioning, creating new endpoints, or breaking backward compatibility.
    - **GraphQL Advantage:** GraphQL APIs are schema-driven, allowing easy addition of fields without affecting existing queries.
    
    **Use Case:**
    
    - A fintech startup frequently updates its app and needs to iterate quickly without worrying about breaking API consumers.

---

4. **Multiple Client Types (Web, Mobile, IoT)**
    
    - **Problem with REST:** Different clients may require different data formats and structures, leading to either multiple endpoints or inefficiency.
    - **GraphQL Advantage:** Clients can define their own queries and get data tailored to their needs.
    
    **Use Case:**
    
    - A loan system has a web portal and a mobile app. The web portal retrieves detailed loan data, while the mobile app fetches a summary.

---

5. **Reducing API Call Latency**
    
    - **Problem with REST:** Aggregating data from multiple endpoints increases the number of API calls and latency.
    - **GraphQL Advantage:** GraphQL allows querying multiple resources in one request, reducing the round trips.
    
    **Use Case:**
    
    - A financial app retrieves customer details, their accounts, and transaction history. GraphQL fetches all this in one request instead of hitting three endpoints.

---

6. **Real-Time Data Needs**
    
    - **Problem with REST:** REST doesn't natively support real-time communication; polling is inefficient.
    - **GraphQL Advantage:** GraphQL supports **subscriptions** for real-time updates over WebSockets.
    
    **Use Case:**
    
    - A stock trading app needs real-time updates on stock prices or trade statuses.

---

7. **Client-Driven Development**
    
    - **Problem with REST:** API teams must anticipate the needs of clients or risk building endpoints that don't fully meet client requirements.
    - **GraphQL Advantage:** GraphQL puts more control in the hands of the client, allowing them to query exactly what they need.
    
    **Use Case:**
    
    - A banking system's API serves both internal systems and external partners, each with unique data requirements.

---

### **When REST May Be Better**

1. **Simple and Static APIs**
    
    - REST is easier to implement and sufficient for simple CRUD operations or APIs with limited flexibility requirements.
2. **Caching**
    
    - REST relies on HTTP caching mechanisms (e.g., `ETag`, `Cache-Control`) for performance, which are straightforward and well-supported. GraphQL caching can be more complex.
3. **Low Resource Consumption**
    
    - REST APIs often consume fewer server resources than GraphQL because GraphQL's dynamic queries may require more server-side processing.
4. **Security and Complexity**
    
    - GraphQL requires careful attention to query complexity and security to prevent abuse, such as over-fetching or deeply nested queries. REST's fixed endpoints are easier to secure.

---

### **Summary Table: GraphQL vs. REST**

|**Feature**|**GraphQL**|**REST**|
|---|---|---|
|**Data Fetching**|Client-defined queries|Fixed endpoints and responses|
|**Under-/Over-fetching**|Avoided|Common|
|**Performance**|Reduced round trips, but higher server load|Simple, efficient per call|
|**Real-Time Support**|Supported (via Subscriptions)|Requires workarounds (e.g., polling, WebSockets)|
|**Schema Evolution**|Non-breaking schema updates|May require versioning|
|**Caching**|Complex|Simple (HTTP caching)|
|**Ease of Implementation**|Requires more effort initially|Straightforward|

-- **N + 1 Problem:**

The **N+1 problem** is a common issue in data fetching, particularly in systems like **GraphQL** and **Object-Relational Mapping (ORM)** frameworks (e.g., Hibernate or Sequelize). It occurs when a system executes one query to fetch a list of items (**N items**) and then executes an additional query for each item in the list, leading to **N+1 database queries**.


-- Kafka

### **Apache Kafka: Main Components & Concepts**

Kafka is a **distributed event streaming platform** used for building **real-time data pipelines** and **event-driven applications**. It’s highly scalable, fault-tolerant, and designed for **high-throughput messaging**.

![[kafka_architecture_1.png]]

---

## **🔹 Main Components of Kafka**

### **1️⃣ Producer**

- **Who?** Applications that send data to Kafka.
- **What?** Produces (writes) messages to **topics**.
- **How?** Uses **round-robin** or **key-based partitioning**.
- **Example:** A banking system sends "new transaction" events.

### **2️⃣ Topic**

- **What?** A **logical category** where messages are stored (like a table in a DB).
- **How?** Topics are divided into **partitions** for scalability.
- **Example:**
    - `transactions`
    - `user-signups`
    - `order-events`

### **3️⃣ Partitions**

- **What?** A **topic** is split into **multiple partitions** to allow **parallel processing**.
- **How?** Each partition has an **ordered sequence of messages**.
- **Why?** Enables **horizontal scaling** across multiple brokers.
- **Example:**
    - `transactions` topic → 3 partitions (`P0, P1, P2`)
    - Producer sends messages, Kafka assigns them to partitions.

### **4️⃣ Broker**

- **What?** A Kafka **server** that stores **partitions** of topics.
- **How?** Multiple brokers form a **Kafka cluster**.
- **Why?** Distributes load and ensures **fault tolerance**.
- **Example:**
    - `Broker 1` → Holds `P0`
    - `Broker 2` → Holds `P1`
    - `Broker 3` → Holds `P2`

### **5️⃣ Consumer**

- **Who?** Applications that read data from Kafka.
- **What?** Subscribes to **topics** and consumes messages.
- **How?** Uses **consumer groups** to **balance load**.

### **6️⃣ Consumer Group**

- **What?** A set of consumers that work together to consume a topic.
- **How?** Each partition is assigned to only one consumer within the group.
- **Why?** Enables **parallel processing** and **fault tolerance**.
- **Example:**
    - `Consumer 1` reads `P0`
    - `Consumer 2` reads `P1`
    - `Consumer 3` reads `P2`

### **7️⃣ Zookeeper**

- **What?** A **coordination service** for Kafka.
- **How?** Manages **leader election**, **metadata**, and **broker health**.
- **Why?** Helps **maintain Kafka cluster stability**.

Is used for managing and coordinating Kafka broker. The zookeeper manages and maintains the brokers in the cluster. Finds which brokers have been crashed or which broker
recently added to the cluster and manage their lifecycle.

### **Streams API** 

Useful for transforming data from one topic to another. Allows applications to act as a stream processor. Transforming the input streams to output streams.

### **Connectors API** 

Provide to implement connectors that pulling data from external systems into Kafka. Use stream data between Kafka and other external systems. Collect metrics from servers into
Kafka topics.

---

## **🔹 Key Kafka Concepts**

### **1️⃣ Message**

- A single **unit of data** sent to Kafka (e.g., JSON, XML, Avro, etc.).
- **Consists of:**
    - `Key`: Determines partitioning
    - `Value`: The actual data
    - `Timestamp`: When the event was produced

### **2️⃣ Offset**

- **What?** A unique ID for each message **within a partition**.
- **How?** Consumers track offsets to **avoid duplicate processing**.
- **Example:**
    
```
P0 Leader → Broker 1
P0 Follower → Broker 2, Broker 3
```

### **5️⃣ Log Compaction**

- **What?** Keeps only **the latest value** for a given key.
- **Why?** Useful for **updating stateful data**.

---

## **🔹 Kafka Message Flow (End-to-End)**

1️⃣ **Producer** sends a message → `transactions` topic.  
2️⃣ Kafka **writes the message** to **a partition** (e.g., `P0`).  
3️⃣ Message is **stored** and assigned an **offset**.  
4️⃣ Kafka **replicates** data across multiple brokers.  
5️⃣ **Consumers** pull messages based on their **offset**.  
6️⃣ **Consumer groups** distribute workload **in parallel**.  
7️⃣ Messages **expire** based on **retention policy**.

---

## **🔹 Summary**

|**Component**|**Role**|
|---|---|
|**Producer**|Sends data to Kafka|
|**Topic**|Logical category for messages|
|**Partition**|Divides topic for scalability|
|**Broker**|Kafka server storing partitions|
|**Consumer**|Reads data from Kafka|
|**Consumer Group**|Balances message consumption|
|**Offset**|Unique ID per message in a partition|
|**Zookeeper**|Manages Kafka cluster state|
|**Replication**|Ensures fault tolerance|

---

🚀 **Kafka is powerful for real-time event streaming, microservices, and big data processing!**

# 🐰 **RabbitMQ – Message Broker Explained**

![[rabbit_mq_architecture.png]]

RabbitMQ is an open-source **message broker** that enables reliable, asynchronous communication between distributed applications. It follows the **AMQP (Advanced Message Queuing Protocol)** and efficiently handles messaging in **microservices, event-driven architectures, and background job processing.**

▪ The producer never sends any messages directly to a queue. Instead, the producer can only send messages to an exchange.
▪ Exchange has 2 sides: it receives messages from producers, it pushes them to queues.
▪ Exchanges control the routing of messages to queues according to exchange types.
▪ RabbitMQ uses a push model.
▪ Push-based queues can overwhelm consumers if messages arrive faster than the consumers can process them.
▪ Each consumer can configure a prefetch limit.
▪ Push model is to distribute messages individually and quickly, and ensure that work is concurrent way.
▪ Messages are processed in the same order how they
arrived in the queue.

---

## **🔹 Main Components**

### 1️⃣ **Producer**

➡️ An application that **sends messages** to RabbitMQ.

### 2️⃣ **Exchange**

🔄 Routes incoming messages from producers **to one or multiple queues** based on defined rules.  
🔹 Types of exchanges:

- **Direct** – Routes messages to queues **with an exact routing key match.**
- **Fanout** – Broadcasts messages **to all bound queues.**
- **Topic** – Routes messages based on **pattern matching in routing keys.**
- **Headers** – Routes messages based on **header attributes.**

### 3️⃣ **Queue**

📦 Stores messages **until a consumer processes them.**

### 4️⃣ **Binding**

🔗 Defines the **relationship between an exchange and a queue.**

### 5️⃣ **Consumer**

🛠️ An application that **retrieves and processes messages** from a queue.

### 6️⃣ **Connection & Channel**

📡 A **connection** is a TCP link between the application and RabbitMQ, while a **channel** is a virtual stream inside the connection for sending/receiving messages.

---

## **🔹 Key Concepts**

### ✅ **Message Acknowledgment**

📨 Consumers acknowledge messages **only after successful processing.** If a consumer crashes before acknowledging, RabbitMQ will **requeue the message.**

### 🔄 **Durability**

🛡️ **Queues and messages can be persistent** (saved to disk) to **survive broker restarts.**

### 🛑 **Dead Letter Exchange (DLX)**

❌ Messages that **fail processing multiple times** can be sent to a **DLX for analysis or retries.**

### 🔧 **Prefetch Count**

⚖️ Prevents overloading a single consumer **by limiting how many unacknowledged messages it receives at once.**

---

## **🔹 Use Cases**

🚀 **Microservices Communication** – Enables **asynchronous communication** between microservices.

📥 **Task Queues** – Distributes tasks **to worker services, ensuring load balancing.**

📢 **Event-Driven Architecture** – Publishes and consumes **events between different services.**

📡 **IoT & Real-Time Data Processing** – Handles **high-throughput message streams.**

📊 **Logging & Monitoring** – Collects logs/events for **centralized analysis.**

---

## **🔹 Advantages**

✔️ **Reliability** – Ensures messages **aren’t lost** with acknowledgments and persistence.

✔️ **Scalability** – Can be **clustered or load-balanced** to handle high loads.

✔️ **Flexibility** – Supports **multiple messaging patterns** (Pub/Sub, Work Queues, etc.).

✔️ **Multi-Protocol Support** – Works with **AMQP, STOMP, MQTT, WebSockets.**

✔️ **Message Routing** – Advanced **routing capabilities** with different exchange types.

---

## **🔹 Challenges**

⚠️ **Complex Configuration** – Needs **proper setup and fine-tuning.**

⚠️ **Resource Intensive** – Large queues can **consume a lot of memory.**

⚠️ **Single Point of Failure** – If not **deployed in a cluster**, a broker crash **can disrupt message processing.**

---

## **🔹 End-to-End Example: Task Queue (Image Processing)**

### **📌 Scenario:**

A user uploads an image, and RabbitMQ queues it for background processing.

### **📜 Steps:**

1️⃣ **User uploads an image** on the website.  
2️⃣ **Producer sends a message** with image details to RabbitMQ.  
3️⃣ **Exchange routes the message** to the appropriate **queue**.  
4️⃣ **Consumer (worker) retrieves the message** and processes the image (resizing, compression, etc.).  
5️⃣ **Consumer acknowledges** message processing.  
6️⃣ **Processed image is stored** and ready for user download.

### **💡 Benefits:**

✅ Offloads heavy processing from the main application.  
✅ Allows **multiple workers** to process images in parallel.  
✅ Ensures **fault tolerance** if a worker crashes.

---

## **🔹 Conclusion**

RabbitMQ is a **powerful, reliable, and scalable** message broker that simplifies **asynchronous communication** and ensures **fault-tolerant distributed processing.** 🚀


### **📌 Event Sourcing**

Event Sourcing is a **data management pattern** where changes to the system state are stored as a sequence of immutable events instead of just the current state. Instead of updating a database with the latest state, **we append new events** that describe what happened. Event Sourcing make our system more **auditability**.

Solve the problem of how the system reconstructs its state. Traditional databases store only the **current state** of an entity.

- If you look at an `orders` table, you **only see the latest status** of each order (e.g., `status = SHIPPED`).
- **But what if you need to know how the order reached that status?**
    - When was it created?
    - Was it modified or canceled before shipping?
    - Who changed it?

❌ **Traditional CRUD models lose historical context.**

✅ **Event Sourcing solves this by storing a complete history of events.**

📌 **Use Cases**

✅ **Financial Transactions** – Ensures an **audit trail** of every action (e.g., banks, ledgers).  
✅ **E-commerce Orders** – Tracks order history, payments, and status changes.  
✅ **Microservices Communication** – Events **decouple services**, making systems more **scalable**.  
✅ **User Activity Tracking** – Logs **every action** for **analytics and debugging**.  
✅ **State Recovery & Debugging** – System can **rebuild state** from historical events.

 **🚀 Advantages**

✔ **Full Audit Trail** – Every change is logged, enabling **auditability & debugging**.  
✔ **Event Replay** – System state can be **rebuilt** from stored events.  
✔ **Decoupled Systems** – Microservices **communicate asynchronously** via events.  
✔ **Performance Optimization** – **Read models** can be optimized for querying.  
✔ **Time Travel** – You can analyze system state **at any past point in time**.

⚠️ **Challenges**

 **Data Growth** – The event store **keeps growing**; **compaction or archiving** may be needed.  
 **Event Versioning** – Changes in event structure **require schema evolution strategies**.  
 **Complexity** – More moving parts than traditional CRUD-based systems.  
 **Read Model Synchronization** – Queries might **lag behind writes** (eventual consistency).

### **🔹 What Problem Does Event Sourcing Solve?**

 **💾 1. Full History & Auditability**

Instead of just storing the latest state, **every change is recorded as an immutable event**.

- You don’t just see "Order is SHIPPED" ✅
- You see the full sequence:  
    1️⃣ `OrderCreatedEvent(orderId=123, amount=50.00)`  
    2️⃣ `OrderUpdatedEvent(orderId=123, newAmount=55.00)`  
    3️⃣ `OrderShippedEvent(orderId=123, trackingNumber="XYZ")`

 **🔄 2. Rebuilding State from Events**

If the system crashes or we need to **restore an entity**, we can replay all events **to reconstruct the latest state**.

- Instead of saving `"status = SHIPPED"`, we **replay all order events** to restore the exact order history.
- This is useful for **distributed systems** where different services need to process events at different times.

 **🚀 3. Scalability & Asynchronous Processing**

Since all changes are stored as events, other microservices can **react to them asynchronously**.

- Example:
    - **Order Service** creates an order.
    - **Inventory Service** listens to `OrderCreatedEvent` and reserves stock.
    - **Payment Service** listens to `OrderCreatedEvent` and charges the customer.

Instead of calling these services synchronously (tight coupling), we **emit events** and let them react independently.

**🔹 When Should You Use Event Sourcing?**

✅ **Use Event Sourcing If:**  
✔ You need to **track all changes over time** (history, audit logs).  
✔ You need **asynchronous event-driven microservices**.  
✔ You want **to replay events** and rebuild state if needed.  
✔ You want **event versioning** and rollback capabilities.

❌ **Do Not Use Event Sourcing If:**  
❌ Your system only needs the **current state** and doesn't care about history.  
❌ You don’t need **event replay or auditing**.  
❌ Your system is small and **CRUD-based**.

**📌 Example: Event Sourcing in Java (Order System)**

Instead of a traditional **"orders" table**, we store events in an **Event Store** (e.g., PostgreSQL, EventStoreDB, etc).

**📝 Step 1: Define the Events**

```
// Base class for all events
public interface OrderEvent {
    UUID getOrderId();
}

// Event when an order is created
public class OrderCreatedEvent implements OrderEvent {
    private final UUID orderId;
    private final BigDecimal amount;
    
    public OrderCreatedEvent(UUID orderId, BigDecimal amount) {
        this.orderId = orderId;
        this.amount = amount;
    }
    
    public UUID getOrderId() { return orderId; }
    public BigDecimal getAmount() { return amount; }
}

// Event when an order is shipped
public class OrderShippedEvent implements OrderEvent {
    private final UUID orderId;
    private final String trackingNumber;
    
    public OrderShippedEvent(UUID orderId, String trackingNumber) {
        this.orderId = orderId;
        this.trackingNumber = trackingNumber;
    }
    
    public UUID getOrderId() { return orderId; }
    public String getTrackingNumber() { return trackingNumber; }
}
```

**📝 Step 2: Store Events Instead of State**

```
@Service
public class EventStore {
    private final List<OrderEvent> events = new ArrayList<>();

    public void saveEvent(OrderEvent event) {
        events.add(event);
        System.out.println("Event stored: " + event);
    }

    public List<OrderEvent> getEvents(UUID orderId) {
        return events.stream()
                     .filter(e -> e.getOrderId().equals(orderId))
                     .collect(Collectors.toList());
    }
}
```

**📝 Step 3: Rebuild Order from Events**

Instead of loading an order from a database, we **reconstruct its state from events**.

```
public class Order {
    private UUID orderId;
    private BigDecimal amount;
    private String trackingNumber;

    public static Order rebuildFromEvents(List<OrderEvent> events) {
        Order order = new Order();
        for (OrderEvent event : events) {
            if (event instanceof OrderCreatedEvent created) {
                order.orderId = created.getOrderId();
                order.amount = created.getAmount();
            } else if (event instanceof OrderShippedEvent shipped) {
                order.trackingNumber = shipped.getTrackingNumber();
            }
        }
        return order;
    }
}
```

**📝 Step 4: Usage Example**

```
EventStore eventStore = new EventStore();

// 1️⃣ Store events
UUID orderId = UUID.randomUUID();
eventStore.saveEvent(new OrderCreatedEvent(orderId, new BigDecimal("100.00")));
eventStore.saveEvent(new OrderShippedEvent(orderId, "TRACK123"));

// 2️⃣ Rebuild order from events
List<OrderEvent> orderEvents = eventStore.getEvents(orderId);
Order order = Order.rebuildFromEvents(orderEvents);

System.out.println("Rebuilt Order: " + order);
```

**📌 Event Sourcing Table Schema (Relational Database)**

In a **PostgreSQL or MySQL** database, the **event store table** might look like this:

```
CREATE TABLE event_store (
    id BIGSERIAL PRIMARY KEY,            -- Unique event ID (auto-increment)
    aggregate_id UUID NOT NULL,          -- The entity (aggregate) the event belongs to
    aggregate_type VARCHAR(255) NOT NULL,-- Type of aggregate (e.g., "Order", "User")
    event_type VARCHAR(255) NOT NULL,    -- Type of event (e.g., "OrderCreated", "OrderShipped")
    event_data JSONB NOT NULL,           -- Event payload (stored as JSON)
    metadata JSONB NULL,                 -- Metadata (e.g., correlation ID, user info)
    created_at TIMESTAMP DEFAULT NOW()   -- Timestamp of the event
);
```

**📌 Example of Stored Events**

After inserting events, querying the table might return:

|id|aggregate_id|aggregate_type|event_type|event_data|metadata|created_at|
|---|---|---|---|---|---|---|
|1|`550e8400-e29b-41d4-a716-446655440000`|Order|`OrderCreated`|`{"orderId": "550e...", "amount": 100.0}`|`{"userId": "123", "correlationId": "xyz"}`|`2025-02-07 10:00:00`|
|2|`550e8400-e29b-41d4-a716-446655440000`|Order|`OrderPaid`|`{"orderId": "550e...", "paymentId": "pay_987"}`|`{"userId": "123"}`|`2025-02-07 10:01:00`|
|3|`550e8400-e29b-41d4-a716-446655440000`|Order|`OrderShipped`|`{"orderId": "550e...", "trackingNumber": "TRACK_123"}`|`{"userId": "123"}`|`2025-02-07 10:05:00`|


**📌 Query to Rebuild an Aggregate**

To reconstruct the **current state of an order**, we **replay events** by querying all events related to the order:

```
SELECT * FROM event_store 
WHERE aggregate_id = '550e8400-e29b-41d4-a716-446655440000' 
ORDER BY created_at ASC;
```

### 📌 Outbox Pattern

The **Outbox Pattern** is a design pattern used in distributed systems to ensure reliable message delivery and consistency between services. It is particularly useful in scenarios where you need to guarantee that a message is sent after a database transaction is committed, avoiding issues like lost messages or inconsistent states for network fails. during message publishing.

## **🛠️ Main Components**

1️⃣ **Primary Database (DB)** – Stores application data (e.g., orders, users).  
2️⃣ **Outbox Table** – A separate table in the database that temporarily stores events/messages.  
3️⃣ **Transactional Write** – Inserts **both** business data and an **event record** in the same transaction.  
4️⃣ **Message Relay (Poller)** – A background job or service that reads events from the outbox table and publishes them to a message broker (Kafka, RabbitMQ, etc.).  
5️⃣ **Event Queue / Message Broker** – Ensures event propagation to consumers.

## **📌 Key Concepts**

### **✔️ Transactional Integrity**

- Uses **Atomic Database Transactions** to **persist business data + event** together.
- Ensures **no event is lost**, even if the system crashes before sending it to the message broker.

### **✔️ Asynchronous Event Processing**

- The application writes data **first** (synchronously) to the database.
- Events are processed **later** (asynchronously) by a separate worker.

### **✔️ Polling vs Change Data Capture (CDC)**

- **Polling**: A scheduled job fetches outbox events and sends them to the broker.
- **CDC (Change Data Capture)**: Tools like **Debezium** listen for database changes and automatically publish events.

## **📌 Use Cases**

✅ **Microservices Communication** – Ensures reliable **event-driven** communication.  
✅ **Guaranteed Message Delivery** – Prevents message loss due to system crashes.  
✅ **Consistency Between DB and Events** – Ensures data in the database and event messages stay in sync.  
✅ **Event Sourcing** – Supports an append-only log of state changes.

## **📈 Advantages**

✔️ **Ensures Atomicity** – Prevents message loss due to network or broker failures.  
✔️ **Decouples Services** – Microservices don’t directly depend on message brokers.  
✔️ **Scalable & Fault-Tolerant** – Works well in high-throughput systems.  
✔️ **Supports Multiple Event Consumers** – Events can be processed by multiple subscribers.

## **⚠️ Challenges**

⚠️ **Requires Additional Infrastructure** – Needs a poller/CDC system.  
⚠️ **Event Duplication Handling** – If a message is published twice, consumers must handle **idempotency**.  
⚠️ **Latency of Event Propagation** – Polling introduces a small delay before events are published.

## **🚀 End-to-End Example (Java + PostgreSQL + Kafka)**

**1️⃣ Database Schema for Orders & Outbox Table**

```
CREATE TABLE orders (
    id UUID PRIMARY KEY,
    customer_name VARCHAR(255),
    status VARCHAR(50)
);

CREATE TABLE outbox_events (
    id SERIAL PRIMARY KEY,
    aggregate_id UUID NOT NULL,       -- ID of the entity (e.g., Order ID)
    event_type VARCHAR(255) NOT NULL, -- Event type (e.g., "OrderCreated")
    event_data JSONB NOT NULL,        -- Event payload
    created_at TIMESTAMP DEFAULT NOW(),
    processed BOOLEAN DEFAULT FALSE   -- Flag to track if event is sent
);
```

| id  | aggregate_id                         | event_type       | event_data                                                                                            | created_at          | processed |
| --- | ------------------------------------ | ---------------- | ----------------------------------------------------------------------------------------------------- | ------------------- | --------- |
| 1   | 550e8400-e29b-41d4-a716-446655440000 | OrderCreated     | {"orderId": "550e8400-e29b-41d4-a716-446655440000", "customer": "Alice", "status": "PENDING"}         | 2025-02-07 12:00:00 | FALSE     |
| 2   | d1234567-89ab-4cde-f012-3456789abcde | OrderShipped     | {"orderId": "d1234567-89ab-4cde-f012-3456789abcde", "trackingNumber": "ABC123", "carrier": "FedEx"}   | 2025-02-07 12:02:00 | FALSE     |
| 3   | 98a7b6c5-d4e3-21f0-9abc-123456789def | PaymentProcessed | {"orderId": "98a7b6c5-d4e3-21f0-9abc-123456789def", "paymentMethod": "Credit Card", "amount": 100.00} | 2025-02-07 12:05:00 | TRUE      |
| 4   | 6f5e4d3c-2b1a-09fe-dcba-987654321000 | OrderCancelled   | {"orderId": "6f5e4d3c-2b1a-09fe-dcba-987654321000", "reason": "Customer Request"}                     | 2025-02-07 12:10:00 | FALSE     |

2️⃣ Java Code to Insert Data & Outbox Event Transactionally

```
@Service
public class OrderService {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Transactional
    public void createOrder(UUID orderId, String customerName) {
        // Insert Order into Primary Table
        String insertOrderSQL = "INSERT INTO orders (id, customer_name, status) VALUES (?, ?, ?)";
        jdbcTemplate.update(insertOrderSQL, orderId, customerName, "PENDING");

        // Insert Event into Outbox Table
        String insertEventSQL = "INSERT INTO outbox_events (aggregate_id, event_type, event_data, processed) VALUES (?, ?, ?, ?)";
        String eventData = "{\"orderId\": \"" + orderId + "\", \"status\": \"PENDING\"}";
        jdbcTemplate.update(insertEventSQL, orderId, "OrderCreated", eventData, false);
    }
}
```

3️⃣ Poller Job to Read Outbox & Send to Kafka

```
@Component
public class OutboxEventProcessor {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private KafkaTemplate<String, String> kafkaTemplate;

    @Scheduled(fixedRate = 5000) // Run every 5 seconds
    public void processOutboxEvents() {
        String fetchEventsSQL = "SELECT id, aggregate_id, event_type, event_data FROM outbox_events WHERE processed = FALSE";
        List<Map<String, Object>> events = jdbcTemplate.queryForList(fetchEventsSQL);

        for (Map<String, Object> event : events) {
            String topic = "orders"; // Kafka Topic
            String message = event.get("event_data").toString();

            // Send Event to Kafka
            kafkaTemplate.send(topic, message);

            // Mark Event as Processed
            String updateSQL = "UPDATE outbox_events SET processed = TRUE WHERE id = ?";
            jdbcTemplate.update(updateSQL, event.get("id"));
        }
    }
}
```

