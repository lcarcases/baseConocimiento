
-- Accepting Queue:

En esta cola el sistema operativo va guardando todo los intentos de conexión por parte de los diferentes request que nos llegan del cliente, si esta cola se llega a llenar el sistema operativo de nuestro servidor ya no va a aceptar nuevas conexiones, por tal razón, es importante que este proceso se lleve a cabo lo más rápido posible para que la cola se mantenga vacía y se puedan seguir llevando a cabo nuevas conexiones

La imagen a continuación nos muestra el estado del Accepting Queue para cada una de nuestras aplicaciones mediante el comando:

```
ss -ltn
```

![[accepting_queue_linux.png]]

**Send-Q:** Indica el total de conexiones que admite el Accepting Queue, por ejemplo, el Accepting Queue de la aplicación que se ejecuta en el puerto 8080 sólo admite un intento de conexión, la aplicación que se está ejecutando en el 5432 sólo admite 224 intentos de conexión
**Recv-Q:** Indica cuantos intentos de conexión están ocurriendo por parte de los request que vienen del cliente y que están ocupando un espacio en el Accepting Queue , por ejemplo, si el Recv-Q de la aplicación que se ejecuta en el puerto 8080 se pone en 1, significca que hay un request intentando establecer conexión con el servidor y como sólo tiene capacidad para 1 (Send-Q), si otro request intenta establecer una conexión con nuestro server para esa aplciación no va a poder hacerlo hasta tanto el request de la cola no termine su proceso de conexión y para el nuevo proceso vamos a ver un initial connection en el chrome alto, tal como se ve en la imagen a continuación.

![[initial_connection_request.png]]