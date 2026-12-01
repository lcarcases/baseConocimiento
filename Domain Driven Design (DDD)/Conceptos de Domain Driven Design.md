**Domain Model:**

*Organized and structured knowledge* of the domain that is relevant for solving a business problem. It contains *Key Concepts*, *Domain Vocabulary*, *Domain Entities*, *Relationship between entities*

**Domain Driven Design** 

Provides principles and patterns to address the challenges faced with developing complex domain models

**Sub-Domains:**

![[ddd_subdomains.png]]

**Sub-Domains Granularity**

Un sub-dominio puede estar a su vez dividido en otros subdominios. En la siguiente imagen vemos como el subdominio *Retail Account* del Dominio de un banco, está a su vez dividido en varios subdominios como es, *Saving Account, Checking Accounts* etc.

![[subdomain_granularity.png]]

**Aspectos que añaden complejidad a un subdominio:**

   - Business Rules
   - Compliance (Entornos altamentes regulados como la banca)
   - Complex Calculations (Cálculos de nóminas)
   - Process & Handovers (Relaciones con otros subdominios)
   - Dynamicity (Cambios dinámicos en la operativa del negocio)

**Domain Experts:**  Those people that better know the business

**Event Storming:**

![[ejemplo_general_event_storming.png]]

A continuación vemos el board antes de la reunión del event storming

![[event_storming_board.png]]

Command: Son iniciados por el usuario, representan la intención del mismo y provocan un cambio de estado en nuestro dominio. Es representado por un sticker azul

![[command.png]]

**Aggregate:**

El aggregate es quien en realidad implementa la lógica de negocio del Command y es quien ejecuta los eventos.

![[event_storming_aggregate.png]]


Evento: Es algo que ha ocurrido en nuestro dominio y por lo general es detonado por un *Command*. Es representado con un sticker naranja.

Policy: Es la reacción a un evento que ha ocurrido en nuestro dominio y por lo general se representa con un sticker morado.

![[causa_efecto_event_storming.png]]

External Service: Son elementos que están fuera de nuestro Dominio pero que pueden generar eventos en nuestro Dominio. Son representados por un sticker Rosa.

![[event_source_external_service.png]]

Durante un pago en un ecommerce, el sistema de pagos (external service) que se encuentra fuera del dominio del banco genera el evento *Paid From* que es atendido por la Policy *Reduce Balance*

![[ejemplo_external_service.png]]

Read Model: Son los datos o la info que acompaña a un evento. Esa información se puede visualizar en una interfaz visual, ser enviada por correo, etc. Se representa con un sticker verde.

![[event_storming_read_model.png]]

En el ejemplo a continuación vemos como el evento *Paid From* viene acompañado de la info de la transacción(Read model) que es enviada al usuario mediante un mecanismo de notificación

![[ejemplo_read_model.png]]

Los eventos siempre deben ser nombrados en pasado

![[event_storming_naming_events.png]]

En el contexto de un ecommerce, un usuario paga por unos productos y se genera el evento *Paytment Received* que a su vez activa la Policy *Shipping* en donde se lleva a cabo el Command *Ship the Godds* que a su vez puede emitir otros eventos, etc

![[ejemplo_causa_efecto_event_storming.png]]

**Pasos y orden en que se identifican los elementos del event storming**

![[event_storming_steps.png]]

En el paso 1, identificamos los eventos

![[identificacion_eventos_event_storming.png]]

En el paso 2 se ordenan los eventos en una línea de tiempo y si se identifican eventos duplicados, se elimina uno de ellos (recuadro rojo)

![[timeline_eventos.png]]

En el paso 3, identificamos Actores, Comandos  y Policies

Por ejemplo, el facilitador de la reunión pregunta, Quién es el responsable de aprovar o rechazar los préstamos? De la respuesta a ests pregunta sale el actor *Loan Officer* y los comandos *Reject Application* y *Approve Application*

Luego el facilitador puede preguntar, En que momento la cuenta es establecida? A lo que los expertos del negocio le responden que después de que la aplicación es aprovada. De esta respuesta nace el Policy *Setup Loan Account* como reacción al evento *Loan Application Approved*

![[comandos_policies_actors.png]]

En el paso 4 se añaden los Aggregates, por ejemplo, el Aggregate *Loan Application* representa la lógia y reglas de negocio para aprobar o rechazar una aplicación de préstamos, mientras que el *Loan Account* representa la lógica yreglas de negocio para crear una cuenta.

![[step_4_aggregates.png]]

Ejemplo de Event Storming en un sistema de reserva

![[reservation_event_storming.png]]

**Bounded Context:** Es una unidad organizacional de tu empresa.

En el ejemplo a continucación, codely tiene su bounded context *Mooc* que expone toda la funcionalidad de la plataforma a la que acceden los estudiante y luego en frameworks de javascript tiene las aplicaciones MoocFrontend que es a la que acceden los estudiantes para ver los cursos y MoocBackend que es una app en la que se administran los recursos del bounded context Mooc. 

Luego tienen otro bounded context llamado *Backoffice* que es una herramienta interna de codely en la que administran toda su negocio y a la que los profesores y trabajdores internos de codely tienen acceso, este bounded context también tiene su frontend *BackofficeFront* y su backend *BackofficeBack*

También podemos observar como definen módulos en cada bounded context que vienen siendo como mini bounded context.

![[bounded_context_cursos_codely.png]]

En la imagen a continuación observamos que cuando el *Backoffice* crea una nuevo video, publica un evento *video_published* que es recibido por el bounded context *Mooc*

![[viedo_published_communication_between_bounded_context.png]]

Diferencia entre Bounded Context y Microservicio:

- **🎯Bounded Context (BC): Es una herramienta que nos proporciona DDD para acotar un concepto de dominio bajo puntos de vista diferentes** (Por ejemplo, el prisma de un equipo en cuestión). Es decir, imagina (de muy manera simplificada) el concepto "Cursos" en general y tenemos dos equipos: "Equipo X que se encarga de crear el concepto 'Cursos' asociado a 'Ventas'" y el "Equipo Y que se encarga de crear el concepto 'Cursos' asociado a 'Profesores'". Lo que el "Equipo X" y el "Equipo Y" necesita para modelar el concepto "Cursos" será diferente en función de su contexto, seguramente el "Equipo X" necesite trabajar con precios, facturas, importes y el "Equipo Y" con calificaciones, tareas, etc. Aunque sea le mismo concepto "Cursos", son dos aproximaciones diferentes a esta forma de recoger una necesidad de negocio y unirle un equipo se le llama "Bounded Context" (explicado de una manera super reduccionista, porque hay otros detalles que hemos pasado por alto, como son el ciclo de vida para no bloquear BC entre equipos, etc pero me suele funcionar para explicar lo que es un BC).

- **🚪Microservicios:** **Es la unión de todos los elementos** (aplicaciones front/back, infraestructura, BC, etc) **necesarios para hacer funcionar/interactuar/comunicarse** con una aplicación o **parte del negocio de propósito específico**.

**Entity:** Son objetos que tienen una identidad propia , que aún cuando sus atributos cambios su identidad se mantiene y siguen siendo el mismo objeto, por lo general cuentan con un attributos de tipo ID.

**Value Objects:** Estos objetos describen algunas características de una cosa. Son objetos que describen cosas, no tienen identidad y si unos de sus atributos cambia, ya se considera como otro objeto, lo cual no ocurre con los *Entity*.

**Service:** Es una operación que se expone mediante una interfaz que no encapsula ningún estado tal como hacen los Entites y los Value Objects. En los Service se colocan aquellas operaciones que no encajan en una entidad o value object. El nombre de un Service describe una actividad y en el nombre se suele usar un verbo en lugar de un sustantivo.
Los parámetros de entrada y el resultado deben ser objetos del dominio.

**Módulo:** Son mecanismos de comunicación. Si tu modelo está contando una historia, los módulos son como los capítulos y las clases al interior de esos módulos, son como las páginas del capítulo. 
Si una clase depende de otra clase que está en otro módulo, y el módulo local no tiene un dependencia conceptual en el otro módulo, entonces , o la clase debería ser movida al otro paquete o los módulos por sí mismos deberían ser reconsiderados 

Un buen Service tiene tres características:

  1. La operación que realiza está relacionada a un concepto de dominio que no encaja de manera natural en un Entity o Value Object.
  2.  La interfaz es definida en términos de otros elementos del modelo de dominio
  3. La operación no conserva ningún estado

**Nota**: Los Service me recuerdan a las funciones Helpers.

Diferencias entre *Application Services* y *Domain Service*:

#### Domain Services:

El dominio es la razón de ser del sistema y nos referimos a él muchas veces como lógica de negocio, lógica de dominio, negocio. El dominio involucra lo que debe de hacer el negocio haya o no sistema de información

1. Purpose: Domain Services encapsulate and represent complex operations or behaviors that do not naturally fit within a single entity or value object in the domain model.
2. Domain-specific operations: They focus on the business rules and operations that are specific to the domain being modeled.
3. Statelessness: Domain Services are typically stateless, meaning they do not retain any internal state between method invocations.
4. Collaborative: They often collaborate with multiple domain objects or aggregates to accomplish their tasks.
5. Abstraction: Domain Services abstract away complex domain operations, making them more reusable and manageable.
6. Ubiquitous Language: Domain Services are named using the Ubiquitous Language of the domain, reflecting the business intent.
7. Examples: Some examples of Domain Services could be payment processors, inventory management, scheduling services, or authentication services.

Los servicios de domino representan una **agrupación de lógica de negocio que podremos reutilizar** desde múltiples Servicios de Aplicación. Vamos a poner un ejemplo para poder explicarnos mejor: 

