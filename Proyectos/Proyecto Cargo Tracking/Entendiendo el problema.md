
Repositorio donde implementaron sistema del libro de DDD de Eric Evans:

https://github.com/rdebusscher/cargo-tracker/tree/master

Diagramas:

![[cargo_aggregate.png]]

![[booking_packages.png]]

![[booking_app_sales_management.png]]

![[allocation_checker.png]]

![[allocation_checker_2.png]]

![[cargo_booking_table.png]]

![[routing_service_itinerary.png]]

![[delinquent_invoice_specification.png]]

![[big_invoice_specification.png]]

![[container_specification.png]]

**Cargo :** Cargo is represented as an entity in the domain model, capturing information about goods being transported.

**Conceptos  relacionados a  una carga (Cargo):**


2. **Cargo Lifecycle**:
    
    - The book discusses the lifecycle of cargo, including creation, booking, routing, handling, and delivery.
    
3. **Cargo Routing**:
    
    - Rules related to routing cargo to its destination based on various factors such as schedules, available routes, and transport modes.
4. **Cargo Handling**:
    
    - Handling rules for cargo at different stages of transportation, including loading, unloading, and transfer between carriers.
    
5. **Cargo Tracking**:
    
    - Implementing mechanisms to track and monitor the status and location of cargo throughout its journey.

6. **Cargo Constraints**:
    
    - Rules governing constraints on cargo, such as weight limits, volume restrictions, and special handling requirements.

7. **Cargo Booking**:
    
    - Rules related to booking cargo onto available transport resources, considering capacity, overbooking strategies, and allocation checks.

8. **Cargo Status Updates**:
    
    - Updating the status of cargo based on events such as booking confirmation, departure, arrival, and delivery.
9. **Cargo Events**:
    
    - Handling domain events related to cargo, such as delays, route changes, and exceptions during transportation.

10. **Cargo Domain Services**:
    
    - Implementing domain services to manage complex cargo-related operations, such as routing optimization, scheduling, and exception handling.

*Attributes:*

1. **ID**:
    
    - Explanation: The unique identifier assigned to each cargo entity. This attribute helps in uniquely identifying and referencing a specific cargo item within the system.
2. **Description**:
    
    - Explanation: A brief description or summary of the cargo item, providing additional information about the type, contents, or special characteristics of the cargo.
3. **Weight**:
    
    - Explanation: The weight of the cargo item, usually measured in kilograms or pounds. This attribute is crucial for determining the total weight of the cargo being transported and for compliance with weight restrictions.
4. **Volume**:
    
    - Explanation: The volume occupied by the cargo item, often measured in cubic meters or cubic feet. Volume is essential for optimizing storage space and determining the capacity utilization of transport vehicles.
5. **Type**:
    
    - Explanation: The type or category of the cargo item, such as perishable goods, hazardous materials, general cargo, etc. This attribute helps in classifying and handling different types of cargo appropriately.
6. **Origin**:
    
    - Explanation: The origin or source location from where the cargo item is being shipped. This attribute specifies the starting point of the cargo's journey.
7. **Destination**:
    
    - Explanation: The destination or target location where the cargo item is intended to be delivered. This attribute defines the final destination of the cargo's transportation route.
8. **Status**:
    
    - Explanation: The current status of the cargo item, indicating its progress through the transportation process (e.g., booked, in transit, arrived, delivered). This attribute helps in tracking and monitoring the movement of cargo.
9. **Special Handling Instructions**:
    
    - Explanation: Any special handling requirements or instructions associated with the cargo item, such as temperature control, fragile handling, security protocols, etc. This attribute guides the handling and treatment of sensitive cargo.
10. **Booking Reference**:
    
    - Explanation: A reference number or code associated with the cargo booking, linking the cargo item to a specific booking transaction. This attribute facilitates the management of bookings and reservations for the cargo.


*Reglas:*

1. **Cargo Capacity Constraint**:
    
    - Ensuring that the total size or volume of cargo booked for a voyage does not exceed the capacity of the voyage. This constraint is crucial for efficient utilization of transport resources.
    
2. **Overbooking Policy**:
    
    - Implementing an overbooking policy for cargo to compensate for last-minute cancellations. The policy specifies the maximum allowable overbooking percentage based on the voyage capacity.
    
3. **Cargo Weight Limit**:
    
    - Enforcing weight limits on individual cargo items or total cargo weight to comply with safety regulations and transport restrictions.
4. **Special Handling Requirements**:
    
    - Defining constraints related to special handling requirements for certain types of cargo, such as hazardous materials (HazMat), perishable goods, or fragile items.

5. **Route Specification Constraints**:
    
    - Ensuring that the route specified for cargo transportation meets certain criteria, such as preferred routes, mandatory stops, or specific handling instructions.

6. **Cargo Booking Validation**:
    
    - Validating cargo booking information to ensure that all required fields are provided, and the data is consistent with the business rules and constraints.
7. **Cargo Itinerary Compliance**:
    
    - Verifying that the cargo itinerary satisfies the specified route requirements, including load and unload locations, transport legs, and any optional customs clearance steps.
8. **Cargo Handling Work Orders**:
    
    - Managing constraints related to handling work orders for loading, unloading, and transferring cargo at different locations along the transportation route.


**Casos de usos:**

- Mostrar un itinerario
- Enviar por correo a un cliente (Customer) un itinerario.
- Listar clientes (si el cliente tiene facturas morosas "Delinquent Invoice Specification" debemos mostrar una bandera roja)


**Glosario:**

Cargo: Hace referencia a una carga.

Vessel voyage: Viaje en buque, hace referencia a un buque de carga.

Schedule vessel voyage: Itinerario viaje en buque.

Itinerary: Representa un itinerario. Es creado por el *Routing Engine* y es usado por el módulo de Booking y Operations

Drum: Tanque cilíndrico metálico para transportar líquidos.








