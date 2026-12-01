

-- Explicación de como interviene el Modelo OSI usando como ejemplo un request de tipo POST que envía un JSON:

**Modelo OSI (Sender):**

En el Sender nos movemos de la capa 7 hacía la 1
![[capas_modelo_osi_sender.png]]

**Capa 7 (Application)**: Es donde nuestra aplicación javascript, python , java o la que sea, mediante una librería como Axios, Fetch realiza una petición POST o GET, mediante un protocolo de comunicación, ya sea  HTTP/HTTPS/FTP/gRPC a un servidor. En esta petición por lo general tu mandas información, por ejemplo un json. La capa 7  está relacionado inclusive en cierto modo con el lenguale de programación que estemos usando

**Capa 6 (Presentación):** En la capa de presentación se serializa (se convierte de json a bytes) o deserializa (se convierte de bytes a objeto json) el json en depencia si va (sender) o viene (reciver). Porque se hace esta serialización o descerialización ?. Porque el objeto json como tal, sólo tiene sentido en el lenguaje de programación que estemos usando en la capa 7

**Capa 5 (Session):** Es la responsable de establecer una conexión TCP o TLS entre el cliente y el servidor

**Capa 4 (Transport):** En la capa de transporte es donde hablamos de los protocolos UDP,TCP o QUICK más recientemente, todos los protocolos  de comunicación de la capa 7 al final están implementados sobre algunos de estos protocolos de la capa 4. Adicional a esto, a este nivel ya hablamos de Segments si usamos TCP o Datagrams si empleamos UDP. Es en esta capa donde por primera vez intervienen y se añade el puerto, es esta capa la que entiende acerca de los puertos.

La capa 5 se apoya en la capa 4 y le indica que mande un SYN request digamos al puerto 443 para establecer una conexión

