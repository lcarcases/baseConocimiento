-- Subnets: Las subnets agrupan una serie de recursos dentro de una Availability Zone. Hay que ser muy cuidadosos al seleccionar el CIDR en una VPC para que no se solapen, en la imagen siguiente vemos como nuestra VPC cuenta con el rango de direcciones ip 10.0.0.0/16. 
Luego ese rango de la VPC es subdividido en 3 subnets  (Lineas naranjas) con los rangos
10.0.0.0/18, 10.0.64.0/18 y 10.0.128.0/18. Y al interior de estas subnets tenemos otras más pequeñas con los rangos /21 distribuidas en 3 capas de software (Management, Web Server y Database)

![[aws_subnets_1.png]]

A continuación otro ejemplo:

![[aws_subnets_3.png]]

A modo de ejemplo, en la imagen anterior la subnet de la BD que se encuentra en la AZb DB-B 10.0.64.0/21 cuenta con el rango de ip disponibles que se ve a continuación

```
10.0.64.0
10.0.64.1
10.0.64.2
10.0.64.3
  ...
10.0.71.255
```

En la imagen a continuación observamos los rangos IP de 6 Subnets (172.31.16.0/20, 172.31.32.0/20, 172.31.48.0/20, 172.31.64.0/20, 172.31.80.0/20, ) que se encuentran en diferentes AZ.

![[aws_subnets_2.png]]

-- IP CIDR (Classless Inter-Domain Routing): *174.40.0.1/24*., en este ejemplo el CIDR es */24*.Este número es muy importante porque indica el número de hosts o recursos que puedes tener en tu VPC, con /24 puedes tener hasta 251 hosts en tu VPC.

![[CIDR.png]]

En la imagen anterior el 32 se refiere al total de bit con el que cuenta una dirección IP

![[CIDR_example.png]]

Referencia: https://learn.acloud.guru/course/aws-networking-specialty/learn/db57a633-d6ab-6f68-da8b-2e54d8d873d3/5040aa90-de98-1123-914d-ded12f3b7e72/watch


-- VPC Router: AWS en automático asigna uno por cada subnet que creas, no es un componente con el que tu interactúes directamente. Es el componente que permite que las subnets se comuniquen entre ellas, y con otros componentes AWS, como el Internet Gateway, instancias NAT. Cada paquete que sale de nuestra subnet digamos de una instancia EC2, el primer lugar que toca saliendo de la subnet es el VPC Router. 

![[vpc_route_table.png]]

El VPC Router se apoya en las Route Tables para dirigir el tráfico, en la siguiente imagen se especifica que toda dirección ip que caiga dentro del rango 10.0.0.0/16 se dirija al interior de la VPC, y cualquier otra que no caiga en ese rango (0.0.0.0/0) se redirija al Internet Gateway que a su vez lo envía hacía internet 

![[vpc_router_route_table.png]]

-- ENI (Elastic Network Interface): Cada host dentro de nuestra subnet va a tener al menos un ENI, ya que es a este componente a quien se le asigna la dirección IP privada para manejar la comunicación interna dentro de la VPC y continene la MAC Address, por ejemplo, cada instancia EC2 va a contar con al menos un ENI. 

Los security groups en realidad son asociados a los ENI y no directamente a las instancias EC2, tal como pudieramos pensar si desconocieramos la existencia de este componente. 

Puedes asignar más de un ENI a una instancia  EC2 y en dicho caso tu instancia tendría más de una IP. Una de las razones para incrementar el número de ENI en tu instancia es para mejorar el ancho de banda.

Adiconalmente a la ip privada que manejan el tráfico interno dentro de la VPC, los ENI también pueden tener lo que se conoce como Elastic IP Address (EIP) que es una IP pública que facilita la comunicación con el internet ya que es utilizada por el IGW para identificar el tráfico proveniente y hacía una instancia de tu VPC. 

Estas ip se encuentran dentro de un Pool que pueden ser usadas de manera indistinta por las instancias EC2 cada vez que se quieran comunicar con el internet y son usadas por el IGW para identificar de donde proviene el tráfico y hacía donde dirigir un paquete que viene de internet al interior del cluster. Por región puedes tener hasta 5  Elastic Ip Address.

Nota: Las lineas naranjas discontinuas hacen referencia a una Abailability Zone (AZ) mientras que las verdes al interior de las naranjas hacen referencia a una subnet. Mientras que la verde continua hasta afuera hace referencia a una VPC

![[ENI.png]]

En la imagen a continuación vemos una instancia EC2 que tiene 2 ENI y por tal razón cuenta con dos direcciones IP y dos Network Interfaces tal como se ve en los recuadros naranjas


![[ec2_multiples_eni.png]]

A continuación vemos una imgen con las diferencias entre Elastic IP y Dynamic external IP

![[eip_vs_dynamic_external_ip.png]]

En la imagen a continuación tenemos un caso de uso del ENI. Vemos como una instancia EC2 puede estar asociada a dos subnet si le configuramos dos Elastic Network Interface(ENI), cada uno asociado a una subnet diferente. 

