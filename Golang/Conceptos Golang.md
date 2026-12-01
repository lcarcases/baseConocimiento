
-- Roadmap para aprender golang:

https://roadmap.sh/golang

https://roadmap.sh/backend

-- Instalación:

1. Descargar zip de la página oficial:

    https://go.dev/doc/install

 2. Lo descomprimimos en la ruta */usr/local*:

```
 rm -rf /usr/local/go && tar -C /usr/local -xzf go1.20.6.linux-amd64.tar.gz
```

**Nota:** Si previamente habíamos instalado go, hay que borrar toda la carpeta go de /usr/local, el comando anterior se encarga de ello.

3. Abrimos el archivo .bashrc:

```
nano ~/.bashrc
```

   y añadimos lo siguiente:

```
export GOPATH=$HOME/go 
export GOBIN=$GOPATH/bin 
export GOROOT=/usr/local/go 
export PATH=$PATH:$GOBIN:$GOROOT/bin
```

4. Ejecutamos el comando a continuación para que se reflejen nuestros cambios:

```
source ~/.bashrc
```

5. En la ruta *home/tu_nombre_usuario* (ejemp: home/lisandro) creamos la carpeta *go* y dentro de la carpeta go creamos las carpetas bin,pkg y src.


7. Comprobamos la instalación:

```
go version
```


-- Inicializando un proyecto

   **Nota:** Los proyectos de Go los vamos a estar creando en la ruta *home/tu_nombre_usuario/go* (Ejemp: *home/lisandro/go*)

   1. Creamos la carpeta de nuestro proyecto (Ejemp: employees)
   2.  Creamos nuestro archivo de dependencias de módulos con el siguiente comando:
   
```
go mod init
```

3.  Para ejecutar el programa lo hacemos con el siguiente comando:
  ```
   go run main.go
```

 4. Para compilar tu proyecto lo hacemos con el siguiente comando:
 ```
 go build
```

 El comando anterior nos crea un compilado de nuestro proyecto con el nombre de la carpeta raíz de nuestro proyecto y lo podemos invocar de la siguiente manera:
 
```
./employees
```

-- Instalar el Framework Web Gin

```
go get -u github.com/gin-gonic/gin
```

-- Instalar la librería de inyección de dependencias fx 

```
go get go.uber.org/fx@v1
```


-- Añadir dependencias faltantes:

```
go mod tidy
```

-- Keyword *defer*:

Dentro de una función la línea donde pongas el  keyword defer se va a ejecutar hasta lo último justo antes de salir de la ejecución la función que se está ejecutando, esto es muy útil para cerrar conexiones a BD o archivos de textos que se estén leyendo.

![[keyword_defer.png]]

-- Tipos de datos genéricos:

Sure, here is how you define a function with generic parameters in Golang where you don't know the type on definition:

```
func genericFunc[T any](a T, b T) T {
	return a + b
}
```

The genericFunc function takes two parameters of type T and returns a value of type T. The any type is a placeholder for any type. This means that the genericFunc function can be called with any two values, regardless of their type.
For example, the following code calls the genericFunc function with two integers:

```
func main() {
	result := genericFunc[int](1, 2)
	fmt.Println(result) // 3
}
```

The genericFunc function can also be called with two strings:

```
func main() {
	result := genericFunc[string]("hello", "world")
	fmt.Println(result) // helloworld
}
```


As you can see, the genericFunc function can be called with any two values, regardless of their type. This is because the any type is a placeholder for any type.
I hope this helps! Let me know if you have any other questions.

-- Go CLI

![[go_cli_common_commands.png]]

-- Install protoc compiler for Protocol Buffers:

```
sudo apt install -y protobuf-compiler
```

Go plugins for the protocol compiler:
   
 1.  Install the protocol compiler plugins for Go using the following commands:

