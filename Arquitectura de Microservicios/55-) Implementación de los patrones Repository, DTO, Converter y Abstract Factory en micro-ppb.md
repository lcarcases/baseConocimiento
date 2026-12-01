
**Nota: Las clases a las que se hace referencia en el siguiente apartado de patrones de diseño se encuentran en el microservicio de micro_ppb**

**Repository:** Las clases Repository son las que exponen métodos que nos permiten interactúar con nuestras fuentes de datos. 

![Diagrama de clases Repository](images/Diagrama_de_clases_repository.jpg) A Continuación se explica el diagrama de clases de la imagen anterior: 

**Paquete Factory/Repository:** Contiene las clases fábricas encargadas de construir instancias de clases Repository. Ruta: *micro_pp/aplicacion/app/Factory/Repository*

**IRepositoryFactory:** Es la interfaz que define los métodos fábricas que son responsables de crear los Repository correspondientes a cada uno de los modelos del sistema en cuestión. Ejemplo, si nuestro sistema tiene los modelos (Etapa, EtapaComponente, Supervisior, Cuestionario), la clase contaría con los métodos fábricas: 

```
crearEtapaRepository() 
crearEtapaComponenteRepository() 
crearSupervisorRepository() 
crearCuestionarioRepository() 
```

**MySQLRepositoryFactory:** Esta clase implementa la interfaz `IRepositoryFactory` y su responsabilidad es crear clases repository que extraen la información de los modelos de una Base de datos MySQL. 

**PostgresRepositoryFactory:** Esta clase implementa la interfaz `IRepositoryFactory` y su responsabilidad es crear clases repository que extraen la información de los modelos de una Base de datos Postgres. 

**MongoRepositoryFactory:** Esta clase implementa la interfaz `IRepositoryFactory` y su responsabilidad es crear clases repository que extraen la información de los modelos de una Base de datos Mongo. 

**Paquete Repository**: Contiene la clase repository y los paquetes (InterfacesRepository, MySQLRepository, PostgresRepository, MongoRepository) 

**Paquete Repository/InterfacesRepository:** Contiene las interfaces que son implementadas por las clases Repository 

**IRepository**: Contiene los métodos comunes a todas las clases repository, como son los métodos CRUD, getById(), getAll(), etc. Todas las clases Repository deben implementar esta interfaz 

**Nota**: Por cada modelo vamos a tener una interfaz Repository que expone los métodos específicos para ese modelo. Todas las clases Repository que se implementen, independientemente de la fuente de datos que usen, deben implementar su correspondiente interfaz Repository. En otras palabras, cada clase Repository debe implementar dos interfaces, la `IRepository` y su respectiva interfaz repository `IModelNameRepository` , por ejemplo, si tenemos un modelo cuestionario, la clase CuestionarioRepository debe implementar la interfaz `IRepository` y `ICuestionarioRepository` , esta última interfaz contiene métodos repository específico a la extracción de información de un cuestionario de una fuente de datos en particular. 

**Repository:** Es una clase abstracta que implementa la interfaz IRepository, todas las clases repository heredan de esta clase abstracta y reutilizan el código que fue implementado en esta clase. Esta clase se encuentra en el paquete Repository. 

**IEtapaRepository**: Expone los métodos específicos del modelo "Etapa", ejem: etapasPorUsuario() y etapasActivas(). 

**IEtapaComponenteRepository**: Expone los métodos específicos del modelo "EtapaComponente", ejem: etapasComponenteVentanillas(), etapasComponenteSuri(). 

**Paquete Repository/MySQLRepository**: Contiene todas las clases Repository que interactúan con una BD MySQL. 

**EtapaRepositoryMySQL:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaRepository` que expone los métodos específicos a una Etapa. Esta clase Repository interactúa con el modelo TbCatEtapa que extrae la infromación de una BD MySQL. 

**EtapaComponenteRepositoryMySQL:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaComponenteRepository` que expone los métodos específicos a una EtapaComponente. Esta clase Repository interactúa con el modelo TbCatEtapaComponente que extrae la infromación de una BD MySQL. 

**Paquete Repository/PostgresRepository**: Contiene todas las clases Repository que interactúan con una BD Postgres. 

**EtapaRepositoryPostgres:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaRepository` que expone los métodos específicos a una Etapa. Esta clase Repository interactúa con el modelo TbCatEtapa que extrae la infromación de una BD Postgres. 

**EtapaComponenteRepositoryPostgres:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaComponenteRepository` que expone los métodos específicos a una EtapaComponente. Esta clase Repository interactúa con el modelo TbCatEtapaComponente que extrae la infromación de una BD Postgres. 

**Paquete Repository/MongoRepository**: Contiene todas las clases Repository que interactúan con una BD Mongo. 