**Capa 3 (Network):** Ahora bien, si en la capa 4 es quien maneja el tema de los puertos, es en la capa 3 donde se añade la dirección IP de destino, aquí ya no hablamos de Segements o Datagrams, aquí estos últimos son convertidos a  IP packets.(

**Capa 2 (Data Link):** Los paquetes son convertidos a frames y se añade la MAC addresses del origen y la del destino

**Capa 1 (Physical):** Los frames se convierten en bits y a su vez estos bits son convertidos señales de radio (usamos WIFI), electricidad (ethernet), luz (fibra óptica)


**Modelo OSI (Receiver):**

En el Receiver nos movemos de la Capa 1 a la 7

![[capas_modelo_osi_receiver.png]]

**Capa 1 (Physical):** 
  - Las señales de radio, eléctricas o luz son convertidos a bits

**Capa 2 (Data link):**  
  - Los bits de la capa 1 son ensamblados en frames

**Capa 3 (Network):** 
  - Los frames de la capa 2 son ensamblados en IP packets y se pregunta: Este paquete 
  es para mí (PC que está recibiendo la petición) ?

**Capa 4 (Transporte):** 
  - Los IP Packets de la capa 3 son ensamblados en TCP Segments.
  - Trata con los temas de Congestion control/flow control/retransmition en caso de TCP
  - Si el Segment es de tipo SYN lo cual ocurre durante el proceso de establecer una conexión no es necesario seguir moviéndose a las capas siguientes

**Capa 5 (Sesión):**
  - La Session connection es establecida o identificada
  - Sólo llegamos a esta capa cuando es necesario (Three way handshake is done)

**Capa 6 (Presentación):**
  - Deserializa los bytes y los convierte en un objeto JSON para ser consumido por la app

**Capa 7 (Aplicación):**
  - La aplicación entiende el request de  tipo POST con el JSON


A continuación vemos un diagrama de como fluye  la infromación entre el cliente y el servidor mediante el modelo OSI. Por ejemplo cuando se está estableciendo una conexión no se recorren todas las capas en el server, sólo se llega hasta la capa de *Session*

![[secuencia_modelo_osi.png]]
**Nota:** En la capa de transporte cuando usamos TCP hablamos de segmentos, pero cuando usamos UDP hablas de Datagramas.

En el gráfico a continuación se observa como en la capa de transporte (rectángulo verde) se añade el puerto de la máquina cliente (SPORT o source port), así como, el de la máquina destino (DPORT o destine port), luego en la capa de red (rectángulo naranja) se añade la dirección ip de la máquina cliente (SIP o source IP), así como, la de la máquina destino (DIP o destine IP), finalmente en la capa Data Link (rectángulo amarillo) se añade la MAC address de la máquina cliente (SMAC o source mac)  y destino (DMAC o destine mac)
![[secuencia_modelo_osi_2.png]]

En la imagen a continuación se describe que capas del modelo OSI intervien cuando nuestro request pasa por un Switch o Router. En el caso del switch, sólo necesita conocer la mac address para saber si el request es para algunas de las computadoras conectadas a su subnet, or tal razón sólo se llega hasta la capa 2 que es donde se puede leer la mac address. En el caso del Router, para saber si el request es para alguna computadora conectada a su subnet, necesita conocer la dirección IP por tal razón aquí se llega hasta la capa de red que es donde se conoce la ip de destino.

![[interaccion_modelo_osi_switch_router.png]]
A continuación vemos que los proxy y los firewall funcionan a nivel de la capa 4 de transporte ya que además de la ip necesitan conocer el puerto al que va dirigido el tráfico. Con esta info, los firewall pueden restringir el acceso a ciertas ip y aplicaciones, por eso los gobiernos mediante los ISP (proveedores de internet) e instituciones pueden bloquear el acceso a ciertos sitios de internet, inclusive el proxy puede cambiar el paquete para modificar la dirección ip y  mandar el tráfico a otra ip.

En el caso de los Load Balancer como muchas veces hacer redireccionamiento basado en la url  del request, necesitan llegar hasta la capa 7 de aplicación, algo similar ocurre con los CDN, como necesitan tener acceso a los datos, imágenes, videos, etc y esa información viene encriptada pues tienen que llegar hasta la capa 7. Por eso cuando usuamos reverse proxy como nginx se añaden un nanosegundos de latencia ya que como cliente to request va dirigido al reverve proxy, esto implica establecer una conexión con el mismo, pero una vez que llega al reverse proxy, este a su vez tiene que establecer una conexión ahora sí con el servidor final y mandar tu info para que la procese. En resumen, load balancer y CDN necesitan llegar hasta la capa 7 porque necesitan acceder a tu contenido.

![[modelo_osi_proxy_firewall_proxy.png]]

Nota: 

   Aunque aquí no se menciona, las VPN usan hasta la capa 3 de red para conocer la dirección IP y ocultarla.

   Pudieras preguntarte porqué además de la MAC address necesitamos una IP, y la respuesta para enrutar el paquete correctamente, con la IP es que se enruta efectivamente un paquete por la red.

   • The IP Address is built in two parts 
   • One part to identify the network, the other is the host 
   • We use the network portion to eliminate many networks 
   • The host part is used to find the host 
   • Still needs MAC addresses!

**TCP Connection:**

• Connection is a Layer 5 (session) 
• Connection is an agreement between client and server 
• Must create a connection to send data
• Connection is identified by 4 properties :
        SourcelP-SourcePort 
        DestinationIP-DestinationPort
• Can't send data outside of a connection 
• Sometimes called socket or file descriptor 
• Requires a 3-way TCP handshake 
• Segments are sequenced and ordered 
• Segments are acknowledged 
• Lost segments are retransmitted

**Connection Establishment:**

• App1 on 10.0.0.1 want to send data to AppX on 10.0.0.2 
• App1 sends SYN to AppX to synchronous sequence numbers 
• AppX sends SYN/ACK to synchronous its sequence number 
• App1 ACKs AppX SYN. 
• Three way handshake

![[connection_establishment.png]]

When a connection is set, de operatym system hash the SourcelP-SourcePort,DestinationIP-DestinationPort and with that hash reference the File Descriptor that represent the connection. That process of hashing by the CPU it can be expensive, that is why connection pool is useful.

**Closing Connection:**

• App1 wants to close the connection 
• App1 sends FIN, AppX ACK 
• AppX sends FIN, App1 ACK 
• Four way handshake

![[closing connection.png]]

Once conecction is closed, the file descriptor on the client is preserved a few minutes for in case slow segment still not arrive. 


**RPC (Remote Procedure Call):**

Provide an abstraction of a local procedure call to the developers by hiding the complexities of packing and sending function arguments to the remote server, receiving the return values, and managing any network retries.

What is an RPC?

**RPC** is an interprocess communication protocol that’s widely used in distributed systems. In the OSI model of network communication, RPC spans the transport and application layers.

RPC mechanisms are employed when a computer program causes a procedure or subroutine to execute in a separate address space.

How does RPC work?

When we make a remote procedure call, the calling environment is paused and the procedure parameters are sent over the network to the environment where the procedure is to be executed.

When the procedure execution finishes, the results are returned to the calling environment where execution restarts as a regular procedure call.

To see how it works, let’s take an example of a client-server program. There are five main components involved in the RPC program, as shown in the following illustration:

![[components_rpc_system.png]]

The client, the client stub, and one instance of RPC runtime are running on the client machine. The server, the server stub, and one instance of RPC runtime are running on the server machine.

During the RPC process, the following steps occur:

RPC Workflow:

1. A client initiates a client stub process by giving parameters as normal. The client stub is stored in the address space of the client.
2. The client stub converts the parameters into a standardized format and packs them into a message. After packing the parameter into a message, the client stub requests the local RPC runtime to deliver the message to the server.
3. The RPC runtime at the client delivers the message to the server over the network. After sending a message to the server, it waits for the message result from the server.
4. RPC runtime at the server receives the message and passes it to the server stub.
5. The server stub unpacks the message, takes the parameters out of it, and calls the desired server routine, using a local procedure call, to do the required execution.
6. After the server routine has been executed with the given parameters, the result is returned to the server stub.
7. The server stub packs the returned result into a message and sends it to the RPC runtime at the server on the transport layer.
8. The server’s RPC runtime returns the packed result to the client’s RPC runtime over the network.
9. The client’s RPC runtime that was waiting for the result now receives the result and sends it to the client stub.
10. The client stub unpacks the result, and the execution process returns to the caller at this point.

![[rpc_workflow.png]]

Real-world usage:

RPCs are used in many real-world services. Take a look at the examples given below:

- **Google:** Google uses RPC in various parts of its distributed infrastructure. They have developed gRPC, an open-source framework that uses RPC to build efficient and highly performant distributed systems. It’s employed for services like Google Search, YouTube, etc., where it allows Google to maintain communication and data exchange between different components of their services, which is essential for achieving real-time performance.
    
- **Uber:** Uber uses RPC for various functions, including real-time location tracking, ride matching, and communication between drivers and riders. RPC allows Uber to provide fast and responsive services by facilitating data exchange between the user’s app and the server.
    
- **Facebook:** Most services at Facebook are written using Thrift for RPC, and some storage systems use Thrift for serializing records on disk. This provides several benefits to Facebook. For example, it enables interoperability between different languages, such as a Python client communicating with a C++ server.