```
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

 2.  Update your `PATH` so that the `protoc` compiler can find the plugins:

```
export PATH="$PATH:$(go env GOPATH)/bin"
```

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


**Protocol Buffers (Protobuf):**

   Protobuf is the default **serialization format** for gRPC. 

   gRPC applications often leverage Protocol Buffers for **service definitions** and **data serialization (message definitions)** . 

   Protocol buffers are Google’s language-neutral, platform-neutral, extensible mechanism for serializing structured data – think XML, but smaller, faster, and simpler. You define how you want your data to be structured once, then you can use special generated source code to easily write and read your structured data to and from a variety of data streams and using a variety of languages.

   Protocol Buffers are created on *.proto* files.

  Real-World Use Cases

- **gRPC**: Protobuf is the default serialization format for gRPC, enabling high-performance RPCs across languages.
- **Data Storage**: Protobuf is used to store structured data in databases or files efficiently.
- **APIs**: It's often used in microservices architectures for inter-service communication.

**Protocol Buffers Compiler:**

   The protocol buffer compiler, *protoc*, is used to compile *.proto* file.

   Takes *.proto* files (which define the structure of your data) and generates code in various programming languages through a command-line tool. **This generated code allows applications to serialize and deserialize data**, making it easier to communicate between different services or store data in a compact format.

   ### **What `protoc` Does:**

1. **Parses `.proto` Files**
    
    - Reads and validates the schema definitions written in `.proto` files.
2. **Generates Code**
    
    - Produces code for data structures (messages) and services in the target language (e.g., Go, Java, Python, C++).
    - The generated code includes classes/structs, getters/setters, and methods for serialization/deserialization.
3. **Supports Multiple Languages**
    
    - By specifying the appropriate flag, `protoc` can generate code for different languages from the same `.proto` file.
4. **Enables gRPC**
    
    - If you define RPC services in your `.proto` file, `protoc` can generate gRPC server and client code.

  **Example: How It Works**

   1. Define a `.proto` File

```
syntax = "proto3";

package ecommerce;

message Order {
  int32 id = 1;
  string customer = 2;
  float amount = 3;
}