**EtapaRepositoryMongo:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaRepository` que expone los métodos específicos a una Etapa. Esta clase Repository interactúa con el modelo TbCatEtapa que extrae la infromación de una BD Mongo. 

**EtapaComponenteRepositoryMongo:** Esta clase extiende la clase abstracta `Repository` e implementa la interfaz `IEtapaComponenteRepository` que expone los métodos específicos a una EtapaComponente. Esta clase Repository interactúa con el modelo TbCatEtapaComponente que extrae la infromación de una BD Mongo. 

##### Converters ![Diagrama de clases Converters](images/Diagrama_de_clases_converters.jpg) 
**Paquete Converters:** Contiene todas las que actúan como Converters entre Modelos y DTO y viceversa. Ruta: *micro_pp/aplicacion/app/Converters*

**Paquete Converters/AbstractConverters:** Este paquete contiene todas las clases abstractas puras de la cual van a heredar los Converters. Por cada clase Converter vamos a tener una clase abstracta correspondiente que se va a utilizar para la inyección de dependencias en el constructor de las clases Business. 

**Paquete Converters/MySQLConverters:** Este paquete contiene todas las clases Converters que hacen transformaciones entre modelos MySQL y objetos DTO. 

**Paquete Converters/PostgresConverters:** Este paquete contiene todas las clases Converters que hacen transformaciones entre modelos Postgres y objetos DTO. 

**Paquete Converters/MongoConverters:** Este paquete contiene todas las clases Converters que hacen transformaciones entre modelos Mongo y objetos DTO. 

**IConverter:** Es la interfaz que define los métodos que deben implementar todas las clases Converters. 

**EtapaConverter:** Es una clase Abstracta pura que se encuentra en el paquete "Converters/AbstractConverter" e implementa la interfaz `IConverter`, se creó para ser usada en las clases de tipo business y hacer la inyección de dependencias. 

**EtapaConverterMySQL:** Es una clase del paquete "Converters/MySQLConverter" y extiende la clase abstracta `EtapaConverter`, se encarga de hacer las conversiones entre el Modelo TbCatEtapa (MySQL) y la clase EtapaDTO. 

**EtapaConverterPostgres:** Es una clase del paquete "Converters/PostgresConverter" y extiende la clase abstracta `EtapaConverter`, se encarga de hacer las conversiones entre el Modelo TbCatEtapa (Postgres) y la clase EtapaDTO. 

**EtapaConverterMongo:** Es una clase del paquete "Converters/MongoConverter" y extiende la clase abstracta `EtapaConverter`, se encarga de hacer las conversiones entre el Modelo TbCatEtapa (Mongo) y la clase EtapaDTO. 

##### DTO 

![Diagrama de clases DTOs](images/Diagrama_clases_DTOs.jpg)

**Paquete DTO:** Contiene todas las clases DTO que reprensentan la información tal como la espera el cliente. Ruta: *micro_pp/aplicacion/app/Converters*

**IDTO:** Interfaz que deben implementar todas las clases DTO, con tiene el método toJson() que se usa para convertir el objeto DTO a json y con esto lograr que llegue en un formato óptimo al cliente. 

**DTO:** Clase abstracta que implementa la interfaz `IDTO` e implementa el método toJson() para que las clases que hereden de DTO ya cuenten con esta implementación. 

**EtapaDTO:** Clase DTO correspondiente al concepto de Etapa. **EtapaComponenteDTO:** Clase DTO correspondiente al concepto de EtapaComponente. 

###### Diagrama de secuencia de la funcionalidad Etapa por usuarios

![Diagramasecuencia etapas por usuario etapa por usuarios](images/Diagrama_secuencia_etapas_por_usuario_etapa_por_usuarios.jpg) 

1- ) Una aplicación cliente invoca la ruta `ppb/etapas/usuarios/listar` del microservicio orquestador (api-gateway). 

2-) Se ejecuta el método obtenerEtapasPorUsuario de la controladora PPBController del microservicio api-gateway. 

3-) Se ejecuta el método obtenerEtapasPorUsuario de la clase PPBusiness del microservicio api-gateway 

**Nota:** Recordemos que el microservicio api-gateway actúa como microservicio orquestador, sabe con cuales microservicios interactuar para formar la respuesta que espera el cliente 

4-) Se invoca al microservicio micro-ppb que es el encargado de procesar la información solicitada, específicamente a la ruta `api/etapas/usuarios/listar` 

5-) Se ejecuta el método obtenerEtapasPorUsuario de la controladora EtapaController del microservicio micro-ppb. 

6-) Se ejecuta el método obtenerEtapasPorUsuario de la clase EtapaBusiness del microservicio micro-ppb. 

7-) Se ejecuta el método obtenerEtapasPorUsuario de la clase EtapaRepository del microservicio micro-ppb. 

8-) Se regresa un arreglo de EtapaDTO, que a su vez se coloca en la clase Respuesta. 

**Nota:** La clase Respuesta está presente en todos los microservicios y su objetivo es estandarizar la forma en que los microservicios reciben información, cuenta con tres atributos (success, message y data). Esta clase se serializa con el método serialize cuando se va a mandar a otro microservicio y una vez recibida en el microservicio correspondiente se des serializa con el método unserialize, es por ello que todos los microservicios deben tener esta clase para que se pueda serializar y des serializar sin problemas. 

9-) En EtapaController se serializa el objeto Respuesta y se hace llegar al microservicio api-gateway. 

10-) Una vez el microservicio api-gateway recibe el objeto Respuesta serializado, lo des-serializa y regresa al cliente el json correspondiente a las etapas del usuario en cuestión. 
##### Instanciación de clase Repository mediante inyección de dependencias: ![Diagramasecuencia etapas por usuario inyeccion de dependencias repository](images/Diagrama_secuencia_etapas_por_usuario_inyeccion_de_dependencias_repository.jpg) 
El diagrama anterior hace referencia al proceso de instanciación de un EtapaRepository mediante inyección de dependencia y haciendo uso de los Service Provider y Service Container de Laravel. A continuación se muestra el constructor de EtapaBusiness que detona todo este proceso

`function __construct(IEtapaRepository $etapaRepository, ...)` 

**Nota:** En este punto se usa como ejemplo la instanciación de la clase EtapaRepository que es respoonsable de interactuar con el modelo TbCatEtapa 

**RepositoryServiceProvider:** 

Es el service Provider donde se lee una variable de entorno para determinar dado un Repository, que familia de fábrica de Repository se va a instanciar, Ejem: si queremos instanciar el Repository correspondiente al modelo Etapa, leemos la variable de entorno ETAPA_REPOSITORY que puede tomar los siguientes valores (MySQL, Postgres, Mongo). Si no se le especifica valor, por defecto toma Mongo. Si el valor de esta variable es MySQL, entonces la fábrica de Repository que instanciaria es la `MySQLRepositoryFactory` , si el valor es Postgres, se instanciaria `PostgresRepositoryFactory` y si no se especifica ningún valor se instancia `MongoRepositoryFactory`. Es importante señalar que para cada Repository se debe crear su propio Binding (implementar $this->app->bind). A continuación se muestra el método bind implementado: 

1-) EtapaController crea una nueva instancia de EtapaBusiness. 

2-) Durante la creación de la clase EtapaBusiness y mediante un proceso de inyección de dependencias y el uso de los Services Provider y Service Container de Laravel se invoca el método register del Service Provider `RepositoryFactoryProvider`, al interior de este método se evalúa el valor de una variable de entorno correspondiente al repository que se quiere instanciar y en dependencia de esto se crea un factory u otro (`MySQLRepositoryFactory`, `PostgresRepositoryFactory`, `MongoRepositoryFactory`) 

3-) Una vez instanciado el factory adecuado, se crea a través del mismo la instancia Repository correspondiente (`EtapaRepositoryMySQL`,`EtapaRepositoryPostgres`,`EtapaRepositoryMongo`) y se regresa a la clase EtapaBusiness 

4-) Finalmente EtapaBusiness invoca el método obtenerEtapasPorUsuario para recuperar las etapas vinculadas a un usuario en particular. 

##### Instanciación de los Converters mediante inyección de dependencias 

![Diagramasecuencia etapas por usuario inyeccion de dependencias converters](images/Diagrama_secuencia_Etapas_por_usuario_inyeccion_de_dependencias_converters.jpg) 

En el diagrama anterior se muestra como se instancian los Converter, en este caso en particular, EtapaConverter, mediante la inyección de dependencias. 

1-) EtapaController instancia la clase EtapaBusiness durante la cual se inicia el proceso de inyección de dependencias, a continuación se muestra el constructor de EtapaBusiness `function __construct(..., EtapaConverter $etapaConverter)` 

2-) Se lee la variable, en este caso EtapaRepository y en dependencia del valor que tenga(MySQL,Postgres,Mongo) se instancia el EtapaConverter correspondiente(`EtapaConverterMySQL,EtapaConverterPostgres,EtapaConverterMongo`), esto es importante porque cada converter trabaja con un modelo en particular según la base de datos con la cual interactúa el modelo. 

##### Flujo obtenerEtapasPorUsuario

![Diagrama secuencia etapas por usuario converters y dtos](images/Diagrama_secuencia_etapas_por_usuario_converters_y_dtos.jpg) 

1-) EtapaController invoca el método obtenerEtapasPorUsuario de la clase EtapaBusiness. 

2-) EtapaBusiness invoca el método obtenerEtapasPorUsuario de EtapaRepository 

3-) EtapaRepository regresa una arreglo de TbCatEtapa (modelo) 

4-) En un for se recorre cada uno de los modelos TbCatEtapa 

  4.1-) Se invoca el método fromEntity de la clase EtapaConverter que regresa una instancia de EtapaDTO 
  
  4.2-) Se guarda la EtapaDTO en un arreglo 
  
  5-) Se guarda en la clase Respuesta el arreglo de EtapaDTO 
  
  6-) Se retorna a EtapaController la clase Respuesta con la información solicitada.