Tenemos dos casos de uso en nuestra aplicación: Obtener un vídeo en base a su identificador y Modificar el título de un determinado vídeo. En ambos casos de uso, necesitaremos la lógica de negocio para: Ir al repositorio de vídeos a buscar un vídeo determinado en base a su identificador y lanzar una excepción de dominio tipo VideoNotFound en caso de no encontrar el vídeo. 

Importante destacar que quien lanza esta excepción, como comentamos en el vídeo, no es la implementación del repositorio. Retornar el vídeo en caso de encontrarlo Para evitar duplicar esta lógica de negocio en los 2 Servicios de Aplicación lo que solemos hacer es extraerla a un Servicio de Dominio que invocaremos desde ambos casos de uso. 

Es importante destacar que los servicios de dominio **en ningún caso publicarán los eventos de dominio** que se puedan producir ni gestinonarán transacciones. Eso se lo dejamos al Application Service que nos invoca para evitar duplicidades ya que es realmente él quién establece la “atomicidad” del caso de uso.

En la imagen siguiente vemos como tenemos el Domain Service que se encarga de implementar la lógica de negocio que determina si un cliente de un banco es elegible para un préstamo, dicho Domain Service para poder llevar a cabo su tarea interactúa con dos entidades diferente del dominio.

![[domain_service_example.png]]

En la imagen a continuación vemos como el Domain Service interactúa con ciertas entidades  e implementa reglas de negocio, cálculos, flujos de trabajo y decisiones lógicas

![[domain_business_behavior.png]]

En la imagen a continuación se expresa el hecho de que un Domain Service sólo debe hacer una sóla cosa, por ejemplo *LoanEligibilityCheck* sólo se encarga de checar de que el cliente sea elegible para un préstamo, mientras que *LoanApproval* sólo se encarga de aplicar las reglas y el flujo para realizar un préstamo. 

![[domain_service_cohesive.png]]

En la imagen siguiente vemos como los domain services pueden interactúar entre ellos, *ApplyLoan* verfica mediante *LoanElegibilityCheck* si el cliente es elegible para dicho préstamo, y si es así, se inicia el proceso del préstamo mediante *LoanApproval*

![[intercomunications_between_domain_services.png]]


**Two Way Mapping. Estrategías de mapeo, entre entidades y DTO o Modelos de Base de datos(Mapping between Boundaries):**

![[two_way_mapping.png]]

Each layer has its own model, which may have a structure that is completely different from the domain model.

The web layer maps the web model into the input model that is expected by the incoming ports. It also maps domain objects returned by the incoming ports back into the web model.

The persistence layer is responsible for a similar mapping between the domain model, which is used by the outgoing ports, and the persistence model.

Both layers map in two directions, hence the name “two-way” mapping.

Each layer has its own model and can modify it without affecting other layers (as long as the contents are unchanged). The web model can have a structure that allows for optimal presentation of the data. The domain model can have a structure that best allows for implementing the use cases. And the persistence model can have the structure needed by an OR-Mapper for persisting objects to a database.

This mapping strategy also leads to a clean domain model that is not dirtied by web or persistence concerns. It does not contain JSON or ORM mapping annotations. The Single Responsibility Principle is satisfied.

Another bonus of “two-way” mapping is that after the “No Mapping” strategy, it is conceptually the simplest mapping strategy. The mapping responsibilities are clear: the outer layers/adapters map into the model of the inner layers and back. The inner layers only know their own model and can concentrate on the domain logic instead of mapping.

Referencía: https://www.educative.io/courses/hexagonal-architecture-web-apps/the-two-way-mapping-strategy
#### Application Services:

1. Purpose: Application Services provide an interface or orchestration layer between the external world (e.g., user interfaces, API endpoints) and the domain model.
2. Coarse-grained operations: They are responsible for defining the high-level operations and use cases that the application supports.
3. Transactional boundaries: Application Services often define transactional boundaries and manage the persistence and retrieval of domain objects.
4. Client-specific operations: They handle input validation, security checks, session management, and mapping between the external representations (DTOs) and the domain model.
5. Stateful: Application Services can be stateful, as they may need to maintain contextual information for a specific user session or request.
6. Infrastructure concerns: They handle infrastructure-related concerns such as logging, caching, authentication, and authorization.
7. Examples: Some examples of Application Services could be user registration, order processing, report generation, or search functionality.


Los Applications Service no implementan ninguna lógica de negocio o del dominio, son más bien orquestadores, represantan un caso de uso, es como una tarea padre que se apoya en en subtareas (Domain Services y Domain objects) para llevar a cabo su encomienda. 

El application service cierra o comitea las transacciones a BD y emite los eventos de dominio que ha orquestado durante toda la operación, el aplication service.

Transforma la información de como viene del cliente hacía como la espera el dominio      DTO -> Entity y viceversa Entity -> DTO.

En la imagen siguiente vemos como el Application Service *CustomerPortafolio*  orquesta a tres entidades del dominio para llevar a cabo un caso de uso en particular

![[application_service_responsability.png]]

En la imagen a continuación vemos como un el application service *ApplyLoanAS* expone funcionalidad del domain service *ApplyLoan*

![[application_service_exposing_domain_service.png]]

En la imagen siguiente vemos como para el caso de uso Customer History información histórica del cliente tal como, sus datos, propuestas de reservaciones que se le han hecho, y confirmaciones de reservaciones que tiene. Para ellos tenemos el application service *CustomerHistoryService* que es la encargada de consolidar toda esta información y para ello se apoya en las clases repository *CustomerRepo*, *ProposalRepo* y *BookingConfirmationRepo* mediante las cuales obtiene la info de la BD, una vez recuperada la info la guarda en memoria e interactúa con ella mediante el value object *CustomerHistory* que aglutina y hace uso de las clases de dominio *Customer*, *Proposal* y *BookingConfirmation*

![[customer_history_application_services.png]]

Resumen de Application Services y Domain Services

While both Domain Services and Application Services contribute to the overall architecture of a DDD application, their responsibilities and focus differ. Domain Services deal with complex domain operations, whereas Application Services handle the interaction between the external world and the domain model, managing infrastructure concerns and high-level use cases.

**Example of Application Service:** Consider an e-commerce application that allows users to place orders. An Application Service in this context could be an OrderApplicationService. Its responsibilities might include:

1. Handling Order Placement: The OrderApplicationService receives a request to place an order from a user interface or an API endpoint. It validates the input, ensures the user is authenticated, and coordinates the necessary steps to place the order.
    
2. Transaction Management: The OrderApplicationService defines the transactional boundaries for the order placement process. It ensures that all necessary operations (such as updating the order status, deducting inventory, and generating payment transactions) are executed within a single transaction, ensuring data consistency.
    
3. Interacting with Infrastructure: The OrderApplicationService may communicate with external services or components such as payment gateways, inventory management systems, or shipping services to perform tasks related to the order.
    
4. Data Mapping: The OrderApplicationService maps the data received from the external world (e.g., DTOs) to the appropriate domain objects. It also handles the conversion of domain objects to the desired output format for the response.
    
5. Security and Authorization: The OrderApplicationService enforces security checks, ensuring that the user has the necessary permissions to place an order. It may also handle user session management and authentication.
    

**Example of Domain Service:** Continuing with the e-commerce domain, let's consider an example of a DiscountCalculator Domain Service. Its responsibilities might include:

1. Complex Discount Calculations: The DiscountCalculator Domain Service encapsulates the logic for calculating discounts based on various conditions. It might consider factors such as user loyalty, product categories, promotional campaigns, or order total.
    
2. Collaborating with Multiple Entities: The DiscountCalculator collaborates with multiple domain objects, such as the Order, User, and Product entities, to determine the applicable discounts. It might fetch additional information from these entities to make discount decisions.
    
3. Rule Enforcement: The Domain Service enforces business rules related to discounts, such as maximum discount limits, restrictions on combining certain discounts, or time-based promotions.
    
4. Reusability: The DiscountCalculator can be used across different parts of the application where discount calculations are needed, promoting code reuse and maintaining consistency in discount calculations.
    
5. Unit Testing: By isolating complex discount calculations in a separate Domain Service, it becomes easier to write focused unit tests for this logic, ensuring accuracy and verifying different discount scenarios.
    
6. Domain-specific Language: The DiscountCalculator is named using the domain-specific language, making it easier for domain experts and developers to communicate and understand the purpose of the service.
    

In summary, Application Services handle the orchestration, infrastructure concerns, and user interaction aspects of an application, while Domain Services encapsulate complex domain operations, collaborate with multiple entities, and abstract away domain-specific logic. These two types of services work together to implement the business logic in a domain-driven design application, each focusing on their specific responsibilities.

#### Infraestructure Service:

Es un servicio que interactúa con una fuente o recurso externo para llevar a cabo una tarea que no es parte del dominio principal. Define un contrato por medio del cual los objetos del dominio pueden interactúar con dichas fuentes o recursos externos. Aisla a los objetos del dominio de cualquier cambio que ocurra en los servicios externos

Ejemplos de recursos externos:

Sistemas para el manejo de Logs: Fluentd, Elasticsearch

Sistemas de Notificaciones: Email, SMS

Mecanismos de persistencia: Base de datos, File System

Apis Externas: Google maps, Salesforce API

Carácterísticas:

   No Implementan lógica de dominio: Proveen un servicio de infraestructura, no de negocio y no dependen de los objetos del dominio, más bien es alrevés, los objetos del dominio hacen uso de estos servicios.
   
   Tienen una sóla responsabilidad
   
   Brindan una interfaz standard 

En la imagen a continuación observamos como los servicios de infraestructura interactúan con sistemas externos

![[infraestructure_service_generl.png]]

A continuación vemos como los objetos del dominio interactúan con un servicio de infraestructura
![[infraestructure_service.png]]