En la imagen vemos como la ENI 0 está asociada a la subnet 1 y a un security group que permite recibir tráfico por el puerto 80 desde internet mediante un IGW, básicamente este ENI permite que nuestra instancia reciba tráfico desde internet. 

Mientras que la ENI 1 asociada a la subnet 2 y al security group que nos permite recibir tráfico a nuestra instancia pero desde nuestro data center coorporativo de la empresa a través del puerto 22 y mediante de un Virtual Private Gateway.

![[eni_dual_ec2_2.png]]

Otro caso de uso del ENI es para dar mantenimiento a un sistema , temporalmente creamos una instancia backup de nuestro servidor de aplicaciones que va a permitir que el sistema siga operativo mientras le damos mantenimiento al servidor principal. 

En las dos imágen a continuación vemos como el ENI 0 se le asigna al servidor que actúa como backup mientras que a través de nuestro data center coorporativo le damos mantenimiento a nuestro servidor principal

![[eni_dual_ec2_1.png]]

Una vez terminado el mantenimiento regresamos el ENI 0 a nuestro server habitual.

![[eni_dual_ec2_2.png]]

AWS recomienda más el uso de Elastic IP porque da más libertad.

-- Internet Gateway (IGW): Convierte las direccciones IP privadas de los host al interior de nuestras VPC y subnets a la dirección IP pública asociada. En esencia permite la comunicación entre las instancias de nuestra VPC e Internet. 

Cuando una instancia recibe tráfico de internet, el IGW convierte la dirección de destino a la dirección privada de nuestra instancia al interior de la VPC y redirige el tráfico hacía nuestra VPC. Son creados para una región y VPC en específico y sólo podemos asociar un IGW a una VPC, o sea, una VPC no puede tener más de un IGW.

El Internet Gateway sólo nos funciona cuando la instancia (EC2) se encuentra en una subnet pública y tiene asociada una dirección IP pública, ya que su función es convertir de la dirección ip privada a la pública.

A continuación vemos un paquete saliendo de la instancia 10.0.1.6, esto lo hace a través de del VPC Router, que recordemos tenemos uno por cada subnet

Nota: La ip 59.54.53.9 es una Elastic Ip Address(EIP) asociada a nuestra instancia y recordemos que es usada por el IGW para identificar el tráfico  asociado a una instancia dentro de nuestro cluster. 

Nuestra cuenta de AWS cuenta con un Pool de estas direcciones IP elásticas, consideradas públicas y que son usadas por todas nuestras instancias cada vez que quieren comunicarse con internet.

![[igw_example_1.png]]

En la imagen a continuación observamos como el tráfico llega al IGW y modifica el paquete para cambiar de la ip privada a la pública

![[igw_example_2.png]]

Una vez que el request regresa con el paquete, es nuevamente modificado por el IGW para cambiar de la ip pública a nuestra ip privada.

![[igw_example_3.png]]

-- Network Access Control List (NACLs): Este componente o mecanismo de seguridad es aplicado a nivel (scope) de subnet, o sea, impacta a todos los hosts al interior de una subnet. Actúa como un firewall, wrapper o burbuja que protege las subnets que tiene asociadas. 

Las reglas que se configuren en el SG sólo aplican al tráfico que entra o sale de las subnets que tiene asociadas. Podemos especificar reglas del tipo Allow Rules y Deny Rules de manera indistinta. Al momento de crear una VPC, por defecto se crea un NACL que va a permitir todo el inbound traffic.

En la imagen a continuación vemos algunas Inbound Rules de un NACL. A modo de ejemplo si el NACL recibe un paquete vía http de una dirección ip que pertenece al rango 1.2.3.4/32 la regla 200 va negar la entrada a ese paquete. Un paquete http que venga de la ip 3.3.3.3 cuando llegue a la regla con id  300, se le va a permitir la entrada. Si el paquete no cumple con ninguna de las reglas de la 100 - 500 entonces se aplica la regla por defecto (la del asterisco) que indica que niegue el tráfico de entrada. Una vez que una regla coincida con el paquete, se aplica, y ya no se sigue aplicando nuevas reglas.

![[nacl_inbound_rules.png]]

A continuación un ejemplo de inbound y outbound rules

![[nacl_inbound_outbound_rules.png]]

A diferencia de los SG, donde las respuestas siempre son permitidas independientemente de las reglas configuradas, en el NACL, si un cliente inicia el request pero el NACL no tiene una regla (outbound) que permita la salida de tráfico entonces no le vamos a poder responder al cliente.

![[nacl_without_outbound_allow_rule.png]]

-- Security Groups (SG): Este componente o mecanismo de seguridad tiene un alcance a nivel (scope) de un host (ENI) en específico (instancia EC2, una instancia RDS). Su alcance es a nivel de la VPC en la que fue creado. Cada VPC tiene un Security Group por defecto que es aplicado en automático a todos sus hosts. 

