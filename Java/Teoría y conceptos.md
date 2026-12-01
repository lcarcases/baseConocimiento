
-- Roadmap para aprender JAVA:

https://roadmap.sh/java

https://roadmap.sh/spring-boot

https://roadmap.sh/backend

-- Java Virtual Machine (JVM):

En Java el código es primeramente compilado en bytecode para generar un archivo .class.
Este archivo de clase es posteriormente interpretado por la JVM.

![[bytecode_java.png]]

**Arquitectura de la JVM:**

*Class Loader:* Prepara las clases de java y las carga en memoria.

*Runtime Memory/Data Area:* Es donde viven las variables y los datos que están siendo usados por la aplicación.

*Execution Engine:* Ejecuta el programa java en sí.

![[arquitectura_jvm.png]]

**Class Loader:**

![[class_loader.png]]

La primera clase que es cargada en Mm es la que contiene el método *main*

**Loading:**

**Bootstrap Class Loader:**

Es la clase raíz del proceso de carga y superclase de la Extension Class Loader. Es responsable de cargar las clases de los diferentes paquetes de java, tales como, *java.lang*, *java.net*, *java.util*, *java.io*, etc.

**Extension Class Loader:**

Extiende de *Bootstrap  Class Loader* y es responsable de cargar todas aquellas clases que extienden la funcionalidad del core de Java y por lo general se encuentran en paquetes *.jar* en la ruta *$JAVA_HOME/jre/lib/ext*. Aquí encontramos clases para acceder a BD (JDBC), librerías para  la manipulación de XML, librería para realizar operaciones de criptografía, etc.

**Application Class Loader:**

Extiende de *Extension Class Loader* y básicamente es responsable de cargar las clases de tu aplicación. Carga los archivos presentes en el *classpath*, por defecto el *classpath* apunta al directorio actual de tu aplicación

**Linking:**

**Verification:**

Esta fase checa la correcta estructura del archivo .class, verifica que la sintaxis sea la correcta (tipos de datos, operadores, referencias a funciones o campos no existentes, etc). Ayuda a identificar y prevenir la ejecución de código malicioso que intente explotar alguna vulnerabilidad o que pueda causar un comportamiento inesperado.

**Preparation:**

En esta fase, la JVM reserva o asigna memoría para los campos estáticos de una clase o interfaz e inicializa los valores por defecto. Por ejemplo si en una clase tenemos *private static Boolean enabled = true*, durante esta fase se le reserva memoria y se incializa su valor a true.

**Resolve:** 

En esta fase las referencias simbólicas son reemplazadas por referencias directas

*Referencia simbólica:*

When a class is compiled, it might contain references to other classes, methods, or fields. However, these references are not stored as absolute paths or memory addresses within the class file. Instead, they are represented symbolically using names and descriptors. This makes the compiled code more portable and easier to maintain.

**What Does Resolution Do?**

The resolution phase takes these symbolic references and replaces them with direct references that the JVM can use effectively. Here's a breakdown of its tasks:

- **Class Resolution:** It identifies the actual class objects corresponding to the symbolic names of other classes referenced within the current class. This involves searching the loaded classes accessible to the current class loader.
- **Field Resolution:** It resolves symbolic references to fields within the current class or its superclasses. It verifies the field's existence, type, and access modifiers.
- **Method Resolution:** It finds the actual method objects corresponding to symbolic references to methods within the current class, its superclasses, or implemented interfaces. It considers method overloading and overriding rules to identify the most appropriate method implementation.

**Importance of Resolution:**

The resolution phase is essential for several reasons:

- **Correct Execution:** By resolving symbolic references, the JVM ensures it knows exactly which classes, methods, and fields to interact with at runtime. This is crucial for proper program execution and avoids errors due to unresolved references.
- **Dynamic Binding:** In cases of method overriding (subclasses providing their own implementation of inherited methods), resolution helps determine the most specific method to be invoked based on the actual object type at runtime (dynamic binding).

**How Resolution Happens:**

The resolution process can be either eager or lazy:

- **Eager Resolution:** Some JVM implementations resolve all symbolic references in a class at once during the linking stage. This approach simplifies runtime execution but might lead to unnecessary resolution if some references are never used.
- **Lazy Resolution:** Other implementations perform resolution on-demand, only when a specific reference is encountered during program execution. This can be more efficient for large classes with unused references but might introduce a slight overhead at runtime.

**Initialization:**

1. **Execution of Static Initializers and Static Field Initializers**
    
    - During the initialization phase, the JVM executes the static initializers (`static { ... }` blocks) and static field initializers of the class.
    - These initializers are executed in the order they appear in the class. They run only once, when the class is initialized.
2. **Preparation of Class Variables**
    
    - Any static variables defined in the class are initialized to their default values (e.g., `0` for numeric types, `null` for object references, etc.) before the static initializers run.
    - After the default initialization, the static initializers and static field initializers assign the specified values to these variables.
3. **Ensuring Class Initialization Order**
    
    - If a class has a superclass, the superclass is initialized first before the subclass. This ensures that the inheritance hierarchy is properly set up.
    - Similarly, if the class has any static dependencies (other classes or interfaces with static fields or initializers that must be accessed), those dependencies are initialized before the current class.

**Example:**

Consider the following Java class with static initializers:

```
public class ExampleClass {
    static int staticVar = 10;
    static {
        staticVar = 20;
        System.out.println("Static initializer block executed.");
    }
    
    public static void main(String[] args) {
        System.out.println("Main method executed.");
        System.out.println("Static variable value: " + staticVar);
    }
}

```

When `ExampleClass` is loaded and initialized, the following steps occur:

1. **Default Initialization:**
    
    - `staticVar` is initially set to its default value (`0` for an `int`).
2. **Static Field Initialization:**
    
    - `staticVar` is assigned the value `10`.
3. **Static Initializer Block Execution:**
    
    - The static initializer block runs, changing `staticVar` to `20` and printing "Static initializer block executed."
4. **Main Method Execution:**
    
    - Finally, the `main` method is invoked, which prints the messages and the value of `staticVar`.

```
Static initializer block executed.
Main method executed.
Static variable value: 20
```

**Runtime Data Area:**

![[runtime_data_area.png]]

**Method Area:**

All the class level data such as the run-time constant pool, fields and method data, and the code for methods and constructors. 
If the memory available in the method area is not sufficient for the program startup, the JVM throws an OutOfMemoryError. 
The method area is created on the virtual machine start-up, and there is only one method area per JVM.

**Function:**

- The Method Area is shared among all threads.
- It stores per-class structures such as the runtime constant pool, field and method data, the code for methods, and the code for constructors and initializers (including static initializers).
- It also contains information about the class and interface types, including their names, fields, methods, and bytecode.

**Components Stored in the Method Area:**