En la imagen a continuación observamos como los objetos del dominio interactúan con un servicio de infraestructura especializado en el envío de mails
![[email_infraestructure_service.png]]

En la imagen a continuación tenemos un servicio de infraestructura *PaymentGateway* que expone las funcionalidades para hacer un cargo a la tarjeta de crédito, hacer un reembolso o obtener detalles de una transacción. También podemos ver que es quien se encarga de interactúar con diferentes proveedores de pago.

![[payment_gsteway_infraestructure_service.png]]

En la imagen a continuación vemos el diagrama de clases del servicio de infraestructura *PaymentGateway* que se encarga de interactúar con proveedores de pago externos, por ejemplo, los primeros dos métodos relativos al cargo de una tarjeta de crédito y la cancelación de un pago hacen uso y crean el objeto de dominio *PaymentGatewayTransaction*, mientras que el tercer método que obtiene el detalle de una transacción, hace uso y crea una instancia de la clase del dominio *PaymentGatewayTransactionDetails*

![[payment_gsteway_infraestructure_service_detail.png]]

**AGGREGATES:**

An AGGREGATE is a cluster of associated objects that we treat as a unit for the purpose of data changes. Each AGGREGATE has a root and a boundary. The boundary defines what is inside the AGGREGATE . The root is a single, specific ENTITY contained in the AGGREGATE.

The root is the only member of the AGGREGATE that outside objects are allowed to hold references to, although objects within the boundary may hold references to each other.       ENTITIES other than the root have local identity, but that identity needs to be distinguishable only within the AGGREGATE , because no outside object can ever see it out of the context of the root ENTITY .

**Mapa de Navegación del DDD:**

![[ddd_navigation_map.png]]



**FACTORY:** Las clases fábricas juegan un rol importante en la creación de objetos complejos como los aggregates.

**EVENTOS DE DOMINIO (Domain Events):**

Un evento de dominio es un mensaje que informa a otras partes dentro del mismo bounded context que algo de importancia ha ocurrido. Indican un cambio de estado al interior del bounded context, los consumidores de estos eventos responden ejecutando cierta lógica de negocio al interior del mismo bounded context.

Identificando eventos de dominio durante la conversación

![[identificacion_eventos_dominio.png]]

Convención de nombrado de eventos de dominio

![[convenio_nombres_domain_events.png]]

En la imagen a continuación observamos como en el application service, *LoanApply* (Caso de Uso) se dispara el evento *Application Received*, en el domain service *ProcessLoanApp*
se disparan los eventos *Application Rejected*, *Application Approved* , mientras que en el aggregate *Account* se dispara el evento *Loan Account Created*

![[eventos_dominio_personal_loans.png]]

**Eventos de integración:**

Un evento de integración, a diferencia del de dominio, es un mensaje que informa a otras partes fuera del  bounded context donde se generó el evento que algo de importancia ha ocurrido. En este caso el evento se genera en un bounded context y se proceso en otro.

![[eventos_integracion.png]]

Ejemplo de un evento de integración:

```
{
  "data": {
    "id": "event id",
    "type": "domain_event_name", /* codelytv.video.1.event.video.published */
    "occurred_on": "date event has occurred on", 
    "attributes": {
      "id": "aggregate id",
      "some_parameter": "some value"
    },
    "meta": {
      "some_key": "some value",
      "host": "machine hostname"
    }
  }
}
```

```
{
    "data": {
        "id": "064899d2-b981-4f5-81b1-f3b4e4115d6f",
        "type": "codelytv.video.video.event.1.video.published",
        "ocurred_on": "2019-02-27T11:00:00+00:00",
        "attributes": {
            "id": "6b2ae936-3c87-4c84-815c-9f826b87a08c",
            "type": "screencast",
            "title": "DDD en 20 minutos",
            "url": "https://www.youtube.com/watch?v=dH5aSQLXtKg",
            "course_id": "eb65a3d2-9abb-423d-ac7d-0342e4ba6f45"
        },
        "meta" : {
            "host": "205.134.138.99",
            "correlation_id": "1f253d28-2d9e-45e9-9c2b-6cde103910"
        }
    }
}
```

**POLICY:** 

A policy, also known as a strategy, is a pattern that encapsulates part of the problem
domain in a block of code. For those familiar with the Strategy pattern (Gang of Four),
the term algorithm can be used to describe that encapsulated block of code. **The main
characteristic of a policy is that it performs some action or processing on the data
provided**. Policies are intentionally kept separate from entities and value objects to avoid
coupling. This decoupling provides the well-known benefit of evolving one part without
direct impact or side-effects on the other.

En resumen, las *Policies*  son acciones que actúan sobre nuestras entidades de dominio, a continuación algunos ejemplos de policies en un e-commerce:

-   DiscountPolicy: Defines rules for applying discounts to products based on various criteria such as order total, customer loyalty, or promotional campaigns.

```
// domain/policies/ComprehensiveDiscountPolicy.java
package domain.policies;

import domain.entities.Order;
import domain.entities.Product;
import domain.entities.PromotionalCampaign;

import java.util.List;

public class DiscountPolicy implements DiscountPolicy {
    private final double percentage;
    private final double loyaltyDiscount;
    private final double productThresholdDiscount;
    private final double amountThresholdDiscount;
    private final double productThreshold;
    private final double amountThreshold;

    public ComprehensiveDiscountPolicy(double percentage, double loyaltyDiscount, double productThresholdDiscount, double amountThresholdDiscount, double productThreshold, double amountThreshold) {
        this.percentage = percentage;
        this.loyaltyDiscount = loyaltyDiscount;
        this.productThresholdDiscount = productThresholdDiscount;
        this.amountThresholdDiscount = amountThresholdDiscount;
        this.productThreshold = productThreshold;
        this.amountThreshold = amountThreshold;
    }

    @Override
    public void applyDiscount(Order order) {
        double discount = order.getTotalAmount() * percentage / 100;

        // Check for loyalty discount
        if (order.getCustomer().isLoyal()) {
            discount += order.getTotalAmount() * loyaltyDiscount / 100;
        }

        // Check for product threshold discount
        if (order.getProducts().size() >= productThreshold) {
            discount += order.getTotalAmount() * productThresholdDiscount / 100;
        }

        // Check for amount threshold discount
        if (order.getTotalAmount() >= amountThreshold) {
            discount += order.getTotalAmount() * amountThresholdDiscount / 100;
        }

        // Apply promotional campaigns
        List<PromotionalCampaign> campaigns = order.getCustomer().getCampaigns();
        for (PromotionalCampaign campaign : campaigns) {
            discount += campaign.getDiscount();
        }

        order.setDiscount(discount);
    }
}

```

-   PaymentPolicy: Enforces rules related to payment processing, including validation of payment methods, fraud detection, and handling of refunds or cancellations.


-   ShippingPolicy: Specifies rules for calculating shipping costs, selecting shipping carriers, and managing delivery options based on factors like destination, package weight, or customer preferences.

```
// domain/entities/ShippingRequest.java
package domain.entities;

public class ShippingRequest {
    private String destination;
    private double packageWeight;
    private String customerPreference;

    // Constructor, getters, and setters

    public ShippingRequest(String destination, double packageWeight, String customerPreference) {
        this.destination = destination;
        this.packageWeight = packageWeight;
        this.customerPreference = customerPreference;
    }

    public String getDestination() {
        return destination;
    }

    public void setDestination(String destination) {
        this.destination = destination;
    }

    public double getPackageWeight() {
        return packageWeight;
    }

    public void setPackageWeight(double packageWeight) {
        this.packageWeight = packageWeight;
    }

    public String getCustomerPreference() {
        return customerPreference;
    }

    public void setCustomerPreference(String customerPreference) {
        this.customerPreference = customerPreference;
    }
}

```

```
// domain/policies/DefaultShippingCostPolicy.java
package domain.policies;

import domain.entities.ShippingRequest;

public class DefaultShippingCostPolicy implements ShippingCostPolicy {
    @Override
    public double calculateShippingCost(ShippingRequest request) {
        double baseCost = 5.0;
        double weightFactor = request.getPackageWeight() * 0.5;
        double destinationFactor = request.getDestination().equalsIgnoreCase("international") ? 15.0 : 0.0;
        return baseCost + weightFactor + destinationFactor;
    }
}
```

```
// domain/policies/DefaultShippingCarrierPolicy.java
package domain.policies;

import domain.entities.ShippingRequest;

public class DefaultShippingCarrierPolicy implements ShippingCarrierPolicy {
    @Override
    public String selectShippingCarrier(ShippingRequest request) {
        if (request.getPackageWeight() > 10) {
            return "CarrierA";
        } else if (request.getDestination().equalsIgnoreCase("international")) {
            return "CarrierB";
        } else {
            return "CarrierC";
        }
    }
}
```


```
// domain/services/ShippingService.java
package domain.services;

import domain.entities.ShippingRequest;
import domain.entities.ShippingOptions;
import domain.policies.ShippingCostPolicy;
import domain.policies.ShippingCarrierPolicy;
import domain.policies.DeliveryOptionsPolicy;

public class ShippingService {
    private final ShippingCostPolicy shippingCostPolicy;
    private final ShippingCarrierPolicy shippingCarrierPolicy;
    private final DeliveryOptionsPolicy deliveryOptionsPolicy;

    public ShippingService(ShippingCostPolicy shippingCostPolicy, ShippingCarrierPolicy shippingCarrierPolicy, DeliveryOptionsPolicy deliveryOptionsPolicy) {
        this.shippingCostPolicy = shippingCostPolicy;
        this.shippingCarrierPolicy = shippingCarrierPolicy;
        this.deliveryOptionsPolicy = deliveryOptionsPolicy;
    }

    public double processShippingCost(ShippingRequest request) {
        return shippingCostPolicy.calculateShippingCost(request);
    }

    public String processShippingCarrier(ShippingRequest request) {
        return shippingCarrierPolicy.selectShippingCarrier(request);
    }

    public ShippingOptions processDeliveryOptions(ShippingRequest request) {
        return deliveryOptionsPolicy.manageDeliveryOptions(request);
    }
}

```

