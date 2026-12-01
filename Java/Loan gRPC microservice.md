This is the third and last article of the serie of gRPC. The last one article of this series can be read here:

https://www.linkedin.com/pulse/building-grpc-microservice-go-implementing-customer-data-carcases-tw0hc/?trackingId=U1HSy4LEejPGTsT6tNXuIw%3D%3D

This time, we will implement the microservice LoanGrpcMicroservice, which emulate the loan microservice and that interact with customer microservice, this loan microservice is implemented in Java Spring Boot. So let’s start:
#### Adding Required gRPC and Protobuf Dependencies

Let me explain the selected gRPC dependencies that we can find in `pom.xml` file step by step:

1. **Spring Boot gRPC Server Starter**

The **`grpc-server-spring-boot-starter`** sets up a gRPC server within the Spring Boot application, allowing it to **expose services**.

```xml
<dependency>
    <groupId>net.devh</groupId>
    <artifactId>grpc-server-spring-boot-starter</artifactId>
    <version>2.15.0.RELEASE</version>
</dependency>
```
- Provides Spring Boot integration for gRPC server
- Simplifies setting up gRPC servers in Spring Boot applications
- Handles server configuration and lifecycle management

2. **Spring Boot gRPC Client Starter**

The **`grpc-client-spring-boot-starter`** configures a gRPC client to **communicate with other gRPC servers**.

```xml
<dependency>
    <groupId>net.devh</groupId>
    <artifactId>grpc-client-spring-boot-starter</artifactId>
    <version>2.15.0.RELEASE</version>
</dependency>
```
- Provides Spring Boot integration for gRPC client
- Makes it easier to create gRPC clients in Spring Boot applications
- Handles client configuration and channel management

3. **Protocol Buffers Core**

`protobuf-java` Provides runtime support for working with Protobuf messages in Java (serialization, deserialization, parsing, etc.). It does **not** generate Java classes from `.proto` files. The **protobuf-java** dependency is required at runtime to **serialize and deserialize** Protobuf messages.

```xml
<dependency>
    <groupId>com.google.protobuf</groupId>
    <artifactId>protobuf-java</artifactId>
    <version>3.21.7</version>
</dependency>
```

- Handles serialization/deserialization of protobuf messages

4. **gRPC Protobuf Integration**

`grpc-protobuf` It provides tools to generate gRPC service stubs from protobuf files and bridges the gap between protobuf and gRPC. Generates the **service interface** and **abstract base classes** from `.proto` files. Facilitates RPC (Remote Procedure Calls) by defining how protobuf services behave in a gRPC environment.

- **Responsible for generating Java classes** from `.proto` files. It also includes helpers to integrate these Protobuf classes with gRPC services.

```xml
<dependency>
    <groupId>io.grpc</groupId>
    <artifactId>grpc-protobuf</artifactId>
    <version>1.54.0</version>
</dependency>
```

5. **gRPC Stub**

The `grpc-stub` dependency provides **client and server stubs** for gRPC communication.
Stubs are **generated classes** that help in calling remote services (for clients) or implementing services (for servers). Handles asynchronous and synchronous gRPC calls.

```xml
<dependency>
    <groupId>io.grpc</groupId>
    <artifactId>grpc-stub</artifactId>
    <version>1.54.0</version>
</dependency>
```
- Provides support for generating client and server stubs
- Handles client-side RPC implementations

**Notes:**

**Stubs:** Stubs are **generated classes** that help in calling remote services (for clients) or implementing services (for servers).

6. **gRPC Netty Transport**

`grpc-netty-shaded` is an asynchronous event-driven networking framework, allowing gRPC to handle high-throughput, low-latency communication.  gRPC relies on **HTTP/2** for communication, and Netty is the default transport used by gRPC to manage this.
Without it, your gRPC server and client wouldn't be able to communicate over the network.

- **Provides an HTTP/2-based transport layer** for gRPC communication.
- **Handles network connections, streaming, and requests** efficiently.
- **Uses Netty (a high-performance networking library)** for handling gRPC requests asynchronously.

```xml
<dependency>
    <groupId>io.grpc</groupId>
    <artifactId>grpc-netty-shaded</artifactId>
    <version>1.54.0</version>
</dependency>
```
- Provides the networking layer for gRPC
- Uses shaded Netty to avoid conflicts with other Netty versions
- Handles HTTP/2 communication between client and server

Note: Make sure all gRPC dependencies (io.grpc) use the same version to avoid compatibility issues.

  7. Provides support for common annotations. In Java 17 , this dependency is necessary for the gRPC components to work properly.