Actúa como  un firewall, wrapper o burbuja que protege las instancias que tiene asociadas. Las reglas que se configuren en el SG sólo aplican al tráfico que entra o sale de las instancias que tiene asociadas. 

Recordemos que los SG en realidad están asociados o actúan sobre el Elastic Network Interface (ENI)  de la instancia o host. Es importante señalar que el tráfico de retorno es autorizado en automático independientemente de las reglas que estén configuradas, cosa que no ocurre con los NACLs, o sea, quien inicia el request siempre va a poder recibir una respuesta. En los SG sólo especificamos reglas de tipo Allow Rules, nunca del tipo Deny Rules.

En la imagen a continuación vemos recuadros rojos los Securities Groups que actúa a  nivel de instancia y el NACL hasta abajo que actúa a nivel de subnet.

![[sg_and_nacl.png]]

En la siguiente imagen observamos las diferencias entre los SG y los NACLs

![[sg_vs_nacl.png]]

A continuación vemos como se configuran las reglas de entrada y salida de un SG. Con la siguiente configuración la instancia EC2 puede actualizar sus paquetes porque tiene permitido todo el outbound traffic

![[sg_stateful.png]]

Con la siguiente configuración, la instancia EC2 no podría actualizar sus paquetes, ya que no tiene ninguna outbound rule configurada.

![[sg_withouth_outbound_rules.png]]

En la imagen a continuación vemos como en la segunda inbound rule en el campo source, especificamos  el security group de managment, que nos permite acceder a la instancia dentro de SG-Web Access desde cualquiera de las instancias EC2 dentro del SG-MNG.

![[sg_as_source.png]]

-- Ephemeral Ports: Son usados para establecer una conexión entre el cliente y el servidor. Los rangos de estos puertos varían de un sistema operativo a otro tal como se ve en la siguiente imagen, donde por ejemplo, en linux pueder ir del 32768 al 61000 y en windows del 1024 al 65535. Los sistemas operativos usan estos puertos  para identificar o taggear la aplicación que está haciendo la petición.

![[ephemeral_ports.png]]

Nota: En la imagen a continuación del NAT, el ephemeral port o source port viene siendo el 8992.

-- Network Access Translation (NAT): Es mecanismo mediante el cual multiples dispositivos de una misma red local pueden compartir una misma dirección IP pública para acceder a recursos de internet. Por lo general los NAT operan en los routers.

Una aplicación cliente en el host 192.168.1.2 quiere enviar un request al host 44.12.1.9 que está en internet. El request dentro de la máquina cliente, es identifiado mediante el ephemeral port (8992). El paquete llega a nuestro router que tiene ;a dirección ip 192.168.1.1

![[ephemeral_port_example.png]]

El router  a su vez cuenta con una dirección ip pública y lo que hace es modificar el paquete poner como source ip, su ip pública (44.11.5.17). Ahora bien el router cuenta con un Translation Table (tabla se ve debajo del router) en el que guarda la relación de la ip privada de su red local y el puerto , para que una vez reciba respuesta saber a que host interno mandar la respuesta

![[nat_example_1.png]]

Una vez que el paquete es recibido por el host 44.12.1.9 este manda una respuesta de regreso colocando como ip destino la ip pública del router (44.11.5.17) y el puerto 8992

![[nat_example_3.png]]

Una vez que el paquete llega al router, este hace uso de de su Translation Table (tabla debajo del router) para modificar el paquete y colocar como source ip, la  de la máquina de su red local (192.168.1.2)  que inició la petición y a la que va dirigido el paquete. Una vez que el paquete llega a la máquina de destino final, el kernel del sistema operativo hace uso del ephemeral port (8992) para saber a que proceso o aplicación hacer llegar el paquete.

![[nat_example_2.png]]

-- Nat Gateway: Me permite comunicar instancias EC2 que se encuentran en subnets privadas y que no cuentan con ip pública con acceso a internet. Los Nat Gateway viven en subnets públicas y están asociados a un Availability Zone y son los que proveen la ip pública con la que la instancia privada se va a comunicar con el internet.

Básicamente cuando la instancia se quiere comunicar con internet, en el route table de su subnet privada hay un regla configurada donde se especifica que todo tráfico que no sea interno se va a redirigir al NAT Gateway que se encuentra en una subnet pública que a su vez redirige el tráfico hacia el Internet Gateway.


![[nat_gateway_1.png]]

![[nat_gateway_2.png]]

-- Configuración de un Bastion

El bastión es muy útil para hacer port fowarding

![[configuracion_bastion.png]]

```
sudo ssh -i ~/ruta/a/tu/llave/publica/juanito.pem juanito@10.34.17.12 -L 13306:nombre_rds.c3hjdv21xm.us-east-1.rds.amazonaws.com:3306 -N
```

El comando anterior redirige todo el tráfico de tu máquina local que llegue al puerto 13306 hacía el bastion(10.34.17.12) al cual te conectarías especificando tu llave pública *juanito.pem* y el usuario juanito, el bastion a su vez redirige todo el tráfico al rds donde tienes tu BD en la subnet privada al puerto 3306