-   ReturnPolicy: Defines rules and procedures for handling product returns, including conditions for returns, refund eligibility, and restocking fees.

```
// domain/policies/DefaultRefundPolicy.java
package domain.policies;

import domain.entities.ReturnRequest;
import domain.entities.RefundResult;

public class DefaultRefundPolicy implements RefundPolicy {

    @Override
    public RefundResult processRefund(ReturnRequest request) {
        // Basic refund processing logic
        double refundAmount = request.getPurchasePrice() * request.getQuantity();
        return new RefundResult(true, refundAmount, "Refund processed successfully.");
    }
}
```


```
// domain/policies/DefaultRestockingFeePolicy.java
package domain.policies;

import domain.entities.ReturnRequest;
import domain.entities.RestockingFeeResult;

public class DefaultRestockingFeePolicy implements RestockingFeePolicy {

    @Override
    public RestockingFeeResult calculateRestockingFee(ReturnRequest request) {
        // Basic restocking fee calculation logic (e.g., 10% of the purchase price)
        double restockingFee = request.getPurchasePrice() * request.getQuantity() * 0.1;
        return new RestockingFeeResult(restockingFee, "Restocking fee calculated.");
    }
}
```

-   TaxPolicy: Defines rules and calculations for applying taxes to products based on jurisdictional tax rates and regulations.

```
// domain/policies/DefaultTaxPolicy.java
package domain.policies;

import domain.entities.Product;
import domain.entities.TaxResult;

import java.util.HashMap;
import java.util.Map;

public class DefaultTaxPolicy implements TaxPolicy {

    private static final Map<String, Double> TAX_RATES;

    static {
        TAX_RATES = new HashMap<>();
        TAX_RATES.put("CA", 0.075); // California
        TAX_RATES.put("NY", 0.04);  // New York
        TAX_RATES.put("TX", 0.065); // Texas
        // Add more jurisdictions and their respective tax rates
    }

    @Override
    public TaxResult calculateTax(Product product, String jurisdiction) {
        double taxRate = TAX_RATES.getOrDefault(jurisdiction, 0.0);
        double taxAmount = product.getPrice() * taxRate;
        return new TaxResult(taxAmount, "Tax calculated successfully for jurisdiction: " + jurisdiction);
    }
}

```

-   PromotionPolicy: Specifies rules for applying promotional offers, such as percentage discounts, buy-one-get-one-free, or free shipping.

```
// PromotionPolicy.java
public interface PromotionPolicy {
    double applyDiscount(double originalPrice);
}

// PercentageDiscountPromotion.java
public class PercentageDiscountPromotion implements PromotionPolicy {
    private double discountPercentage;

    public PercentageDiscountPromotion(double discountPercentage) {
        this.discountPercentage = discountPercentage;
    }

    @Override
    public double applyDiscount(double originalPrice) {
        double discountAmount = originalPrice * (discountPercentage / 100.0);
        return originalPrice - discountAmount;
    }
}
```

-   InventoryPolicy: Enforces rules for managing product inventory, including stock replenishment, backorder handling, and inventory tracking.

-   FraudDetectionPolicy: Implements rules and algorithms for detecting and preventing fraudulent activities during the checkout process.

-   CustomerCreditPolicy: Defines rules for managing customer credit limits, credit checks, and payment terms for certain customers.



**Example of Policy in Telecomunication business where internet speed needs to be reduce for a client under certain circunstances:**

The interaction between a policy and an entity can be illustrated using the example of a "Data Usage Policy" from our conversation history. Imagine an entity called "Customer" with attributes like data usage, account status, and plan details. A policy like "ThrottleSpeedPolicy" could act on the "Customer" entity by:

1. Receiving the "Customer" entity as input: The applyPolicy method of "ThrottleSpeedPolicy" takes a "Customer" object as a parameter.

2. Checking data usage: The policy accesses the customer's data usage attribute.

3. Applying throttling logic: If the data usage exceeds the policy's threshold, the policy executes the logic to reduce the customer's internet speed.

4. Triggering side effects: The policy may update the customer's account status or log the throttling action.

In this scenario, the policy encapsulates the specific logic for handling data usage, while the "Customer" entity remains agnostic of these details. This separation makes the code more modular, allowing for easier changes and additions of new policies without affecting the core entity structure.

**Example of Policy on Finance business to consider a Loan Approvement**:

The interaction between a policy and an entity can be illustrated using the example of a "Loan Approval Policy" in a finance institution. Imagine an entity called "LoanApplication" with attributes like creditScore, debtToIncomeRatio, loanAmount, and applicationStatus. A policy like "HighRiskLoanApprovalPolicy" could act on the "LoanApplication" entity by:

1. Receiving the "LoanApplication" entity as input: The approveLoan method of "HighRiskLoanApprovalPolicy" takes a "LoanApplication" object as a parameter.

2. Checking application attributes: The policy accesses the application's creditScore and debtToIncomeRatio attributes.

3. Applying approval logic: The policy compares the creditScore and debtToIncomeRatio with its predefined thresholds (minimumCreditScore and maximumDebtToIncomeRatio). If the application meets the criteria, the policy approves the loan; otherwise, it rejects the application.

4. Triggering side effects: The policy might update the applicationStatus of the "LoanApplication" entity, generate a notification to the applicant, or initiate further processing steps.

In this scenario, the policy encapsulates the specific logic for evaluating a high-risk loan application, while the "LoanApplication" entity remains unaware of these evaluation details. This separation allows for:

*Modularity:* The code becomes more modular, making it easier to understand, modify, and maintain.

*Flexibility:* New policies, such as "MediumRiskLoanApprovalPolicy" or "LowRiskLoanApprovalPolicy," can be added without altering the "LoanApplication" entity.

*Adaptability:* Existing policies can be easily adjusted to accommodate changes in market conditions or regulations. This approach ensures that the core entity structure remains stable while allowing for flexibility in implementing various business rules and decision-making processes through policies.

**Example of policy in Healthcare business to make appoiments with a doctor:**

The interaction between a policy and an entity can be illustrated using the example of an "Appointment Scheduling Policy" in a healthcare business. Imagine an entity called "AppointmentRequest" with attributes like patientId, doctorId, requestedTimeSlot, reasonForVisit, and appointmentStatus. A policy like "TimeSlotAvailabilityPolicy" could act on the "AppointmentRequest" entity by:

1. Receiving the "AppointmentRequest" entity as input: The checkAvailability method of "TimeSlotAvailabilityPolicy" takes an "AppointmentRequest" object as a parameter.

2. Checking request attributes: The policy accesses the doctorId and requestedTimeSlot attributes from the "AppointmentRequest".

3. Applying availability logic: The policy verifies if the requested doctor is available during the specified time slot by checking the doctor's schedule or calendar. If the slot is available, the policy marks the request as valid; otherwise, it flags the request as unavailable.

4. Triggering side effects: Based on the availability check, the policy may update the appointmentStatus of the "AppointmentRequest", send a confirmation or rejection notification to the patient, or suggest alternative available time slots.

In this scenario, the policy encapsulates the specific logic for managing the availability of time slots, while the "AppointmentRequest" entity remains independent of these scheduling details. This separation provides several benefits:

*Modularity:* The code is structured in a modular way, making it simpler to comprehend, modify, and maintain.

*Flexibility:* New scheduling policies, like "EmergencyAppointmentPolicy" or "RecurringAppointmentPolicy," can be introduced without requiring changes to the "AppointmentRequest" entity.

*Adaptability:* Existing policies, such as "TimeSlotAvailabilityPolicy," can be easily modified to accommodate updates in scheduling rules, doctor availability, or clinic operating hours.

This approach helps to ensure that the core entity structure remains stable and focused on its fundamental data, while allowing for various scheduling rules and decision-making processes to be implemented through different policies.

**Example of log entry analysis in security business:**

The interaction between a policy and an entity can be illustrated using the example of a "Log Parsing Policy" in a system that processes log data. Imagine an entity called "LogEntry" with attributes like timestamp, sourceIP, eventID, and rawData. A policy like "SecurityEventParsingPolicy" could act on the "LogEntry" entity by:

1. Receiving the "LogEntry" entity as input: The parseLog method of "SecurityEventParsingPolicy" takes a "LogEntry" object as a parameter.

2. Checking LogEntry attributes: The policy accesses the entity's eventID and rawData attributes.

3. Applying parsing logic: Based on the eventID, the policy selects a specific parsing algorithm to extract meaningful information from the rawData. For instance, if the eventID corresponds to a security event, the policy applies rules to identify potential threats, user login attempts, or unauthorized access patterns.

4. Triggering side effects: The policy could create new entities based on the parsed data, such as "SecurityAlert," "UserSession," or "AccessAttempt". It might also update the "LogEntry" with parsed information or trigger notifications for critical security events.

In this scenario, the policy encapsulates the specific logic for parsing log entries based on different event types, while the "LogEntry" entity itself remains agnostic about the parsing details. This separation offers several advantages:

Modularity: The code becomes more organized and easier to understand, modify, and maintain.

Flexibility: New parsing policies, such as "PerformanceEventParsingPolicy" or "NetworkTrafficParsingPolicy," can be easily added without modifying the "LogEntry" entity.

Adaptability: Existing policies, like "SecurityEventParsingPolicy," can be updated to accommodate new log formats, security rules, or event types without affecting the core entity structure.