```
<dependency>
   <groupId>javax.annotation</groupId>
   <artifactId>javax.annotation-api</artifactId>
   <version>1.3.2</version>
</dependency>
```

#### Setting up our application.properties file

This file is in `src/main/resources/application.properties`

Set the application name

```
spring.application.name=loan
```

Set the port over will be executed our microservice

```
server.port=8081
```

Configures gRPC client endpoint. Points to customer microservice at `localhost:8080`

```
grpc.client.customer-service.address=static://localhost:8080
```

Sets gRPC connection security. Plaintext means no encryption (no TLS/SSL). Suitable for development, not production.

```
grpc.client.customer-service.negotiation-type=plaintext
```

#### Copying Customer and FetchCustomerDataGrpc java files from Customer Golang microservice:**

These protobuf code were previously created by `protoc` compiler and brought from Customer Golang microservice. In the Spring Boot project were placed in `src/main/java/com/microservices/loan/grpc/customer/` path. Up next we are going to make some adjustments to this classes so work properly in our loan Spring Boot project.

**Customer  code:**

Because java protobuf code was generated in the golang project (with protoc compiler) under the package `customer`, some code was generated with `customer.Customer` (package.ClassName)  as prefix, for instance, `customer.Customer.FetchCustomerDataRequest.class`. So `customer.Customer` was deleted from every place where it appears. Additional to this we change from `package customer;` (generated code in go project) to `package com.microservices.loan.grpc.customer;` (current package on  loan spring boot project)

**FetchCustomerDataGrpc code:**

We change package from `package customer;` to `package com.microservices.loan.grpc.customer;` to match package on loan java spring boot project. We add the following imports:

```
import com.microservices.loan.grpc.customer.Customer.FetchCustomerDataRequest;
import com.microservices.loan.grpc.customer.Customer.FetchCustomerDataResponse;
import com.microservices.loan.grpc.customer.Customer;
```

As we do in the `Customer` class we remove every appearance of `customer.Customer.` from the code. And we replace the calling of static method `return customer.Customer.getDescriptor();` by ` return Customer.getDescriptor();`

#### Lets comment the main protobuf classes generated by protoc compiler:

`FetchCustomerDataBlockingStub:` Class inside FetchCustomerDataGrpc file that allow clients (Loan Spring Boot microservice) to do synchronous rpc calls to service FetchCustomerData (Customer Golang Microservice) to get customer data.

`FetchCustomerDataRequest:` Is the protobuf class that act like an in DTO and serialize to a binary format the data to be send to the Customer Golang Microservice. In our case the data to be send is the *CustomerId* which we use to get its data in order to determine if it is eligible for a loan.

`FetchCustomerDataResponse:` Is the protobuf class that act like an out DTO and deserialize customer data returned by Customer Golang Microservice like name, email, profession, annual income, etc.

**Explaining the CustomerService class**

This class is located at `src/main/java/com/microservices/loan/service/CustomerService.java` is used to fetch customer data

The annotation `@GrpcClient("customer-service")` references the name of the gRPC client in the application.properties file. Marks the field for gRPC client injection.

```
@GrpcClient("customer-service")
```

The `fetchCustomerDataBlockingStub` is used for making RPC calls to the customer service

```
private FetchCustomerDataGrpc.FetchCustomerDataBlockingStub fetchCustomerDataBlockingStub;
```

The `fetchCustomerData` method create an instance of `FetchCustomerDataRequest` (in DTO) that  serialize to a binary format the data to be send to the server, in this case Customer Id. And then use  `fetchCustomerDataBlockingStub` to invoke golang Customer service `fetchCustomerData` method to fetch customer data. And returns a FetchCustomerDataResponse instance which receive binary data  received from grpc server (Golang Customer Microservice) and deserialize it.

```
public FetchCustomerDataResponse fetchCustomerData(String customerId) {

  FetchCustomerDataRequest request = FetchCustomerDataRequest.newBuilder()
                                     .setCustomerId(customerId)
                                     .build();

  return fetchCustomerDataBlockingStub.fetchCustomerData(request);

}
```

In the code above i want to point out the following line because it is here where the protocol name  `remote procedure call` makes sense since literally we are invoking a remote method like it was a local  one, and behind scene this method is fetching data from another microservice.