1. **Class Information:**
    
    - Fully qualified name of the class.
    - Fully qualified name of the immediate superclass (unless it's `java.lang.Object`).
2. **Runtime Constant Pool:**
    
    - Contains constants such as literals and symbolic references that are referenced by the code of the class.
3. **Field Data:**
    
    - Information about the fields of the class including their names, types, and modifiers (e.g., `static`, `final`).
4. **Method Data:**
    
    - Information about the methods of the class including their names, return types, parameters, and bytecodes.
5. **Method Code:**
    
    - The compiled code of the methods and constructors.

```
public class ExampleClass {
    private static final int STATIC_CONSTANT = 10;
    private int instanceVariable;
    
    static {
        System.out.println("Static initializer block");
    }

    public ExampleClass(int instanceVariable) {
        this.instanceVariable = instanceVariable;
    }

    public void instanceMethod() {
        System.out.println("Instance Method");
    }

    public static void staticMethod() {
        System.out.println("Static Method");
    }
}

```

##### What Goes into the Method Area

1. **Class Information:**
    
    - `ExampleClass` and its superclass `java.lang.Object`.
2. **Runtime Constant Pool:**
    
    - Constants used in `ExampleClass`, such as the string literals `"Static initializer block"`, `"Instance Method"`, and `"Static Method"`.
    - Symbolic references for the field and method names.
3. **Field Data:**
    
    - `private static final int STATIC_CONSTANT`
    - `private int instanceVariable`
4. **Method Data:**
    
    - `public ExampleClass(int instanceVariable)`
    - `public void instanceMethod()`
    - `public static void staticMethod()`
5. **Method Code:**
    
    - Bytecode for the constructor `ExampleClass(int instanceVariable)`.
    - Bytecode for `instanceMethod()`.
    - Bytecode for `staticMethod()`.
    - Bytecode for the static initializer block.

When the JVM loads `ExampleClass`, it parses the class file and loads the information into the Method Area. The class-level data, such as field information (`STATIC_CONSTANT`, `instanceVariable`), method information (`instanceMethod()`, `staticMethod()`), and the runtime constant pool (string literals and symbolic references), are stored in the Method Area. This shared memory area is then accessed by different threads as needed during the execution of the program.

By organizing class-level information in the Method Area, the JVM ensures efficient and consistent access to class data across different threads. This is crucial for the performance and correctness of Java applications, especially those involving multiple threads.

**Heap Area:**

All the objects and their corresponding instance variables and arrays are stored here.
This is the run-time data area from which memory for all class instances and arrays is
allocated. The heap is created on the virtual machine start-up, and there is only one heap area per JVM.

![[heap_area.png]]

**Stack area:**

All local variables and partial results are stored here.For every method call, one entry is made in the stack memory which is called as Stack Frame. The Stack Frame is divided into three sub-parts: 

• Local Variables 
• Operand Stack 
• Frame Data

**Function:**

- The Stack Area stores frames, which hold local variables, operand stacks, and other information for each method invocation.
- Each frame contains:
    - Local variable array: Stores local variables, including parameters and method-specific variables.
    - Operand stack: Used for intermediate operations and storing partial results.
    - Frame data: Includes method return address, a reference to the runtime constant pool of the current class, and other information.

**Components Stored in the Stack Area:**

1. **Local Variables:**
    - Method parameters and local variables.
2. **Operand Stack:**
    - Stores intermediate calculations and results during method execution.
3. **Frame Data:**
    - Return addresses, reference to runtime constant pool, etc.

**Key Characteristics:**

- Each thread has its own JVM stack.
- Each method call creates a new frame and adds it to the stack.
- When a method call is complete, the frame is removed from the stack.
- The stack operates in a Last-In-First-Out (LIFO) manner.

```
public class ExampleStack {
    public static void main(String[] args) {
        ExampleStack example = new ExampleStack();
        int result = example.calculateSum(5, 10);
        System.out.println("Sum: " + result);
    }

    public int calculateSum(int a, int b) {
        int sum = a + b;
        return sum;
    }
}
```

When the `main` method of `ExampleStack` is executed, the following steps occur in the stack area:

1. **Frame for `main` Method:**
    
    - **Local Variables:**
        - `String[] args`: Reference to the command-line arguments array.
        - `ExampleStack example`: Reference to the `ExampleStack` object.
        - `int result`: Stores the result of the `calculateSum` method.
    - **Operand Stack:**
        - Used for intermediate calculations.
    - **Frame Data:**
        - Return address for the `main` method.
2. **Frame for `calculateSum` Method:**
    
    - **Local Variables:**
        - `int a`: Value `5`.
        - `int b`: Value `10`.
        - `int sum`: Stores the sum of `a` and `b`.
    - **Operand Stack:**
        - Used for the addition operation.
    - **Frame Data:**
        - Return address for the `calculateSum` method.

### Step-by-Step Execution:

1. **main Method:**
    
    - Frame for `main` method is pushed onto the stack.
    - Local variables are initialized (`args`, `example`, `result`).
2. **calculateSum Method:**
    
    - Frame for `calculateSum` is pushed onto the stack.
    - Local variables are initialized (`a`, `b`, `sum`).
    - Operand stack is used to calculate `sum = a + b`.
    - The result `15` is stored in `sum` and returned to the `main` method.
3. **Back to main Method:**
    
    - Frame for `calculateSum` is popped from the stack.
    - The return value `15` is assigned to `result`.
    - `System.out.println("Sum: " + result)` is executed, printing `Sum: 15`.

The Stack Area is fundamental for method execution in Java. Each thread has its own stack that holds frames for method invocations. These frames contain local variables, operand stacks for intermediate calculations, and frame data. The stack ensures that each method's execution context is maintained separately, providing isolation and efficient execution of method calls.

**PC Register:**

The JVM supports multiple threads at the same time. Each thread has its own PC Register to hold the address of the currently executing JVM instruction. Once the instruction is executed, the PC register is updated with the next instruction.

**Native method stack:**

The JVM contains stacks thatsupport native methods.These methods are written in a
language other than the Java programming language, such as C
and C++.For every thread created, a separate native method stack is
allocated.

**Execution Engine:**

![[jvm_execution_engine.png]]

**Interpreter:**

The interpreter reads and executes the bytecode instructions line by line. Due to the line by line execution, the interpreter is comparatively slower. When a method is called multiple
times, every time a new interpretation is required. Unlike a compiler that translates code all at once, the Interpreter translates bytecode to machine code instruction by instruction at runtime.

Limitations of the Interpreter:

1. **Performance:**
    
    - Interpreted code generally runs slower compared to compiled code. Each instruction is interpreted and executed one at a time, which can introduce overhead.
    
2. **Repetition Overhead:**
    
    - Frequently executed code (e.g., loops) suffers from the overhead of re-interpretation in every iteration.

![[jvm_interpreter_example.png]]

**JIT Compiler:**

Unlike a traditional compiler that translates source code directly into machine code before program execution, a JIT compiler operates **dynamically**. It waits until runtime to analyze which parts of the program are being used frequently (hotspots) and then translates those specific bytecode sections into native machine code for the underlying processor architecture.

**Benefits of JIT Compilation:**

- **Performance Enhancement:** Native machine code is typically much faster to execute compared to interpreted bytecode. By focusing on frequently used code sections, the JIT compiler significantly improves the overall performance of Java applications as execution progresses.
- **Startup Speed:** Unlike a traditional compiler that requires upfront compilation of the entire program, the JIT compiler allows the application to start executing bytecode immediately. This translates to faster startup times.

 **Components of JIT Compiler:**

 **1. Profiler:**

- This component acts as the **performance analyst**. It monitors the execution of bytecode within the JVM and identifies frequently executed code sections, also known as hotspots.
- By pinpointing these hotspots, the profiler guides the JIT compiler in prioritizing which parts of the bytecode to optimize for faster execution.

**2. Code Optimizer (sometimes called "Intermediate Code Optimizer")**

- Once a hotspot is identified, the optimizer takes over. It analyzes the bytecode instructions within the hotspot and attempts to **improve its efficiency** without altering its functionality.
- Common optimization techniques include:
    - **Dead code elimination:** Removing unused bytecode instructions.
    - **Strength reduction:** Replacing complex operations with simpler ones.
    - **Common subexpression elimination:** Avoiding redundant calculations of the same expression.
- By optimizing the bytecode, the code optimizer paves the way for smoother and faster execution.

**3. Intermediate Code Generation (sometimes called "High Level IR")**

- This stage takes the optimized bytecode as input and translates it into an **intermediate representation (IR)**. This IR is a format that is more suitable for further optimization and target code generation.
- The IR is typically a machine-independent representation that captures the essential logic of the code, making it easier for the next stage to generate efficient machine code.

**4. Target Code Generator**

- This component takes the optimized IR as input and generates the final output: **native machine code** specifically tailored for the processor architecture the JVM is running on.
- The target code generator leverages the processor's capabilities to create highly optimized machine instructions that can be executed very efficiently.

**Garbage Collector:**

The Garbage Collector (GC) collects and removes unreferenced objects.
It is the process of reclaiming the runtime unused memory automatically by destroying
them.

It involves two phases - Mark and Sweep

- **Mark Phase**:
    - Identifies all reachable objects by traversing from GC roots.
    - Marks each reachable object.
- **Sweep Phase**:
    - Reclaims memory from unmarked (unreachable) objects.
    - Prepares memory for future allocations.

Garbage Collections is done automatically by the JVM at regular intervals and does not
need to be handled separately.

There are three types of GC in the JVM - Serial, Parallel, and G1

Java's Garbage Collection (GC) mechanism includes several different types of garbage collectors, each designed to optimize memory management for different types of applications and workloads. Here are three common garbage collectors used in the Java Virtual Machine (JVM):

**1. Serial Garbage Collector**

**Description:**

- The Serial Garbage Collector is the simplest and oldest garbage collector in the JVM.
- It uses a single thread to perform all garbage collection work, including both minor (young generation) and major (old generation) collections.

**How it Works:**

- **Young Generation Collection:** It stops all application threads (Stop-the-World pause) and then copies live objects from the young generation to the old generation or survivor spaces.
- **Old Generation Collection:** It performs a mark-and-sweep compact algorithm on the old generation.

**Pros:**

- Simplicity and ease of implementation.
- Lower memory overhead due to single-threaded operation.

**Cons:**

- Not suitable for large, multi-threaded applications as it can lead to significant pauses (Stop-the-World).
- Poor performance on multi-core systems as it does not leverage parallelism.

**Usage:**

- Best suited for single-threaded applications or applications with small heaps.

**2. Parallel Garbage Collector**

**Description:**

- Also known as the Throughput Collector, the Parallel Garbage Collector uses multiple threads to perform both minor and major collections.
- It aims to maximize throughput (i.e., the amount of work done by the application in a given time) by minimizing GC pause times.

**How it Works:**

- **Young Generation Collection:** It uses multiple threads to copy live objects to the survivor spaces or old generation.
- **Old Generation Collection:** It uses multiple threads for the mark-and-sweep-compact process.

**Pros:**

- Reduces GC pause times by performing collections in parallel.
- Better performance on multi-core systems.

**Cons:**

- Can lead to higher memory overhead due to the use of multiple threads.
- Not ideal for applications that require low-latency GC pauses.

**Usage:**

- Suitable for applications that prioritize high throughput and can tolerate longer GC pauses.

**3. G1 Garbage Collector**

**Description:**

- The Garbage First (G1) Garbage Collector is designed to balance throughput and low-latency requirements.
- It divides the heap into regions and performs garbage collection in parallel across these regions.
- G1 aims to provide predictable pause times by performing incremental collections.

**How it Works:**

- **Young Generation Collection:** G1 identifies and collects regions with the most garbage first (hence "Garbage First"), using multiple threads to evacuate live objects to empty regions.
- **Old Generation Collection:** It performs a concurrent mark-and-sweep process and evacuates live objects to compact regions.

**Pros:**

- More predictable GC pause times, making it suitable for applications with low-latency requirements.
- Efficient at handling large heaps due to its regional approach.

**Cons:**

- More complex than Serial and Parallel collectors.
- Higher computational overhead due to its concurrent and parallel nature.

**Usage:**

- Suitable for large applications requiring a balance between high throughput and low-latency GC pauses.

| Garbage Collector | Description                                   | Pros                                                | Cons                                        | Suitable For                                    |
| ----------------- | --------------------------------------------- | --------------------------------------------------- | ------------------------------------------- | ----------------------------------------------- |
| Serial            | Single-threaded, simple GC                    | Low memory overhead                                 | Long GC pauses, not for multi-threaded apps | Single-threaded or small heap applications      |
| Parallel          | Multi-threaded, high throughput               | Reduced GC pause times, good on multi-core          | Higher memory overhead, longer GC pauses    | High throughput applications                    |
| G1                | Regional, balanced throughput and low latency | Predictable pause times, efficient with large heaps | Complex, higher computational overhead      | Large applications needing balanced performance |

**Java Native Interface (JNI)**

Java supports execution of native code via Java Native Interface (JNI).
JNI acts as a bridge for permitting the supporting packages for other programming
languages such as C, C++, etc.
Helpful in cases where you need to write code that is not entirely supported by Java, like
some platform specific features that can only be written in C.
Native Method Libraries are libraries that are written in other programming languages,
such as C, C++, and assembly.
#### Modificadores de Acceso:
![[modificadores_acceso.png]]


Clases wrappers tipos de datos primitivos: 

![[wrappers_tipo_datos_primitivos.png]]

Stack y Memory Heap:

Los objetos son referencias a un espacio en memoria.  
🎩 La mayoría de lenguajes de programación utilizan dos tipos de memorias: **Stack** y **Heap**.  
📁 La memoria **Stack** es muy rápida, pero sin tanto espacio. Aquí guardamos los valores primitivos de nuestras variables (true, false, ‘JuanDC’, 16, etc).  
🌪 La memoria **Heap** es un poco más lenta y nos permite guardar grandes cantidades de información. Son como los tornados: grandes, lentos y desordenados (😬). En esta memoria guardamos los valores de los objetos, las instancias de nuestras clases.

![[memory_stack_heap_1.png]]

Stack Memory: Se guarda la referencia a las funciones que se están ejecutando y sus varibales locales de tipos de datos primitivos.

Memory Heap: Se guardan variables globales y objetos cuyo ciclo de vida es mayor al de la ejecución de una función.

A continuación en la imagen, vemos como la variable global *MAX_AGE*  se guarda en el 
memory Heap.

![[memory_heap_global_variable.png]]


Por ejemplo , a continuación vemos como la variable today su valor como es por referencia se guarda en el heap, en el stack vamos a tener una referencia a la dirección de Mm donde se encuentra su contenido en el Mm heap

![[heap_variable.png]]

Una vez que la función termina de ejecutarse , como ya no hay ninguna variable apuntando
a dicho contenido, una vez que pasa el garbage collector, elimina el contenido de dicha variable porque ya no hay nadie haciendo referencia al mismo

![[garbage_collector.png]]

Referencias:

https://www.youtube.com/watch?v=5OJRqkYbK-4


-- Clases anidadas: Se usan mucho como clases Helpers. Se usan en  casos donde una clase sólo tiene sentido en el contexto de la lógica de negocio de otra, como por ejemplo,
la clase Doctor y AvailableAppoiment, la clase AvailableAppoiment sólo tiene sentido en 
el caso de un doctor, posiblemente ninguna otra clase del proyecto la use, ya que su función
básicamente es encapsular los datos de la cita de un doctor.

![[clases_anidadas_java.png]]

Ejemp 1:

```
class ClaseExterior {

  static class ClaseEstaticaAnidada {
  
  }

  class ClaseInterna {
  
  }
 
}
```

Ejemp 2 (Clases estáticas):

```
public class Enclosing {
  private static int x = 1;
  
  public static class StaticNested {
     private void run() {
          // tu implementancion
     }
  }
}

public class Main {
  public static void main(String[] args) {
      Enclosing.StaticNested = new Enclosing.StaticNested();
      nested.run()
  }
}
```

**Nota:** En el ejemplo anterior el *new* se le está haciendo a la clase Enclosing no al StaticNested. Esto porque para acceder la clase estática necesitamos hacerlo a través
de Enclosing.

La clases internas pueden acceder a los atributos de la clase de afuera, pero si la clase  interna es estática, sólo podrá acceder a atributos estáticos de la clase externa.

```
class NestedClass {  
  
    String myName = "outerclass";  
    private static String staticName = "outerclass";  
  
    private class InnerClass {  
  
        String myName = "innerClass";  
  
        void printNames() {  
            System.out.println(  
                    "I can access both static & non-static members of my outer class : " + staticName + " " + myName);  
        }  
    }  
  
    void createInnerClassInstance() {  
        // Creating inner class instance  
        InnerClass ic = new InnerClass();  
        ic.printNames();  
    }  
  
    static class StaticInnerClass {  
  
        String myName = "staticInnerClass";  
  
        void printName() {  
            System.out.println("I can access static members of my outerclass but not non-static ones: " + staticName);  
        }  
    }  
}
```

-- Collections:

![[java_collections.png]]

![[collections_2.png]]

  List:
     - Los elementos se van insertando uno detrás de otro y preservan ese orden
     - Puede tener elementos repetidos o duplicados
     - Esta interfaz es implementada por las clases ArrayList (hace uso de un array) y LinkedList (hace uso de una lista doblemente enlazada)

  Set: 
     - El orden de inserción de los elementos, no es preservado
     - No se permiten elementos duplicados
     - Es implementado por la clase HashSet y LinkedHashSet

   Queue (Interfaz):
     - Hereda de Collection 
     - Es implementada por la clase PriorityQueue
     
   Maps (Interfaz): 
     - No hereda de la de Collections
     - Está conformado por elemento (objetos) con el formato llave/valor
     - Es implementada por las clases HashMap y LinkedHasMap

![[Diagrama_decision_uso_colecciones.png]]

Diferencia entre sobre carga de métodos (Method Overload) y polimorfismo (Polimorphism):

Method overloading and polymorphism are both concepts in object-oriented programming, but they serve different purposes:

1. **Method Overloading**:
    - Method overloading refers to defining multiple methods in the same class with the same name but different parameters.
    - These methods can have different numbers or types of parameters.
    - Overloaded methods are invoked based on the number and types of arguments passed during the method call.
    - Method overloading is a form of compile-time polymorphism or static polymorphism.
    - It provides a way to define multiple behaviors for a method based on the type or number of arguments, making code more readable and expressive.

Example of method overloading:

```
class Calculator {
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }
}

```

2. **Polymorphism**:
    - Polymorphism is the ability of an object to take many forms. In Java, polymorphism is achieved through method overriding.
    - Method overriding occurs when a subclass provides a specific implementation of a method that is already defined in its superclass.
    - When a subclass object is used to invoke the overridden method, the subclass's method is called instead of the superclass's method.
    - Polymorphism allows objects of different classes to be treated as objects of a common superclass.
    - It is a form of run-time polymorphism or dynamic polymorphism.

Example of polymorphism:

```
class Animal {
    void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    void makeSound() {
        System.out.println("Dog barks");
    }
}

class Cat extends Animal {
    @Override
    void makeSound() {
        System.out.println("Cat meows");
    }
}

Animal animal1 = new Dog();
Animal animal2 = new Cat();
animal1.makeSound(); // Output: Dog barks
animal2.makeSound(); // Output: Cat meows

```

Método *Equals()*: Regresa la dirección de Mm del objeto

Método *hashCode()*: Regresa el Object hashCode que no es más que la dirección en Mm del objeto en código hexadecimal. Por lo tanto si dos objetos son iguales *Equals()* regresa true, su *hashCode()* deben ser iguales también.


-- Porque Java permite que algunas interfaces incluyan metodos con implementaciones por defecto

Java allows adding implementation in methods of an interface to address the following problems:

1. **Backward compatibility**: It enables adding new methods to existing interfaces without breaking the implementation classes that already exist. Existing code that implements the interface will continue to work without modification.
    
2. **Default behavior**: It provides a default implementation for methods in an interface, which can be overridden by implementing classes. This allows interface designers to provide a common implementation that can be reused by multiple implementing classes.
    
3. **Evolution of APIs**: It facilitates the evolution of APIs by allowing additional methods to be added to interfaces over time. This allows for the gradual expansion of functionality without requiring immediate changes to all implementing classes.
    
4. **Reducing boilerplate code**: It reduces the need for boilerplate code in implementing classes by providing default implementations for common methods. This leads to cleaner and more concise code in implementing classes.
    

Overall, adding implementation in methods of an interface enhances the flexibility, extensibility, and maintainability of Java codebases.

Ahora bien,  Que ventajas ofrece hacer esto en lugar de usar clases abstractas ?

Using interfaces with default methods offers several advantages over abstract classes:

1. **Multiple inheritance**: In Java, a class can implement multiple interfaces but can extend only one abstract class. This allows for greater flexibility in designing class hierarchies.
    
2. **Separation of concerns**: Interfaces define contracts without specifying implementation details, promoting better separation of concerns. Implementing classes can focus solely on implementing the contract defined by the interface.
    
3. **Mixins**: Default methods in interfaces allow for mixin-like behavior, where functionality can be added to multiple classes without creating a common superclass. This is not possible with abstract classes, which require subclassing.
    
4. **Evolution**: Interfaces can evolve independently of implementing classes. Default methods can be added to interfaces in later versions of an API without breaking existing code, providing better support for API evolution.
    
5. **Code reuse**: Interfaces with default methods promote code reuse by allowing multiple classes to share common behavior. This is especially useful when multiple classes have similar functionality but do not share a common ancestor.
    

While abstract classes have their place in Java, interfaces with default methods provide a more flexible and composable approach, especially in scenarios where multiple inheritance, mixin-like behavior, or API evolution are important considerations.

-- Funciones o expresiones Lambda:

Lambda expressions in Java are a feature introduced in Java 8 that allow you to treat functionality as a method argument, or to create anonymous functions. They provide a concise way to represent one-method interfaces (functional interfaces) using a more readable and compact syntax. Lambda expressions are particularly useful when you need to pass behavior as a parameter, for example when working with collections or threads. They help in writing more expressive and succinct code, especially when dealing with functional interfaces such as Runnable or Comparator. Lambda expressions can significantly reduce the amount of boilerplate code required for anonymous classes. Here's a basic example:

```
List<String> names = Arrays.asList("Alice", "Bob", "Charlie");

// Using lambda expression to sort the list
Collections.sort(names, (String s1, String s2) -> s1.compareTo(s2));

// Output the sorted list
System.out.println(names);
```

In this example, the lambda expression `(String s1, String s2) -> s1.compareTo(s2)` is used as an argument to the `sort` method of the `Collections` class to define the sorting order.

Comparator using Anonymous Class:

```
  Comparator<Integer> descendingComparator = new Comparator<Integer>() {

    @Override
    public int compare(Integer i1, Integer i2) {
        return i2 - i1;
    }
   };
   PriorityQueue q = new PriorityQueue(descendingComparator);
```

Comparator using Lambda

```
Comparator<Integer> descendingComparator = (i1, i2) -> {
    return i2 - i1;
};

PriorityQueue q = new PriorityQueue(descendingComparator);
```

-- Crear un nuevo proyecto Spring Boot con Spring initializr

1-) We access to a https://start.spring.io/

![[Spring initializr.png]]

2-) Then we select Project (Maven or Gradle), Language (Java), SpringBoot version (3.4.2) and project metadata(Group: com.microservices, Artifact: loan, name: loan) and Packaging (Jar)

3-) In case be needed you can add dependencies in *ADD DEPENDENCIES* button (Spring Web and Lombok)

4-) Download  the initial project clicking on *GENERATE* button

-- Crear un proyecto CLI mediante Maven:

1-) Nos colocamos en la ruta donde queremos crear el proyecto (`/var/www/html/localhost`) y ejecutamos el siguiente comando:

```
mvn archetype:generate -DgroupId=com.nubank.cli -DartifactId=capitalGainTaxes -DarchetypeArtifactId=maven-archetype-quickstart -DinteractiveMode=false
```

```
capitalGainTaxes
 ├── pom.xml
 ├── src
 │   ├── main
 │   │   ├── java
 │   │   │   └── com
 │   │   │       └── nubank
 │   │   │           └── cli
 │   │   │               └── App.java
 │   ├── test
 │   │   ├── java
 │   │   │   └── com
 │   │   │       └── nubank
 │   │   │           └── cli
 │   │   │               └── AppTest.java

```