This approach ensures that the core entity structure remains stable and focused on its primary data, while allowing diverse parsing rules and data processing actions to be implemented through different policies. This is similar to the EventParser domain service and its implementations in the sources, which are used to parse raw log data into Event objects based on specific algorithms1234. The choice between different parsing policies can be determined by factors like performance and customization requirements1. By using a policy-based approach, the system can easily adapt to new log formats or event types without modifying the core logic of the LogEntry entity.

**Example of Discount policy in ecommerce buisiness:**

The interaction between a policy and an entity can be illustrated using the example of a "Discount Policy" in an e-commerce business. Imagine an entity called "Order" with attributes like cartItems, totalPrice, customerID, and orderStatus. A policy like "BulkDiscountPolicy" could act on the "Order" entity by:

1. Receiving the "Order" entity as input: The applyDiscount method of "BulkDiscountPolicy" takes an "Order" object as a parameter.

2.  Checking order attributes: The policy accesses the cartItems and totalPrice attributes of the "Order" entity.

3. Applying discount logic: The policy checks if the number of items in cartItems or the totalPrice exceeds a predefined threshold. If the criteria are met, the policy calculates the discount amount and applies it to the order; otherwise, no discount is applied.

4. Triggering side effects: The policy may update the totalPrice of the "Order", add a discount description to the order details, or trigger a notification to the customer about the applied discount.

In this scenario, the policy encapsulates the specific logic for determining and applying bulk discounts, while the "Order" entity remains unaware of these discount calculation details. This separation allows for:

*Modularity:* The code becomes more structured, making it easier to understand, modify, and maintain.

*Flexibility:* New discount policies, like "HolidayDiscountPolicy" or "LoyaltyDiscountPolicy," can be added without altering the "Order" entity.

*Adaptability:* Existing policies, such as "BulkDiscountPolicy," can be adjusted to reflect changes in pricing strategies, promotional offers, or marketing campaigns without affecting the core entity.

This approach ensures that the core entity structure remains stable while allowing for various discount rules and promotional mechanisms to be implemented through different policies. This is analogous to how policies and specifications are used in the sources to manage business rules and constraints in a modular and adaptable way. Policies encapsulate specific algorithms or actions, while specifications define criteria for validating objects or data. By using a policy-based approach, the e-commerce system can easily introduce new discount types or modify existing ones without requiring changes to the fundamental structure of the Order entity, thus promoting flexibility and maintainability in the system.

**SPECIFICATIONS:** 

A SPECIFICATION states a constraint on the state of another object, which may
or may not be present. It has multiple uses, but one that conveys the
most basic concept is that a SPECIFICATION can test any object to see
if it satisfies the specified criteria.

A SPECIFICATION is a predicate that determines if an object does or does not satisfy some criteria.

Specifications are like conditions or predicates used to ensure
the properties of an object. However, what characterizes a specification is its care to
encapsulate those predicates in a more expressive way than mere logical operators.
Once encapsulated, those specifications can be reused and even combined to express
the problem domain better.

En resumen, las especificaciones verifican que las propiedades o atributos de nuestras entidades cumplan con ciertos criterios o condiciones, a continuación algunos ejemplos de especificaciones en un e-commerce:

-   PriceRangeSpecification: Filters products based on their price range, allowing customers to search for products within specific price brackets.

-   CategorySpecification: Specifies criteria for selecting products based on their assigned categories, enabling customers to browse or filter products by category.

-   StockAvailabilitySpecification: Determines if a product is currently in stock or out of stock, enabling customers to view only available products.

-   RatingSpecification: Filters products based on customer ratings or reviews, allowing customers to find highly rated products.

-   BrandSpecification: Filters products based on their brand, allowing customers to search for or browse products from specific brands.

-   SizeSpecification: Specifies criteria for selecting products based on size dimensions, enabling customers to find products that fit their requirements.

-   ColorSpecification: Filters products based on their color, allowing customers to search for or browse products of specific colors.

-   AvailabilitySpecification: Determines if a product is currently available for purchase, considering factors such as stock quantity, pre-orders, or future availability dates.

-   CompatibilitySpecification: Specifies criteria for selecting products that are compatible with certain devices, systems, or accessories.


El término especificación puede resultar algo confuso, a continuación algunas otras formas en la que pudiéramos referirnos a una especificación:

1.  Criteria: Specifications define criteria or conditions that an object or set of objects must satisfy.
2.  Predicates: Specifications can be seen as predicates that determine if an object meets certain requirements or conditions.
3.  Filters: Specifications can be used as filters to select or filter objects based on specific criteria.
4.  Rules: Specifications represent rules or requirements that an object must adhere to.

5.  Constraints: Specifications impose constraints or limitations on objects, defining what is permissible or valid.

![[specification_pattern_example.png]]

Referencias que hablan del patrón Specification:

https://franiglesias.github.io/patron-specification-del-dominio-a-la-infraestructura-1/

https://franiglesias.github.io/patron-specification-del-dominio-a-la-infraestructura-3/

Libro Domain-Driven Design de Evans Eric en el capítulo 9, página 227 

Libro  Designing Hexagonal Architecture with Java de Davi Vieira
#### Bounded Countext Integration Patterns:

![[shared_kernel_pattern.png]]

![[anti_corruption_pattern_layer.png]]


Business Logic:

![[domain_business_logic.png]]

#### Hexagonal Architecture:

![[Domain Driven Design (DDD)/images/hexagonal_architecture.png]]


A continuación el Diagrama de interacción de una arquitectura hexagonal
![[hexagonal_architecture_diagram.png]]

![[boundaries_and_dependencies_hexagonal_architecture.png]]

Referencia: https://www.educative.io/courses/hexagonal-architecture-web-apps/boundaries-and-dependencies

**Input Adapter:** Son clases que actúan como los puntos de entrada de actores externos a nuestra aplicación (Ejemp: Controllers). Por lo general hacen uso o tienen una instancia de un Input Port (Caso de uso) y residen en la capa de infraestructura.

**Output Adapter:** Por lo general son clases que se comunican e interactúan con proveedores o actores externos a nuestra aplicación como Base de Datos Relacionales y no Relacionales, Messages Queues, Bases de datos en Memoria, otras aplicaciones. Estas clases residen en la capa de infraestructura.

**Input Port:** Son representados como interfaces y define las funcionalidades (casos de usos) o acciones que expone nuestro sistema al exterior y con las que se puede interactúar. Viven en la capa de aplicación

**Output Port:** Son  interfaces que definen las funcionalidades o acciones que un proveedor o actor externo (BD, Message Queue, Apps)  tiene que proporcionar a nuestra aplicación para que podamos llevar a cabo con éxito  los requerimientos o casos de usos representados por los *input ports*. Viven en la capa de aplicación

**Application Service**: Implementa la **lógica relativa a los casos de usos** (input ports) y para ello se apoyan en lógica de negocio de los Domain Entity ó Domain Service. Vive en la capa de aplicación.

**Domain Service:** Son clases de la capa de dominio que contiene lógica de negocio que no encaja en un Domain Entity o Aggregate en particular. Vive en la capa de dominio. Ejemplo de esto sería la lógica de negocio relativa al cálculo de impuesto y costos de envío en un ecommerce, la lógica de conversión entre monedas, lógica de negocio relativa a reportería, procesamiento de archivos, etc.

### Testing en la Arquitectura Hexagonal:

- **Test Unitario**: Testean el caso de uso (1 test por caso de uso) desde el servicio de aplicación hasta las interfaces, no incluirá por tanto las implementaciones de infraestructura
- **Test de Integración**: Testean la interacción (integración) con la implementación de la infraestructura (Ej. repositorio en MySQL)
- **Test de Aceptación**: Testea el flujo complejo desde el protocolo de comunicación usado por los usuarios


![[alcances_tipo_test_arquitectura_hexagonal.png]]

![[CQRS_codely_1.png]]

**Pirámide de Test:**

En el caso de los **tests de aceptación** nos vamos a encontrar con escenarios en los que el **tiempo de ejecución** es mucho más **elevado** 🐢 no sólo porque cubren el flujo completo de la aplicación, sino porque además van a verse limitados por la interacción con la infraestructura externa, cuya respuesta podría ser incluso asíncrona (con lo que tendríamos que esperar a que llegara en algún momento).

Por este motivo, tener un elevado número de estos tests haría que el tiempo total aumentara muchísimo. Por otro lado, el hecho de cubrir el flujo completo lleva a que la cobertura que ofrecen es mucho mayor que el resto de tests (lo que los hace candidatos a ser los primeros a implementar cuando nos topamos con un código que no tiene ningún test)

En el lado opuesto encontraremos los **tests unitarios**, que representan la base de nuestra pirámide. Precisamente por abarcar únicamente un caso de uso y mockear la infraestructura asociada, la **cobertura** que ofrecen es **menor** pero van a ejecutarse muy **rápidos**, por lo que podremos tener un número mayor de estos (una suite por cada caso de uso)

En el caso de los **tests de integración** la política por la que nosotros apostamos es la de tener uno por cada pieza de infraestructura que conecte a nuestra aplicación (salvo controladores)

![[piramide_test.png]]

Test Double:


![[test_double.png]]

**Fake:**

We can group in the Fake category whatever data, object, or implementation does not correspond to something we can find in a production environment. So regardless of a specific technique we might use, a Fake is something we use to pretend we behave like in the actual application. **It is usually just a copy of a class or a module with pre-computed responses**.

Typically, we can refer to a Fake as a copy or clone of a class object with limited functionalities. For example, let’s say we have a _UserRepository_ class implementing an interface:

![[test_double_fake.png]]