```

**2. Run `protoc` to Generate Code**


```
protoc --go_out=. --java_out=. order.proto
```

- `--go_out=.`: Generates Go code in the current directory.
- `--java_out=.`: Generates Java code in the current directory.

```
protoc --proto_path=proto --go_out=pb --go_opt=paths=source_relative --go-grpc_out=pb --go-grpc_opt=paths=source_relative proto/*.proto
```

Notas: Antes de ejecutar el comando *protoc* es bueno ejecutar el siguiente para eliminar cualquier compilado que hayamos generado antes:

```
rm -f pb/*-go
```

1. **`--proto_path=proto` vs. `proto/*.proto`**

- **`--proto_path=proto`**:
    - This specifies the **import path** where `protoc` will **look for `.proto` files**.
    - If your `.proto` files import other `.proto` files, `protoc` will search in the `proto/` directory.
    - Think of this as setting the "root" for `protoc` to resolve imports.
- **`proto/*.proto`**:
    - This specifies **which `.proto` files to compile**.
    - In this case, it compiles **all `.proto` files** in the `proto/` directory.
    - Without this, no files would be processed.

   Key Difference:

- `--proto_path=proto` defines **where to search** for `.proto` files and dependencies.
- `proto/*.proto` tells `protoc` **which files** to compile.

2. **`--go_out=pb` vs. `--go-grpc_out=pb`**

- **`--go_out=pb`**:
    - This generates **Go code for Protocol Buffers messages** (data structures).
    - Output files are placed in the `pb/` directory.
    - **Example**: Creates files like `order.pb.go` that contain Go struct definitions for messages defined in `.proto` files.
- **`--go-grpc_out=pb`**:
    - This generates **gRPC service code** (client and server stubs).
    - Output files are also placed in the `pb/` directory.
    - **Example**: Creates files like `order_grpc.pb.go` that contain service interfaces (e.g., `OrderServiceClient`, `OrderServiceServer`).

  Key Difference:

- `--go_out` = Generates message types (structs for data).
- `--go-grpc_out` = Generates gRPC service stubs (client/server logic).

Both outputs are necessary:

- **Messages** define the data exchanged.
- **Services** define how to exchange that data via RPC methods.

**3. Use the Generated Code in Your Application**

```
order := &ecommerce.Order{
    Id:       101,
    Customer: "Alice",
    Amount:   299.99,
}
data, _ := proto.Marshal(order)  // Serialize to binary
```

**Common Flags**

- `--go_out=DIR` – Generates Go code.
- `--python_out=DIR` – Generates Python code.
- `--java_out=DIR` – Generates Java code.
- `--grpc_out=DIR` – Generates gRPC service code.

**Client and Server Stubs:**

Stubs are **generated classes** that help in calling remote services (for clients) or implementing services (for servers).

In gRPC, **client and server stubs** are generated from `.proto` files and serve as the glue between the application logic and the gRPC framework.

Stubs are created at **build time** by compiling the `.proto` file using the Protocol Buffers compiler (`protoc`). This process generates:

- **Client stubs** – for clients to call RPC methods.
- **Server stubs** – for servers to handle incoming RPC requests.

1. **Client Stub (Proxy)**

**Responsibility:**  
The client stub acts as a **proxy** that allows the client application to invoke remote procedures (RPCs) on the gRPC server **as if they were local functions**.

**How it Works:**

- The stub **serializes** the request data (marshaling).
- It handles **network communication** to send the request to the server.
- Waits for the server’s response, **deserializes** the data (unmarshaling), and returns it to the client.
- If any error occurs during the process (network failure, timeout), the stub translates it into an application-level error.

Example in Go (Client Side):

```
client := pb.NewOrderServiceClient(conn)
response, err := client.GetOrder(ctx, &pb.OrderRequest{Id: "1234"})
```

- `NewOrderServiceClient` is the generated client stub.
- `GetOrder` is a method that sends the request to the gRPC server.

2. **Server Stub (Skeleton)**

**Responsibility:**  
The server stub acts as a **receiver** for incoming RPC calls. It:

- **Listens** for requests from clients.
- **Deserializes** the incoming data (unmarshaling).
- Calls the appropriate handler function that implements the business logic.
- **Serializes** the response and sends it back to the client.

**How it Works:**

- The server stub handles **transport, routing, and serialization** so the application logic can focus on the actual processing of the request.

**Example in Go (Server Side):**

```
func (s *orderServer) GetOrder(ctx context.Context, req *pb.OrderRequest) (*pb.OrderResponse, error) {
    order := findOrderInDatabase(req.Id)
    return &pb.OrderResponse{Order: order}, nil
}
```

- `GetOrder` is a method that the server stub routes the request to.
- The stub **automatically invokes** this method when the client makes an RPC call.

Summary:

| Component       | Responsibility                                     | Example             |
| --------------- | -------------------------------------------------- | ------------------- |
| **Client Stub** | - Marshals data (request)                          | `client.GetOrder()` |
|                 | - Sends request over the network                   |                     |
|                 | - Waits for response and unmarshals it             |                     |
| **Server Stub** | - Listens for incoming requests                    | `s.GetOrder()`      |
|                 | - Unmarshals data and calls the handler method     |                     |
|                 | - Marshals the response and sends it to the client |                     |
Why Use Stubs?

- **Transparency:** Developers call functions like local methods, but they trigger remote calls.
- **Efficiency:** Handle low-level networking, serialization, and error handling automatically.
- **Maintainability:** Changing the `.proto` file and regenerating stubs keeps client and server in sync.

**How does gRPC works ?**

1. **Define API & data structure:** The RPC (Web Services) and its request/response ( Payloads or DTOs) structure are defined using protobuf.
2. **Generate gRPC stubs:**  Generate codes for the server and client in the language of your choice.
3. **Implement the server:** Implement the RPC handler on the server side.
4. **Use the client:** Use the generated client stubs to call the RPC on the server