```
return fetchCustomerDataBlockingStub.fetchCustomerData(request);`
```

The following method convert binary Customer data from `FetchCustomerDataResponse` to an out DTO that is most suitable to be printed in a readable format.

```
public CustomerResponseDTO mapToCustomerResponseDTO(FetchCustomerDataResponse grpcResponse) {

CustomerResponseDTO dto = new CustomerResponseDTO();

     dto.setCustomerId(grpcResponse.getCustomerId());
     dto.setName(grpcResponse.getName());
     dto.setEmail(grpcResponse.getEmail());
     dto.setPhone(grpcResponse.getPhone());
     dto.setAddress(grpcResponse.getAddress());
     dto.setProfession(grpcResponse.getProfesion());
     dto.setDateOfBirth(grpcResponse.getDataOfBirth());
     dto.setAnnualIncome(grpcResponse.getAnualIncome());

     return dto;

}
```

The `CustomerResponseDTO` class is used to send data to the client in a readable format

```
public class CustomerResponseDTO {

  private String customerId;
  private String name;
  private String email;
  private String phone;
  private String address;
  private String profession;
  private String dateOfBirth;
  private int annualIncome;

// Getters and Setters

public String getCustomerId() {
  return customerId;
}

public void setCustomerId(String customerId) {
  this.customerId = customerId;
}

...

public int getAnnualIncome() {
  return annualIncome;
} 

public void setAnnualIncome(int annualIncome) {
   this.annualIncome = annualIncome;
}

}
```

#### Let's configure the grpc client

In the class `GrpcClientConfig` located at `src/main/java/com/microservices/loan/config/GrpcClientConfig.java` we configure our grpc client in order to be able to communicate with our grpc server.


```
@Configuration

public class GrpcClientConfig {

@Bean
public ManagedChannel managedChannel() {

  return ManagedChannelBuilder.forAddress("localhost", 8080) 
  .usePlaintext() 
  .build();

}

@Bean
public FetchCustomerDataGrpc.FetchCustomerDataBlockingStub fetchCustomerDataBlockingStub(ManagedChannel channel) {
       return FetchCustomerDataGrpc.newBlockingStub(channel);
}
}
```

The `managedChannel` method return a `ManagedChannel` object that represents the connection to the gRPC server, and as you can see we specify that our grpc server is running in localhost at port 8080 (Golang Customer microservice) and because this is a local environment we don't use TLS security.

```
public ManagedChannel managedChannel() {

  return ManagedChannelBuilder.forAddress("localhost", 8080) 
  .usePlaintext() 
  .build();

}
```

While `fetchCustomerDataBlockingStub` method return  a `FetchCustomerDataBlockingStub` object representing the client-side interface stub for interacting with the gRPC server and this stub use the channel (ManagedChannel) previously created in order to interact with grpc server

```
public FetchCustomerDataGrpc.FetchCustomerDataBlockingStub fetchCustomerDataBlockingStub(ManagedChannel channel) {
       return FetchCustomerDataGrpc.newBlockingStub(channel);
}
```

The `@Bean` annotation marks this methods as a Spring bean. The returned `FetchCustomerDataBlockingStub` instance will be managed by the Spring IoC container and let us this stub be injected in others parts of our code like `CustomerService` class.

#### Let's set up CustomerController class

The `CustomerController` class is located at `src/main/java/com/microservices/loan/controller/CustomerController.java` and define the route or endpoint from which it start the use case of apply for a loan  `@RequestMapping("/api/customers")`

```
@RestController
@RequestMapping("/api/customers")
public class CustomerController {

  @Autowired
  private CustomerService customerService;

  @GetMapping("/{customerId}")
  public CustomerResponseDTO getCustomerData(@PathVariable String customerId) {

      FetchCustomerDataResponse grpcResponse =     customerService.fetchCustomerData(customerId);

      return customerService.mapToCustomerResponseDTO(grpcResponse);

}
}
```

We invoke the customerService class to fetch the customer data

```
FetchCustomerDataResponse grpcResponse =     customerService.fetchCustomerData(customerId);
```

We map the gRPC response to the DTO and return it to the client.

```
return customerService.mapToCustomerResponseDTO(grpcResponse);
```

#### Running the project

In the command line in the root folder we execute:

```
mvn spring-boot:run
```

#### Executing our loan app

In the your command line execute the following

```
curl http://localhost:8081/api/customers/123
```

And you should get the following response

```
{
  "customerId":"123",
  "name":"John Doe",
  "email":"jhon@gmail.com",
  "phone":"55-1242-5827",
  "address":"Xola 123, Col. Del Valle, CDMX",
  "profession":"Software Engineer",
  "dateOfBirth":"1990-01-01",
  "annualIncome":1000000
}
```

Project repository: https://github.com/lcarcases/LoanGrpcMicroservice