We might need our repository to return a fake value. In this case, a Fake will provide a custom response, for example, a static or in-memory value instead of the actual computation.

En la imagen anterior la clase *UserRepositoryFake* crea un Map para almacenar en memoria los usuarios. Estas clases Fake agilizan los procesos de prueba ya que al almacenar los datos en memoria no es necesario conectarse a una base de datos real.

**Fakes** are objects that have working implementations. A fake object implements the same interface as a real object but takes shortcuts to improve performance. Fakes are generally used when we need to test something that depends on an external service or API, and we don’t want to make actual calls to that service.
#### Examples

An in-memory database is a fake because it implements the same interface as a real database but doesn’t use disk storage. It makes it much faster than a real database, but it also means that the data is only persisted in memory and will be lost when the application restarts.

1. **Fake File System:**
    
    - Instead of interacting with the actual file system, a fake file system operates entirely in memory, allowing tests to create, read, update, and delete files without affecting the real file system. This speeds up tests and makes them more predictable.
2. **Fake Email Service:**
    
    - Rather than sending real emails, a fake email service captures emails generated by the system under test and stores them in memory or logs them for later inspection. This allows tests to verify that the correct emails are being generated without actually sending them.
3. **Fake Time Source:**
    
    - A fake time source provides a controllable and predictable time for tests. Instead of using the system clock, tests can use a fake time source that can be manipulated to simulate different points in time, such as past, present, or future.
4. **Fake Network Socket:**
    
    - Instead of making actual network connections, a fake network socket intercepts network requests made by the system under test and returns predefined responses or emulates network behavior. This allows tests to run without relying on external services or affecting real network resources.
5. **Fake Logging Service:**
    
    - Rather than writing logs to disk or a centralized logging service, a fake logging service captures log messages generated by the system under test and stores them in memory or provides methods for retrieving and inspecting logged messages during tests.
6. **Fake Random Number Generator:**
    
    - Instead of using the system's random number generator, a fake random number generator produces deterministic or predefined sequences of random numbers. This ensures that tests are reproducible and do not rely on unpredictable randomness.
7. **Fake Configuration Source:**
    
    - A fake configuration source provides a controlled environment for tests by supplying predefined configuration values or allowing tests to specify configuration settings without modifying the actual configuration files or sources.
8. **Fake External API Client:**
    
    - Instead of making actual requests to external APIs, a fake external API client intercepts API requests made by the system under test and returns predefined responses or simulates the behavior of the external API. This allows tests to run independently of external dependencies.

By using these fake objects in testing, developers can isolate code, improve test performance and predictability, and reduce dependencies on external systems or resources, ultimately leading to more robust and maintainable tests.

**Mock (suplantar, imitar):**

We refer to a Mock as an object representing reality, although with limited functionalities. Furthermore, before starting a test, we set expectations on a Mock and instruct it to be deterministic when something happens. This way, we can enumerate all the different states we run into during a specific flow of an application and build a series of tests.

We can think of a Mock as a puppet or a marionette we can manipulate to behave the way we need under certain conditions.

We can mock a [class or an interface](https://www.baeldung.com/cs/interfaces-vs-base-classes). **No actual implementation of the mock will be called. It does not even matter if a mock interface is not implemented yet.** **Notice that Mock class properties will return a default value**. For example, for a string or a list, we will get null or false for a boolean.

Let’s make an example of mock usage. Suppose we have the _AuthenticationService_. This service depends on the _UserRepository_ using [Dependency Inversion](https://www.baeldung.com/cs/dip). Let’s see how we can mock the repository:

![[mock_example_1.png]]

Mocking will go by default through the hierarchy of dependency injection of objects. If not otherwise specified, we’ll get a mock instance of the _UserReposiory_ and a database connection mock. Notice that for the _findUserByName(),_ the return method will default to an empty _User,_ although we can add our custom response.

For Unit Tests and isolating different _units_ of work of a class, mocking saves us time in creating a database connection. We can have an interface mock without even having an actual implementation. Therefore, we can assert that our business logic works regardless of the database implementation.

**Finally, another relevant feature of a Mock is the possibility of verifying if a required interaction happens.**

Let’s put this all together in a diagram:

![[mock_example_2.png]]

This flow describes how the service works regardless of the implementation. This should cover all possible cases and will convert to specific tests. If the logic changes, we also expect our test to fail accordingly.

*Los Mock son muy útiles para simular  como nuestra aplicación responde ante los diferentes resultados que nos regresa un componente en particular.*

Mock testing is a testing technique that is used in software development to simulate the behavior of components that a software module depends on.

Let's say we have a function that sends an email to a user when they register on a website. In our unit test for this function, we want to ensure that the email is sent correctly without actually sending an email every time we run the test.

Instead, we can use a mock email service that replicates sending emails. It helps us to check if our program is working correctly or not!

1. **Mocking Database Access:**
    
    - Suppose you have a class `UserRepository` responsible for interacting with the database to perform CRUD operations on user data. In your unit tests for another class that depends on `UserRepository`, you can mock `UserRepository` to simulate database interactions without actually hitting the database:

```
@Test
public void testUserCreation() {
    // Create a mock of UserRepository
    UserRepository userRepositoryMock = mock(UserRepository.class);
    
    // Configure the mock to return a specific user when createUser() is called
    when(userRepositoryMock.createUser(any(User.class))).thenReturn(new User("John"));
    
    // Pass the mock to the class under test
    UserManager userManager = new UserManager(userRepositoryMock);
    
    // Call the method being tested
    User createdUser = userManager.createUser("John");
    
    // Verify that the UserRepository method was called with the expected argument
    verify(userRepositoryMock).createUser(new User("John"));
    
    // Additional assertions based on the behavior of the class under test
    assertEquals("John", createdUser.getName());
}
```
    
2. **Mocking External Services:**
    
    - Consider a class `PaymentProcessor` that interacts with a third-party payment gateway to process payments. In your unit tests for `PaymentProcessor`, you can mock the behavior of the payment gateway to test different scenarios without relying on the actual service:

```
def test_process_payment_success(self):
    # Create a mock of the PaymentGateway
    payment_gateway_mock = MagicMock(spec=PaymentGateway)
    
    # Configure the mock to simulate a successful payment
    payment_gateway_mock.process_payment.return_value = True
    
    # Pass the mock to the PaymentProcessor
    payment_processor = PaymentProcessor(payment_gateway_mock)
    
    # Call the method being tested
    result = payment_processor.process_payment(100)
    
    # Assert that the payment was successful
    self.assertTrue(result)
    
    # Verify that the PaymentGateway method was called with the expected argument
    payment_gateway_mock.process_payment.assert_called_once_with(100)
```
    
3. **Mocking HTTP Requests:**
    
    - Suppose you have a class `WeatherService` that fetches weather data from a remote API using HTTP requests. You can mock the HTTP client to simulate responses from the API without actually making network requests:
    
```
test('fetchWeatherData returns expected data', () => {
    // Mock the HTTP client
    const httpClientMock = jest.fn();
    httpClientMock.mockResolvedValue({ temperature: 25, condition: 'Sunny' });
    
    // Pass the mock to the WeatherService
    const weatherService = new WeatherService(httpClientMock);
    
    // Call the method being tested
    return weatherService.fetchWeatherData('New York')
        .then(data => {
            // Assert that the data returned matches the expected values
            expect(data.temperature).toBe(25);
            expect(data.condition).toBe('Sunny');
            
            // Verify that the HTTP client was called with the expected arguments
            expect(httpClientMock).toHaveBeenCalledWith('https://api.weather.com/?location=New York');
        });
});
```

**Stub:**

A Stub is a lightweight version of a Mock. It might have the structure of a Mock. **However, it cannot record interactions or return multiple values**. Therefore, we should use a Stub when we need a fake object but without the flexibility of a Mock.

For example, suppose we build an application with multiple modules. However, a module is not ready yet. We might want to use a simplified version that temporarily provides canned responses. Let’s see how we could stub an _AuthenticationService:_

![[stub_example_1.png]]

We see we return a default _User_ whenever we try to authenticate. This will help us to go through our application flow until our actual service is ready. This can be applied in testing or as a temporary replacement while building a module.

Notice we can describe a Stub as a specific use case of a Mock. Specifically, when it systematically returns a default, we don’t need to verify interactions. Notice also this approach is similar to faking a repository, although we can usually stub an interface.

Básicamente los Stub se enfocan en probar la comunicación con otros componentes, por tal razón sólo se enfocan en regresar un resultado fijo.

Examples:

**Stubbing Database Access:** Suppose you have a class `UserService` that retrieves user information from a database. You can stub the database access to return predefined user data without actually querying the database:

```
describe 'UserService' do
  let(:user_repository_stub) { double('UserRepository') }
  let(:user_service) { UserService.new(user_repository_stub) }

  it 'returns user information' do
    # Stub the method call to return predefined user data
    allow(user_repository_stub).to receive(:get_user).with('john_doe').and_return({ id: 1, name: 'John Doe' })

    # Call the method being tested
    user_info = user_service.get_user_info('john_doe')

    # Assert that the user information matches the expected data
    expect(user_info).to eq({ id: 1, name: 'John Doe' })
  end
end
```

**Stubbing External Service Calls:** Consider a class `PaymentProcessor` that interacts with an external payment gateway. You can stub the payment gateway to simulate successful or failed payment responses:

```
@Test
public void testProcessPayment() {
    // Create a stub of PaymentGateway
    PaymentGateway paymentGatewayStub = mock(PaymentGateway.class);
    
    // Stub the method call to simulate a successful payment
    when(paymentGatewayStub.processPayment(anyDouble())).thenReturn(true);
    
    // Pass the stub to the PaymentProcessor
    PaymentProcessor paymentProcessor = new PaymentProcessor(paymentGatewayStub);
    
    // Call the method being tested
    boolean result = paymentProcessor.processPayment(100.0);
    
    // Assert that the payment was successful
    assertTrue(result);
}
```

**Stubbing File System Interactions:** Suppose you have a class `FileManager` that reads data from a file. You can stub the file system interaction to return predefined data without actually accessing the file system:

```
def test_read_file():
    # Stub the file system interaction
    with patch('builtins.open', mock_open(read_data='{"name": "John"}')) as mock_file:
        # Instantiate the class under test
        file_manager = FileManager()
        
        # Call the method being tested
        data = file_manager.read_data_from_file('test_file.json')
        
        # Assert that the data matches the expected value
        assert data == {"name": "John"}
```

In these examples, stubs are used to control the behavior of dependencies and provide predefined responses to method calls, allowing tests to focus on the logic of the class under test. Stubs are particularly useful for isolating the code being tested and making tests more predictable.

**Given-When-Then ó Arrange-Act-Assert:**

  
The Given-When-Then pattern, also known as Arrange-Act-Assert, is a behavioral testing pattern commonly used in software development, particularly in the context of behavior-driven development (BDD) and acceptance testing. This pattern provides a structured approach to writing and organizing test cases.

Here's an explanation of each phase in the Given-When-Then pattern:

**Given (Arrange):**
  
  - **Purpose:** The Given phase sets up the initial context or preconditions for the test scenario. It defines the state of the system before the action or behavior being tested occurs.
  - **Actions:** In this phase, you arrange the necessary conditions, create objects, and set up any required data. It prepares the system for the subsequent action (When) and assertion (Then).
 - **Example (in a testing framework like Gherkin for BDD):**

   Given the user is logged in And there are 5 items in the shopping cart
 
   Es en esta sección donde nos podemos apoyar del patrón *ObjectMother* para crear y configurar nuestros objetos de prueba   

**When (Act):**

- **Purpose:** The When phase represents the action or behavior being tested. It describes the specific operation or event that triggers the change in the system's state.
- **Actions:** In this phase, you perform the operation or action that you want to test. This could be invoking a method, triggering an event, or interacting with the system in a way that produces a result.
- **Example (in Gherkin):**

   When the user proceeds to checkout

   Esta sección representa la ejecución del caso de uso como tal.

**Then (Assert):**

- **Purpose:** The Then phase involves verifying the expected outcomes or results of the action taken in the When phase. It contains assertions that check whether the system's state matches the expected state after the action.
- **Actions:** In this phase, you check the results, inspect the state of the system, and compare it against the expected outcomes. If the actual outcomes match the expected outcomes, the test passes; otherwise, it fails.
- **Example (in Gherkin):**

   Then the total amount should be $100 And the order status should be "Confirmed"

**Example Test Case:** 

Let's consider a simple example in a testing framework (non-Gherkin syntax):

```
# Given (Arrange)
user = create_user(username="testuser")
shopping_cart = create_shopping_cart(user)
add_items_to_cart(shopping_cart, items=["item1", "item2", "item3"])

# When (Act)
checkout(shopping_cart)

# Then (Assert)
assert shopping_cart.is_empty()
assert user.purchased_items == ["item1", "item2", "item3"]

```

In this example:

- **Given:** We create a user, a shopping cart, and add items to the cart.
- **When:** We perform the checkout action.
- **Then:** We assert that the shopping cart is empty, and the user's purchased items list is as expected.

En test más complejos para darle más semántica y legibilidad al mismo, podríamos separar la secciones *Given* , *When*, *Then* en sus propias funciones, teniendo esto en cuenta, el ejemplo anterior, quedaría de la siguiente manera:

```

# Given (Arrange)
user = givenAUser()
shopping_cart = givenAShoppingCart(user)
shopping_cart_with_items = givenItemsAddedToCart(shopping_cart)

# When (Act)
whenCheckout(shopping_cart_with_items)

# Then (Assert)
thenShoppingCartIsEmpty(shopping_cart_with_items)
thenUserHasItems(user)


function givenAUser() {
   return create_user(username="testuser")
}

function givenAShoppingCart(user) {
   return create_shopping_cart(user)
} 

function givenItemsAddedToCart(shopping_cart,) {
   return add_items_to_cart(shopping_cart, items=["item1", "item2", "item3"])
}

function whenCheckout(shopping_cart) {
   checkout(shopping_cart)
}

function thenShoppingCartIsEmpty(shopping_cart) {
   assert shopping_cart.is_empty()
}

function thenUserHasItems(user) {
   assert user.purchased_items == ["item1", "item2", "item3"]
}
```

Using the Given-When-Then pattern provides a clear structure to your test cases, making them more readable and understandable. It also encourages a separation of concerns between test setup, action, and assertion, promoting maintainability and ease of understanding.

**Patrón Object Mother Pattern:**

The Object Mother pattern is a design pattern commonly used in software testing, specifically in the realm of unit testing. The primary goal of the Object Mother pattern is to create and manage test data and objects in a consistent and reusable way, making it easier to set up test scenarios and maintain test code.

Here's an explanation of the Object Mother pattern:

**Objective:** The Object Mother pattern is designed to address the challenge of creating and configuring complex objects or data structures for tests. It centralizes the creation and configuration of test objects, reducing duplication and ensuring consistency across tests.

**Key Concepts:**

1. **Object Mother:** The central class or utility responsible for creating and configuring objects needed for testing. It acts as a factory for test data and objects.

2. **Consistent Test Data:** The Object Mother ensures that test data is created in a consistent manner, reducing the chances of errors and making it easier to maintain tests over time.

3. **Reusability:** By centralizing the creation of test objects, the Object Mother promotes code reusability. Tests can use the same Object Mother to set up similar scenarios without duplicating object creation code.


**Example:** Let's say you have a system with a `User` class, and you need to test a service that interacts with user objects. The Object Mother can help you create and configure user objects in a standardized way. Here's a simplified example in Python:

**Example:** 

Let's say you have a system with a `User` class, and you need to test a service that interacts with user objects. The Object Mother can help you create and configure user objects in a standardized way. Here's a simplified example in Python:

```
class User:
    def __init__(self, username, email):
        self.username = username
        self.email = email
        # Additional properties and methods...

class UserObjectMother:
    @staticmethod
    def create_standard_user():
       return User(username="testuser", email="testuser@example.com")

    @staticmethod
    def create_admin_user():
       return User(username="admin", email="admin@example.com")

```

In your test code, you can use the `UserObjectMother` to create user objects with predefined configurations:

```
def test_user_service():
    # Arrange
    standard_user = UserObjectMother.create_standard_user()
    admin_user = UserObjectMother.create_admin_user()

    # Act
    # Perform actions using the created user objects

    # Assert
    # Verify the outcomes of the actions

```

**Benefits:**

- **Consistency:** Ensures that test objects are created consistently across tests.
- **Maintainability:** Centralizes object creation logic, making it easier to update and maintain.
- **Reusability:** Promotes the reuse of standardized test scenarios in different tests.

Keep in mind that while the Object Mother pattern can be beneficial, it's essential to strike a balance and avoid creating overly complex or rigid Object Mothers. The goal is to simplify test setup, not introduce unnecessary complexity.

Referencias: 

https://reflectoring.io/objectmother-fluent-builder/

**TDD:**

Manifiesto TDD:

https://github.com/neomatrix369/refactoring-developer-habits/blob/master/02-outcome-of-collation/tdd-manifesto/tdd-good-habits-manifesto.md

### Messages Queues:

**Rabbit MQ:** 

En la imagen a continuación observamos el microservicio de Videos (Producer) genera el evento de dominio *video_created* que llega dos colas *users.notify_subscribers_on_video_created* la cual consume el microservicio Users para enviar un correo al usuario y *users.increase_user_total_videos_created_on_video_created* que es consumida también por el microservicio Users pero en este caso para incrementar el número de videos creados.

![[ejemplo_rabbit_mq_video_created.png]]


Las routing keys serán definidas por nosotros y se establecerán en el momento de crear el evento desde el lado del publicador (atributo type del evento)

![[rabbit_mq_routing_keys.png]]

Nuestra propuesta de nomenclatura para las routing keys se basa en el estándar [asyncapi](https://github.com/asyncapi/topic-definition) y, tal y como vemos en el ejemplo se compone de varios elementos:

- **Compañía/Empresa**: Este primer nivel nos permitirá diferenciar nuestros propios eventos de los que puedan llegarnos desde terceros
- **Servicio**: Este nivel correspondería con el Bounded Context en términos de DDD
- **Versión del evento**: identificar la versión nos permitirá modificar el evento si fuera necesario sin que esto lleve a romper la retrocompatibilidad con los suscriptores
- **Tipo de mensaje**: Aunque hasta ahora sólo hemos hablado de eventos, también podría darse el caso de enviar comandos asíncronos a las colas
- **Entidad**: Este nivel correspondería con el Agregado en términos de DDD
- **Evento**: La acción (siempre definida en pasado) que ha tenido lugar

[AsyncAPI](https://www.youtube.com/watch?v=AkRVD4rmTOI): Video en el canal de YouTube analizando este estándar con su creador, Fran Méndez.

En la sguiente imagen, en el contexto de un e-commerce, la tienda produce o dispara el evento *usuario registrado* que llega al *Exchange*, el cual a su vez hace uso del *binding key* para mandar el evento a diferentes *queues* para que posteriormente los sistemas o microservicios de *Retención* y *Seguridad* consuman dicho evento.

![[rabbit_mq_user_registered_example.png]]

### Estrategías de comunicación entre módulos

In a bounded context, modules may need to interact with each other in various ways beyond using interfaces and repositories. Here are a few other ways that modules can collaborate:

1. Domain events: Modules can communicate with each other through domain events, which are messages that represent significant state changes in the domain. When an event is raised in one module, other modules can listen for the event and take appropriate action. For example, when a new course is added in the `courses` module, an event can be raised to notify the `students` module that a new course is available.
    
2. Shared domain objects: Modules can share domain objects that are relevant to both modules. For example, both the `courses` module and the `videos` module may need access to the same `Lesson` object, so the `Lesson` object can be defined in a shared domain folder and imported by both modules.
    
3. Shared services: Modules can share services that provide common functionality. For example, both the `students` module and the `courses` module may need to calculate a student's progress in a course, so a `ProgressService` can be defined in a shared application folder and used by both modules.
    
4. Context map: A context map is a diagram that shows the relationships and boundaries between different bounded contexts. The context map can be used to identify shared concepts and boundaries between modules, and to facilitate communication and coordination between teams working on different modules.
    
5. Mediator pattern: The Mediator pattern is a behavioral design pattern that allows objects to communicate with each other without having direct dependencies on each other. A mediator object acts as an intermediary between other objects, facilitating communication and coordination. In a bounded context, a mediator can be used to coordinate communication between modules without creating unnecessary coupling.
    

These are just a few examples of how modules within a bounded context can interact with each other. The key is to use communication patterns and design principles that promote loose coupling and maintain clear boundaries between modules.

**Mediator Pattern:**

Here's an example of how the Mediator pattern can be used to coordinate communication between modules in a bounded context:

Suppose we have a bounded context called `Ecommerce` that includes modules for `Customers`, `Orders`, and `Payments`. When a customer places an order, the `Orders` module needs to communicate with the `Customers` module to get the customer's shipping address and with the `Payments` module to process the payment. However, we don't want to create direct dependencies between the modules to avoid tight coupling and potential cascading changes.

To solve this problem, we can introduce a mediator object that acts as an intermediary between the modules. The mediator object implements an interface that defines the operations needed by the `Orders` module, and each module registers with the mediator to receive relevant events.

Here's an example of how the mediator pattern can be implemented in Python:

```
# mediator.py
from typing import Dict

class Mediator:
    def __init__(self):
        self.customers = None
        self.orders = None
        self.payments = None

    def register_customers(self, customers):
        self.customers = customers

    def register_orders(self, orders):
        self.orders = orders

    def register_payments(self, payments):
        self.payments = payments

    def get_shipping_address(self, customer_id: str) -> Dict:
        return self.customers.get_shipping_address(customer_id)

    def process_payment(self, amount: float, credit_card: str) -> bool:
        return self.payments.process_payment(amount, credit_card)

    def notify_order_placed(self, order_id: str):
        self.customers.notify_order_placed(order_id)
        self.payments.notify_order_placed(order_id)

```

In this example, the `Mediator` class acts as a central coordinator for the `Customers`, `Orders`, and `Payments` modules. Each module registers with the mediator by calling the `register_customers`, `register_orders`, and `register_payments` methods, respectively.

The `Mediator` class defines methods that provide access to the functionality needed by the `Orders` module. For example, the `get_shipping_address` method is used to get the customer's shipping address, and the `process_payment` method is used to process the payment.

When an order is placed, the `Orders` module calls the `notify_order_placed` method on the mediator, which in turn notifies the `Customers` and `Payments` modules by calling their respective methods.

By using a mediator, we have decoupled the modules and provided a central point of coordination for their communication. This makes the system more flexible and easier to maintain, as changes to one module are less likely to affect other modules.

*In an hexagonal architecture where would live the mediator class ?*

In an hexagonal architecture, the Mediator class would typically live in the application layer, which is responsible for coordinating communication between the domain and the outside world.

The application layer sits between the domain layer, which contains the core business logic of the application, and the infrastructure layer, which contains the implementation details of the application such as databases, APIs, and user interfaces. The application layer provides a bridge between the domain and infrastructure layers, allowing them to communicate without creating tight dependencies.

The Mediator class acts as an intermediary between domain objects and infrastructure services, providing a central point of coordination for their communication. It helps to decouple the domain objects from the infrastructure services, allowing them to evolve independently.

In the hexagonal architecture, the Mediator class would typically be implemented as an interface or a set of interfaces that define the operations needed by the domain objects. The implementation of the Mediator class would be provided by the application layer, which would use the interfaces to communicate with the domain and infrastructure layers.

Overall, the Mediator class plays an important role in facilitating communication between different parts of the application while maintaining loose coupling and separation of concerns.

*Suppose we have a bounded context of security, inside this we have the module user that manage everything that is related to a user, we have the module client that manage applications which a user can interact with and we have a module actions that manage the actions a user can carry out in an especific application, during the process of login a user in an client app that ocurrs in the user module, as part of the response the module user need to collaborate with the module actions to get the actions a user can execute in that client application, how would be the interaction between the user and actions module without creating tight dependencies.*

To achieve loose coupling between the `User` and `Actions` modules while enabling collaboration between them, we can use the Mediator pattern.

Here's an example of how we can use the Mediator pattern to facilitate communication between the `User` and `Actions` modules in the context of a user login:

1. The `User` module receives a login request from a client application and authenticates the user.
2. Upon successful authentication, the `User` module creates a User object and populates it with the user's details.
3. The `User` module creates a LoginResponse object that includes the user's details and the actions that the user is authorized to perform in the client application.
4. The `User` module passes the LoginResponse object to a mediator object, which is responsible for coordinating communication between the `User` and `Actions` modules.
5. The mediator object receives the LoginResponse object from the `User` module and extracts the client application ID.
6. The mediator object then calls a method on the `Actions` module, passing in the client application ID and the user's ID.
7. The `Actions` module uses the client application ID and user ID to retrieve the actions that the user is authorized to perform in the client application.
8. The `Actions` module creates an ActionsResponse object that includes the actions that the user is authorized to perform.
9. The `Actions` module passes the ActionsResponse object back to the mediator object.
10. The mediator object receives the ActionsResponse object from the `Actions` module and combines it with the LoginResponse object from the `User` module to create a final LoginResponse object that includes both the user's details and the actions that the user is authorized to perform in the client application.
11. The mediator object passes the final LoginResponse object back to the `User` module, which returns it to the client application.

By using the Mediator pattern, we have decoupled the `User` and `Actions` modules, and provided a central point of coordination for their communication. This makes the system more flexible and easier to maintain, as changes to one module are less likely to affect other modules.

Referencia: https://chat.openai.com/c/1f7cd5ad-edbd-41c3-90cb-e10db7e39159


**Invariantes (Invariants):**

**Invariants in DDD: Guardians of Consistency**

In DDD, invariants represent the **unchanging rules or constraints** that govern the state of an aggregate. They act as guardians, ensuring that the data within an aggregate remains consistent and reflects the underlying business logic. These rules are not arbitrary; they stem from the real-world business domain and its inherent relationships and limitations.

Are essentially the rules and constraints that define the valid states of a business concept.

pen_spark

**The Aggregate: A Cohesive Unit**

An aggregate is a cluster of related entities that form a cohesive unit of data and behavior. It represents a specific business concept with clear boundaries. Invariants define the expected state of the aggregate and the allowed transitions between states.

**Aggregate Root: The Enforcer**

The aggregate root, the central entity within the aggregate, shoulders the responsibility of enforcing these invariants. It encapsulates the business logic and validates any operations performed on the entities within the aggregate. The root ensures that all changes adhere to the defined rules, maintaining data integrity.

**Examples of Invariants Across Business Domains:**

Here's how invariants manifest in different business domains:

2. **E-commerce Order:**
    
    - Invariant: An order cannot be shipped unless payment is confirmed.
    - Enforcement: The `shipOrder` method of the Order aggregate root checks the payment status before initiating shipment.
    
4. **Banking Account:**
    
    - Invariant: A bank account cannot have a negative balance.
    - Enforcement: The `withdraw` method of the Account aggregate root verifies sufficient funds before allowing withdrawal.
    
6. **Social Media Post:**
    
    - Invariant: A post cannot have more than 10 attached images.
    - Enforcement: The `addAttachment` method of the Post aggregate root enforces the maximum image limit.
    
8. **Inventory Management:**
    
    - Invariant: The total quantity of a product cannot exceed the available stock.
    - Enforcement: The `allocateInventory` method of the Product aggregate root checks available stock before reserving it for an order.
    
10. **Flight Reservation:**
    
    - Invariant: A passenger cannot have more than one confirmed seat reservation for the same flight.
    - Enforcement: The `reserveSeat` method of the Flight aggregate root verifies passenger reservations before confirming a new seat.
    

**Benefits of Invariants:**

By enforcing invariants, DDD offers several advantages:

- **Data Integrity:** They safeguard against inconsistencies and ensure data remains consistent with the real-world business rules.
- **Improved Code Quality:** Clear invariants lead to cleaner code that focuses on enforcing business logic.
- **Maintainability:** Understanding invariants simplifies understanding the system's behavior and makes it easier to maintain.

**Conclusion:**

Invariants are essential building blocks in DDD. They ensure a consistent and reliable representation of the business domain within your software system. By understanding and enforcing these invariants, you can develop robust and maintainable applications that accurately reflect the real world.

### Proyecciones:

![[event_bus_1.png]]


![[proyecciones_1.png]]

![[proyecciones_2.png]]

**Comand Query Responsability Segregation (CQRS):**

![[CQRS_codely_1.png]]

Referencias:

https://stackoverflow.com/questions/34255490/difference-between-cqrs-and-cqs

https://cqrs.wordpress.com/documents/cqrs-introduction/


**INTENTION - REVEALING INTERFACE:**

Type names, method names, and argument names all combine to form an INTENTION - REVEALING INTERFACE .