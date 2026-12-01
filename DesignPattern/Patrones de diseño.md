
--  Arbol de decisiones para saber en cada momento que patrón de diseño usar

https://medium.com/womenintechnology/stop-memorizing-design-patterns-use-this-decision-tree-instead-e84f22fca9fa

-- **Bridge Pattern Desgin**

The **Bridge** pattern is a structural design pattern that decouples an abstraction from its implementation, allowing them to vary independently. This pattern is particularly useful when both the abstraction and the implementation need to be extended or changed independently of each other.

**Abstraction**: This represents the high-level control or interface that the client interacts with. It typically maintains a reference to an implementation object.

**Implementation**: This defines the lower-level operations that are specific to the implementation. It's often an interface or abstract class that can have multiple concrete implementations.

**Decoupling**: The key idea is that the abstraction and the implementation are not tightly bound. The abstraction delegates the implementation to an "implementor" object, which means that the two can evolve independently.

**When to use it:**

- **Avoiding a Cartesian Product of Classes**: When you have multiple dimensions of variation in your objects, such as shapes (e.g., Circle, Square) and colors (e.g., Red, Blue), the number of classes needed can multiply rapidly (e.g., RedCircle, BlueCircle, RedSquare, BlueSquare). The Bridge pattern helps avoid this explosion by separating the dimensions.

- **Decoupling Abstraction from Implementation**: When you want to separate a high-level abstraction from the details of its implementation so that both can be developed and modified independently.

- **Evolving Implementations**: When the implementation of an abstraction might change over time or need to be replaced dynamically at runtime.

**Ejemplos:**

**Remote Control for Various Devices**

In a home automation system, you might have different devices (e.g., TV, Sound System, Lights, Radio) that can be controlled using different remotes (e.g., Basic Remote, Advanced Remote). The Bridge pattern can decouple the control from the device, allowing you to create versatile and extendable remote control systems.

Las clases *Device* actúan como implementación, mientras que las clases
*Remote* actúan como abstracción.


![[remote_device_bridge_design_pattern.png]]

En la imagen anterior opdemos ver como tenemos varios electrodomésticos con los que necesitamos interactúar, sin embargo todos estos dispositivos tienen las misma funcionalidades ("Habilitar", "Deshabilitar", "ObtenerVolumen", etc) a estos son los que el patrón de diseño les llama *Implementaciones*, son sobre los que recae las acciones que se quieren ralizar en el sistema, o sea, realizan al final del día la acción en sí misma. Mientras que los Remote son a los que se le conocen como *Abstracciones* porque  son los que indican al dispositivo la acción a realizar, pero sin importar que disposito sea, o sea, nos abstrae del dispositivo sobre el que se está haciendo la acción.

 La "abstracción" define la interfaz para la parte de "control" de las dos jerarquías de clase. Mantiene una referencia a un objeto de la jerarquía de "implementación" y delega todo el trabajo real a este objeto. O sea el control remote nos abstrae del dispositivo sobre el cual estamos actuando y la implementación, hace referencia al dispositivo sobre el que estamos actúando

```
 
 class RemoteControl is
    protected field device: Device

    constructor RemoteControl(device: Device) is
        this.device = device
       
     method togglePower() is
        if (device.isEnabled()) then
           device.disable()
        else
          device.enable()
 
      method volumeDown() is
        device.setVolume(device.getVolume() - 10)

      method volumeUp() is
        device.setVolume(device.getVolume() + 10)

      method channelDown() is
        device.setChannel(device.getChannel() - 1)

      method channelUp() is
          device.setChannel(device.getChannel() + 1)
```

 Puedes extender clases de la jerarquía de abstracción  independientemente de las clases de dispositivo.

```
class AdvancedRemoteControl extends RemoteControl is

method mute() is
    device.setVolume(0)
```

 La interfaz de "implementación" declara métodos comunes a todas las clases concretas de implementación. No tiene por qué coincidir con la interfaz de la abstracción. De hecho,
las dos interfaces pueden ser completamente diferentes. Normalmente, la interfaz de implementación únicamente proporciona operaciones primitivas, mientras que la
abstracción define operaciones de más alto nivel con base en las primitivas.

```
interface Device is
   method isEnabled()
   method enable()
   method disable()
   method getVolume()
   method setVolume(percent)
   method getChannel()
   method setChannel(channel)
```

Todos los dispositivos siguen la misma interfaz.

```
class Tv implements Device is
     // ...
     
class Radio implements Device is
      // ...
```

Es el código cliente el que decide con cual abstracción (control remoto) e implementación (dispositivo) trabajar en un momento determinado.

```
tv = new Tv()
remote = new RemoteControl(tv)
remote.togglePower()

radio = new Radio()
remote = new AdvancedRemoteControl(radio)

```


**Payment Processing System**

In a payment processing system, you may want to support different payment methods (e.g., credit cards, PayPal, bank transfers) and various payment gateways (e.g., Stripe, PayPal, Square). The Bridge pattern allows you to separate the payment type from the gateway, enabling flexible and scalable payment solutions.

En este caso las implementaciones son los diferentes Plataformas de Pago (Stripe,Paypal,Square)

```
// Implementor Interface
public interface PaymentGateway {
    void processPayment(String account, double amount);
}

// Concrete Implementors
public class StripeGateway implements PaymentGateway {
    @Override
    public void processPayment(String account, double amount) {
        System.out.println("Processing payment via Stripe for account " + account + " of amount " + amount);
    }
}

public class PayPalGateway implements PaymentGateway {
    @Override
    public void processPayment(String account, double amount) {
        System.out.println("Processing payment via PayPal for account " + account + " of amount " + amount);
    }
}
```

Y la abstracción es el pago en sí mismo  (Credit Card, Transferencia bancaria, deposito en efectivo, etc). 

```
// Abstraction
public abstract class Payment {
    protected PaymentGateway gateway;

    protected Payment(PaymentGateway gateway) {
        this.gateway = gateway;
    }

    public abstract void makePayment(double amount);
}

// Refined Abstraction 1
public class CreditCardPayment extends Payment {
    private String creditCardNumber;

    public CreditCardPayment(String creditCardNumber, PaymentGateway gateway) {
        super(gateway);
        this.creditCardNumber = creditCardNumber;
    }

    @Override
    public void makePayment(double amount) {
        gateway.processPayment(creditCardNumber, amount);
    }
}

// Refined Abstraction 2
public class BankTransferPayment extends Payment {
    private String bankAccount;

    public BankTransferPayment(String bankAccount, PaymentGateway gateway) {
        super(gateway);
        this.bankAccount = bankAccount;
    }

    @Override
    public void makePayment(double amount) {
        gateway.processPayment(bankAccount, amount);
    }
}
```

Es responsabilidad del cliente decidir que tipo de pago hacer y mediante que tipo de pasarela de pago realizarla.

```
// Usage
public class BridgePatternExample {
    public static void main(String[] args) {
        Payment payment1 = new CreditCardPayment("1234-5678-9012", new StripeGateway());
        payment1.makePayment(100.0);

        Payment payment2 = new BankTransferPayment("987654321", new PayPalGateway());
        payment2.makePayment(250.0);
    }
}
```

En resumen, tu para hacer un pago (Abstracción), necesitas un medio (Implementación) que es paypal, stripe, etc.

**Document Generation System**

Imagine a document generation system where you need to generate different types of documents (e.g., reports, invoices) in various formats (e.g., PDF, HTML). The Bridge pattern can help you separate the document type from the format, allowing each to vary independently.

Aquí las implementaciones corresponden al tipo de formato (PDF, HTML) en que se van a generar los reportes y las facturas. 

```
// Implementor Interface
public interface DocumentFormat {
    void generate(String content);
}

// Concrete Implementors
public class PDFFormat implements DocumentFormat {
    @Override
    public void generate(String content) {
        System.out.println("Generating PDF document with content: " + content);
    }
}

public class HTMLFormat implements DocumentFormat {
    @Override
    public void generate(String content) {
        System.out.println("Generating HTML document with content: " + content);
    }
}

```

Las abstracciones que son con las que interactúa el cliente hace referencia al tipo de documento que se quiere generar (Reporte o Factura)

```
// Abstraction
public abstract class Document {
    protected DocumentFormat format;

    protected Document(DocumentFormat format) {
        this.format = format;
    }

    public abstract void produce();
}

// Refined Abstraction 1
public class Report extends Document {
    private String reportData;

    public Report(String reportData, DocumentFormat format) {
        super(format);
        this.reportData = reportData;
    }

    @Override
    public void produce() {
        format.generate("Report Data: " + reportData);
    }
}

// Refined Abstraction 2
public class Invoice extends Document {
    private String invoiceData;

    public Invoice(String invoiceData, DocumentFormat format) {
        super(format);
        this.invoiceData = invoiceData;
    }

    @Override
    public void produce() {
        format.generate("Invoice Data: " + invoiceData);
    }
}

```

El cliente entonces decide que tipo de documento y formato de salida utilizar

```
// Usage
public class BridgePatternExample {
    public static void main(String[] args) {
        Document report = new Report("Monthly Sales Report", new PDFFormat());
        report.produce();

        Document invoice = new Invoice("Invoice #12345", new HTMLFormat());
        invoice.produce();
    }
}
```


**Report Generation in Healthcare**

In healthcare, a system might generate reports for different departments (e.g., Radiology, Cardiology) and output them in various formats (e.g., PDF, XML). The Bridge pattern allows you to manage different combinations of department reports and output formats without creating a complex hierarchy of classes.

Aquí las implmentaciones son el tipo formato en el que se van a generar los reportes (PDF, XML, etc)

```
// Implementor Interface
public interface ReportFormat {
    void export(String reportData);
}

// Concrete Implementors
public class PDFReport implements ReportFormat {
    @Override
    public void export(String reportData) {
        System.out.println("Exporting report to PDF: " + reportData);
    }
}

public class XMLReport implements ReportFormat {
    @Override
    public void export(String reportData) {
        System.out.println("Exporting report to XML: " + reportData);
    }
}

```

Mientras que las Abstracciones hacen referencias al Departamento al que va dirigido el reporte (Cardiología, Radiología etc)
```
// Abstraction
public abstract class DepartmentReport {
    protected ReportFormat reportFormat;

    protected DepartmentReport(ReportFormat reportFormat) {
        this.reportFormat = reportFormat;
    }

    public abstract void generateReport();
}

// Refined Abstraction 1
public class RadiologyReport extends DepartmentReport {
    public RadiologyReport(ReportFormat reportFormat) {
        super(reportFormat);
    }

    @Override
    public void generateReport() {
        reportFormat.export("Radiology Report Data");
    }
}

// Refined Abstraction 2
public class CardiologyReport extends DepartmentReport {
    public CardiologyReport(ReportFormat reportFormat) {
        super(reportFormat);
    }

    @Override
    public void generateReport() {
        reportFormat.export("Cardiology Report Data");
    }
}

```


El código cliente es reponsable de decidir tipo de formato (implementación) y el departamento (abstracción) al que va dirigido el reporte.

```
// Usage
public class BridgePatternExample {
    public static void main(String[] args) {
        DepartmentReport radiologyReport = new RadiologyReport(new PDFReport());
        radiologyReport.generateReport();

        DepartmentReport cardiologyReport = new CardiologyReport(new XMLReport());
        cardiologyReport.generateReport();
    }
}
```


-- **Composite Pattern:**

The **Composite** pattern is ideal for building hierarchical structures where individual objects and compositions of objects need to be treated uniformly. Here are several examples of how the Composite pattern can be applied in different business contexts:

The **Composite** pattern is particularly useful when dealing with a system that requires a hierarchical structure of objects where both individual objects and compositions of objects need to be treated uniformly. Here are some key situations where using the Composite pattern is recommended:

### 1. **Hierarchical Structures**

When your application involves a tree-like structure of objects, such as a file system, organizational chart, or graphical drawing, the Composite pattern is ideal. It allows you to represent both leaf objects (e.g., individual files or employees) and composite objects (e.g., directories or departments) in a consistent manner.

### 2. **Uniform Treatment of Individual and Composite Objects**

If you need to treat individual objects and groups of objects uniformly, the Composite pattern is a good fit. For example, in a graphics editor, shapes like circles, squares, and groups of shapes should all be manipulated in the same way. The Composite pattern allows you to apply the same operations (e.g., move, resize) to both single shapes and groups of shapes.

### 3. **Recursive Composition**

When objects need to be composed recursively, the Composite pattern provides a natural way to model these relationships. This is common in scenarios like document structures (e.g., a document composed of sections, which are composed of paragraphs, which are composed of sentences).

### 4. **Complexity Management**

If your application involves complex compositions of objects where you need to manage them as a whole, the Composite pattern helps reduce complexity. For instance, a user interface library might use the Composite pattern to allow individual widgets (buttons, text fields) and composite widgets (panels, forms) to be treated the same way.

### 5. **Component-Whole Relationships**

When your system has components that are part of a larger whole, and the whole should be able to perform operations on all its components in a consistent manner, the Composite pattern is appropriate. This allows operations like rendering, printing, or calculating to be applied across all parts of the hierarchy without needing to know whether an object is a leaf or a composite.

### 6. **Simplifying Client Code**

If you want to simplify client code by allowing it to work with simple and complex objects through a common interface, the Composite pattern is very useful. Clients can use a single interface to interact with all objects in the hierarchy, whether they are leaves or composites, without needing to check the object type.

### 7. **Dynamic Structure**

When the structure of your objects can change dynamically (e.g., adding or removing components), the Composite pattern provides the flexibility to manage this structure easily. This is useful in scenarios where the composition can vary at runtime, such as dynamic forms or menus.

Examples:

1. **Product Catalog in E-commerce:**

In an e-commerce platform, a product catalog can have individual items (e.g., a laptop) and groups of items (e.g., a laptop bundle with accessories). The Composite pattern allows you to treat both single products and bundles uniformly, enabling you to perform operations like calculating the total price or applying a discount.

Example:

```
// Component
public interface Product {
    double getPrice();
    String getName();
}

// Leaf
public class SingleProduct implements Product {
    private String name;
    private double price;

    public SingleProduct(String name, double price) {
        this.name = name;
        this.price = price;
    }

    @Override
    public double getPrice() {
        return price;
    }

    @Override
    public String getName() {
        return name;
    }
}

// Composite
public class ProductBundle implements Product {
    private String name;
    private List<Product> products = new ArrayList<>();

    public ProductBundle(String name) {
        this.name = name;
    }

    public void addProduct(Product product) {
        products.add(product);
    }

    @Override
    public double getPrice() {
        return products.stream().mapToDouble(Product::getPrice).sum();
    }

    @Override
    public String getName() {
        return name;
    }
}

// Usage
public class CompositePatternExample {
    public static void main(String[] args) {
        Product laptop = new SingleProduct("Laptop", 1000.0);
        Product mouse = new SingleProduct("Mouse", 50.0);
        Product keyboard = new SingleProduct("Keyboard", 75.0);

        ProductBundle laptopBundle = new ProductBundle("Laptop Bundle");
        laptopBundle.addProduct(laptop);
        laptopBundle.addProduct(mouse);
        laptopBundle.addProduct(keyboard);

        System.out.println("Product: " + laptopBundle.getName() + ", Total Price: " + laptopBundle.getPrice());
    }
}

```


### 2. **Corporate Structure in an Organization**

In a large organization, employees can be organized into departments and teams. The Composite pattern allows you to represent an employee hierarchy, where individual employees and departments (comprising multiple employees) can be treated uniformly. Operations like calculating the total budget or listing responsibilities can be applied to both individual employees and departments.

```
// Component
public interface Employee {
    String getDetails();
}

// Leaf
public class Developer implements Employee {
    private String name;
    private String role;

    public Developer(String name, String role) {
        this.name = name;
        this.role = role;
    }

    @Override
    public String getDetails() {
        return name + " (" + role + ")";
    }
}

// Leaf
public class Manager implements Employee {
    private String name;
    private String department;

    public Manager(String name, String department) {
        this.name = name;
        this.department = department;
    }

    @Override
    public String getDetails() {
        return name + " (Manager, " + department + ")";
    }
}

// Composite
public class Department implements Employee {
    private String name;
    private List<Employee> employees = new ArrayList<>();

    public Department(String name) {
        this.name = name;
    }

    public void addEmployee(Employee employee) {
        employees.add(employee);
    }

    @Override
    public String getDetails() {
        return "Department: " + name + "\n" + employees.stream().map(Employee::getDetails).collect(Collectors.joining("\n"));
    }
}

// Usage
public class CompositePatternExample {
    public static void main(String[] args) {
        Employee developer1 = new Developer("Alice", "Frontend Developer");
        Employee developer2 = new Developer("Bob", "Backend Developer");
        Employee manager = new Manager("Charlie", "Development");

        Department developmentDept = new Department("Development Department");
        developmentDept.addEmployee(developer1);
        developmentDept.addEmployee(developer2);
        developmentDept.addEmployee(manager);

        System.out.println(developmentDept.getDetails());
    }
}

```

3. **Menu System in a Restaurant**

```
// Component
public interface MenuComponent {
    void display();
}

// Leaf
public class MenuItem implements MenuComponent {
    private String name;
    private double price;

    public MenuItem(String name, double price) {
        this.name = name;
        this.price = price;
    }

    @Override
    public void display() {
        System.out.println(name + ": $" + price);
    }
}

// Composite
public class Menu implements MenuComponent {
    private String name;
    private List<MenuComponent> menuComponents = new ArrayList<>();

    public Menu(String name) {
        this.name = name;
    }

    public void add(MenuComponent component) {
        menuComponents.add(component);
    }

    @Override
    public void display() {
        System.out.println("\n" + name);
        for (MenuComponent component : menuComponents) {
            component.display();
        }
    }
}

// Usage
public class CompositePatternExample {
    public static void main(String[] args) {
        MenuComponent breakfastMenu = new Menu("Breakfast Menu");
        breakfastMenu.add(new MenuItem("Pancakes", 5.99));
        breakfastMenu.add(new MenuItem("Omelette", 7.99));

        MenuComponent lunchMenu = new Menu("Lunch Menu");
        lunchMenu.add(new MenuItem("Burger", 9.99));
        lunchMenu.add(new MenuItem("Salad", 6.99));

        MenuComponent mainMenu = new Menu("Main Menu");
        mainMenu.add(breakfastMenu);
        mainMenu.add(lunchMenu);

        mainMenu.display();
    }
}

```


### 4. **File System in an Operating System**

A file system can be represented using the Composite pattern, where files are treated as leaves and directories as composites. This structure allows you to perform operations like calculating the total size, listing contents, or performing searches across both files and directories uniformly.

```
// Component
public interface FileSystemComponent {
    void showDetails();
}

// Leaf
public class File implements FileSystemComponent {
    private String name;
    private long size;

    public File(String name, long size) {
        this.name = name;
        this.size = size;
    }

    @Override
    public void showDetails() {
        System.out.println("File: " + name + ", Size: " + size + " bytes");
    }
}

// Composite
public class Directory implements FileSystemComponent {
    private String name;
    private List<FileSystemComponent> components = new ArrayList<>();

    public Directory(String name) {
        this.name = name;
    }

    public void addComponent(FileSystemComponent component) {
        components.add(component);
    }

    @Override
    public void showDetails() {
        System.out.println("Directory: " + name);
        for (FileSystemComponent component : components) {
            component.showDetails();
        }
    }
}

// Usage
public class CompositePatternExample {
    public static void main(String[] args) {
        FileSystemComponent file1 = new File("file1.txt", 1000);
        FileSystemComponent file2 = new File("file2.jpg", 2000);
        
        Directory dir = new Directory("Documents");
        dir.addComponent(file1);
        dir.addComponent(file2);

        Directory root = new Directory("Root");
        root.addComponent(dir);
        
        root.showDetails();
    }
}

```

5. **Form Building in a Web Application**

In a web application, forms can contain individual fields (e.g., text input, checkbox) and groups of fields (e.g., address group containing street, city, zip code). The Composite pattern allows you to handle both individual fields and field groups uniformly when rendering the form or validating user input.

```
// Component
public interface FormElement {
    void render();
}

// Leaf
public class InputField implements FormElement {
    private String label;

    public InputField(String label) {
        this.label = label;
    }

    @Override
    public void render() {
        System.out.println("Rendering input field: " + label);
    }
}

// Composite
public class FieldSet implements FormElement {
    private String name;
    private List<FormElement> elements = new ArrayList<>();

    public FieldSet(String name) {
        this.name = name;
    }

    public void addElement(FormElement element) {
        elements.add(element);
    }

    @Override
    public void render() {
        System.out.println("Rendering fieldset: " + name);
        for (FormElement element : elements) {
            element.render();
        }
    }
}

// Usage
public class CompositePatternExample {
    public static void main(String[] args) {
        FormElement firstName = new InputField("First Name");
        FormElement lastName = new InputField("Last Name");
        
        FieldSet nameFieldSet = new FieldSet("Name Information");
        nameFieldSet.addElement(firstName);
        nameFieldSet.addElement(lastName);
        
        FieldSet form = new FieldSet("User Registration Form");
        form.addElement(nameFieldSet);
        
        form.render();
    }
}

```


--  **Facade Pattern:**

Es un patrón de diseño estructural que proporciona una interfaz simplificada a una biblioteca, un framework o cualquier otro grupo complejo de clases.

![[facade_design_pattern.png]]

En la imagen anterior se observa como una aplicación necesita interactúar con un conjunto de clases o framework complejo que permite la conversión de videos. Hay cierta complejidad en el modo en que se interactúa con estas clases por lo que una clase *Fachada* puede abstraer toda esta complejidad de interacción con el convertidor en ciertos métodos que sean quienes se encarguen de conocer como interactúar con ese sistema complejo y le brinden a la aplicación final métodos fáciles de usar.

# **Adapter Design Pattern Explained** 🛠️🔌

The **Adapter Pattern** is a **structural design pattern** that allows two incompatible interfaces to work together. It acts as a **bridge** between existing code and new implementations without modifying either.

---

## **🔑 Key Concepts**

1. **Incompatibility Problem:** Two systems/modules have different interfaces and cannot communicate directly.
2. **Wrapper (Adapter):** A class that converts one interface into another expected by the client.
3. **Reusability:** Enables the use of existing code without modification.
4. **Flexibility:** Facilitates integration of third-party APIs, legacy systems, or different libraries.

---

## **🧩 Main Components**

|**Component**|**Description**|
|---|---|
|**Target** 🎯|The interface expected by the client.|
|**Adaptee** 🏗️|The existing class with an incompatible interface.|
|**Adapter** 🔄|A class that converts the Adaptee’s interface into the Target’s interface.|
|**Client** 👤|The system that interacts with the Target (via the Adapter).|

---

## **📌 When to Use the Adapter Pattern?**

✅ **Legacy System Integration** – When you need to make old and new systems work together.  
✅ **Third-party API Wrapping** – When an external library’s interface differs from your expected format.  
✅ **Database Migration** – When switching databases that have different query interfaces.  
✅ **Hardware Drivers** – When writing software that works with multiple devices (e.g., USB devices).

---

## **💡 Advantages of the Adapter Pattern**

✔ **Improves Code Reusability** – Allows the use of existing classes without modification.  
✔ **Promotes Maintainability** – Adapts different interfaces without altering their internal code.  
✔ **Enhances Flexibility** – Easily integrates new components with minimal effort.

---

## **⚠️ Challenges of the Adapter Pattern**

❌ **Can Add Complexity** – Too many adapters might make the system harder to manage.  
❌ **Performance Overhead** – Extra layers may slightly impact performance.

---

## **🚀 End-to-End Example: Power Socket Adapter (Real-Life Analogy)**

**Scenario:** 🌍 You travel to Europe with a laptop that has a US power plug. Since European sockets are different, you need a power adapter.

1. **Adaptee:** ⚡ US Plug (works with US sockets).
2. **Target:** 🔌 European Socket (used in Europe).
3. **Adapter:** 🔄 A power adapter that converts a US plug to fit into a European socket.
4. **Client:** 🏨 A hotel in Europe that provides power via European sockets.

## **📝 Code Example: Using an Adapter in Software Code Example: Using an Adapter in Software

**Step 1: Define the Target Interface**

```
interface ModernPrinter {
    void print();
}
```

**Step 2: Define the Adaptee (LegacyPrinter)**

```
class LegacyPrinter {
    void printDocument() {
        System.out.println("Printing document using legacy printer...");
    }
}
```

**Step 3: Create the Adapter**

```
class LegacyPrinterAdapter implements ModernPrinter {
    private LegacyPrinter legacyPrinter;

    public LegacyPrinterAdapter(LegacyPrinter legacyPrinter) {
        this.legacyPrinter = legacyPrinter;
    }

    @Override
    public void print() {
        legacyPrinter.printDocument();
    }
}
```

**Step 4: Client Code**

```
public class Client {
    public static void main(String[] args) {
        LegacyPrinter legacyPrinter = new LegacyPrinter();
        ModernPrinter printer = new LegacyPrinterAdapter(legacyPrinter);

        printer.print();  // This will call the printDocument() method of LegacyPrinter
    }
}
```

**Output**

```
Printing document using legacy printer...
```

## **📌 Summary Table**

|**Aspect**|**Details**|
|---|---|
|**Type**|Structural Design Pattern|
|**Main Goal**|Allow incompatible interfaces to work together|
|**Key Components**|Target, Adaptee, Adapter, Client|
|**Best Use Cases**|Legacy systems, third-party APIs, database migration, hardware drivers|
|**Pros**|Reusability, maintainability, flexibility|
|**Cons**|Potential complexity, slight performance overhead|

---

## **🔚 Conclusion**

The **Adapter Pattern** is an essential tool when working with incompatible interfaces. It enables seamless integration between different components without modifying existing code. Whether you're integrating legacy systems, wrapping third-party APIs, or handling multiple file formats, **the Adapter Pattern simplifies compatibility issues**.

🚀 Now you're ready to apply it in real-world projects! 🚀


# **Decorator Design Pattern Explained** 🎨✨

The **Decorator Pattern** is a **structural design pattern** that allows you to dynamically add behavior to objects at runtime **without modifying their original code**. It is an **alternative to subclassing**, promoting **flexibility** and the **Open/Closed Principle**.

---

## **🔑 Key Concepts**

1. **Dynamic Behavior Extension** – New functionalities can be added to objects at runtime.
2. **Wrapper Approach** – Uses a wrapper class (Decorator) to enhance functionality.
3. **Maintains Original Interface** – The decorated object still behaves like the original.
4. **Promotes Composition Over Inheritance** – Avoids an explosion of subclasses.

---

## **🧩 Main Components**

|**Component**|**Description**|
|---|---|
|**Component** 🎯|The main interface or abstract class that defines the base behavior.|
|**Concrete Component** 🏗️|The actual object that implements the base behavior.|
|**Decorator** 🎭|An abstract class that implements the `Component` interface and wraps a `Concrete Component`.|
|**Concrete Decorator** 🎨|A subclass of `Decorator` that adds new functionalities.|
|**Client** 👤|The system that interacts with the decorated objects.|

---

## **📌 When to Use the Decorator Pattern?**

✅ **Adding features at runtime** – E.g., adding spell-checking, grammar correction, or auto-save to a text editor.  
✅ **Avoiding subclass explosion** – Instead of creating multiple subclasses, use decorators to mix features dynamically.  
✅ **Extending functionality in a flexible manner** – E.g., adding encryption or compression to data streams.  
✅ **Following the Open/Closed Principle** – New functionalities can be added **without modifying existing classes**.

---

## **💡 Advantages of the Decorator Pattern**

✔ **Promotes Code Reusability** – Reuse the same decorators in different contexts.  
✔ **Flexible Design** – Dynamically compose behaviors without modifying existing code.  
✔ **Avoids Class Explosion** – Reduces the need for multiple subclasses.  
✔ **Easy to Extend** – New behaviors can be added without modifying existing code.

---

## **⚠️ Challenges of the Decorator Pattern**

❌ **Can Become Complex** – Too many decorators can make code difficult to read.  
❌ **Debugging Can Be Tricky** – Since objects are wrapped dynamically, debugging requires extra effort.  
❌ **Order of Wrapping Matters** – The order in which decorators are applied may affect the final behavior.

---

## **🚀 End-to-End Example: Coffee Shop (Real-Life Analogy)**

### **Scenario:** ☕

A coffee shop sells **plain coffee**, but customers can add **milk, sugar, and whipped cream** to enhance it. Instead of creating a new class for every combination (e.g., `CoffeeWithMilkAndSugar`), we use **decorators** to dynamically add features.

---

### **📝 Code Example: Implementing Coffee Shop in Java**

Step 1: Define the Component (Base Interface)

```
// Component Interface
interface Coffee {
    String getDescription();
    double cost();
}

```

Step 2: Create the Concrete Component (Plain Coffee)

```
// Concrete Component
class SimpleCoffee implements Coffee {
    @Override
    public String getDescription() {
        return "Simple Coffee";
    }

    @Override
    public double cost() {
        return 5.0; // Base cost of coffee
    }
}

```

Step 3: Create the Decorator (Abstract Class)

```
// Decorator Abstract Class
abstract class CoffeeDecorator implements Coffee {
    protected Coffee decoratedCoffee; // Composition

    public CoffeeDecorator(Coffee coffee) {
        this.decoratedCoffee = coffee;
    }

    @Override
    public String getDescription() {
        return decoratedCoffee.getDescription(); // Forwarding
    }

    @Override
    public double cost() {
        return decoratedCoffee.cost(); // Forwarding
    }
}
```

Step 4: Create Concrete Decorators (Milk, Sugar, Whipped Cream)

```
// Concrete Decorator: Milk
class Milk extends CoffeeDecorator {
    public Milk(Coffee coffee) {
        super(coffee);
    }

    @Override
    public String getDescription() {
        return decoratedCoffee.getDescription() + ", Milk";
    }

    @Override
    public double cost() {
        return decoratedCoffee.cost() + 1.5; // Milk cost
    }
}

// Concrete Decorator: Sugar
class Sugar extends CoffeeDecorator {
    public Sugar(Coffee coffee) {
        super(coffee);
    }

    @Override
    public String getDescription() {
        return decoratedCoffee.getDescription() + ", Sugar";
    }

    @Override
    public double cost() {
        return decoratedCoffee.cost() + 0.5; // Sugar cost
    }
}

// Concrete Decorator: Whipped Cream
class WhippedCream extends CoffeeDecorator {
    public WhippedCream(Coffee coffee) {
        super(coffee);
    }

    @Override
    public String getDescription() {
        return decoratedCoffee.getDescription() + ", Whipped Cream";
    }

    @Override
    public double cost() {
        return decoratedCoffee.cost() + 2.0; // Whipped Cream cost
    }
}

```

Step 5: Use Decorators in the Client Code

```
public class CoffeeShop {
    public static void main(String[] args) {
        // Order a simple coffee
        Coffee myCoffee = new SimpleCoffee();
        System.out.println(myCoffee.getDescription() + " → $" + myCoffee.cost());

        // Add Milk
        myCoffee = new Milk(myCoffee);
        System.out.println(myCoffee.getDescription() + " → $" + myCoffee.cost());

        // Add Sugar
        myCoffee = new Sugar(myCoffee);
        System.out.println(myCoffee.getDescription() + " → $" + myCoffee.cost());

        // Add Whipped Cream
        myCoffee = new WhippedCream(myCoffee);
        System.out.println(myCoffee.getDescription() + " → $" + myCoffee.cost());
    }
}

```

## 📌 **Output of the Program**

```
Simple Coffee → $5.0
Simple Coffee, Milk → $6.5
Simple Coffee, Milk, Sugar → $7.0
Simple Coffee, Milk, Sugar, Whipped Cream → $9.0
```

## **📌 Summary Table**

|**Aspect**|**Details**|
|---|---|
|**Type**|Structural Design Pattern|
|**Main Goal**|Add functionality dynamically without modifying existing code|
|**Key Components**|Component, Concrete Component, Decorator, Concrete Decorators, Client|
|**Best Use Cases**|UI components, data encryption, logging, coffee shop items, notification services|
|**Pros**|Reusability, flexibility, avoids subclass explosion|
|**Cons**|Complexity, debugging difficulty, order of wrapping matters|

---

## **🔚 Conclusion**

The **Decorator Pattern** is a powerful and flexible way to **extend object functionality dynamically** without modifying their original structure. It follows the **Open/Closed Principle**, making it ideal for scenarios where **features need to be added at runtime**.

🚀 Now you're ready to use it in real-world applications! 🚀


# **Flyweight Design Pattern Explained** 🦋🎭

The **Flyweight Pattern** is a **structural design pattern** used to **reduce memory usage** and **improve performance** by **sharing objects** that are similar instead of creating multiple instances of the same data.

This pattern is useful when **many objects share common properties**, and **only a few attributes vary per instance**.

---

## **🔑 Key Concepts**

1. **Object Sharing** – Instead of creating multiple objects, share existing ones when possible.
2. **Intrinsic vs. Extrinsic State** – Separate **shared data (intrinsic)** from **unique data (extrinsic)**.
3. **Factory-Based Object Management** – A **Flyweight Factory** manages and reuses shared instances.
4. **Memory Optimization** – Reduces memory footprint when handling large numbers of objects.

---

## **🧩 Main Components**

|**Component**|**Description**|
|---|---|
|**Flyweight (Interface)** 🎭|Defines a common interface for shared objects.|
|**Concrete Flyweight** 🏗️|Implements `Flyweight`, storing shared (intrinsic) state.|
|**Flyweight Factory** 🏭|Manages and returns existing flyweight objects.|
|**Client** 👤|Uses flyweights, passing unique (extrinsic) data separately.|

---

## **📌 When to Use the Flyweight Pattern?**

✅ **Large number of similar objects** – Reduces memory usage by sharing instances.  
✅ **Common data across objects** – Separates shared (intrinsic) and unique (extrinsic) data.  
✅ **Performance improvement** – Reduces object creation overhead.  
✅ **Avoiding redundant storage** – Useful in text editors, game development, and caching.

---

## **💡 Advantages of the Flyweight Pattern**

✔ **Significant Memory Savings** – Reduces object duplication.  
✔ **Performance Boost** – Less memory allocation and garbage collection overhead.  
✔ **Improves Scalability** – Suitable for applications dealing with thousands/millions of objects.

---

## **⚠️ Challenges of the Flyweight Pattern**

❌ **Increased Code Complexity** – Requires additional logic for managing shared objects.  
❌ **Not Always Applicable** – Only useful when a large number of objects share common state.  
❌ **Difficult Debugging** – Identifying shared vs. unique state can be tricky.

---

## **🚀 End-to-End Example: Text Editor Character Storage (Real-Life Analogy)**

### **Scenario:** 📝

A **text editor** needs to store **millions of characters**. Instead of creating a separate object for each character, we **share common characters** (e.g., 'A', 'B', 'C') and only store **position and formatting data separately**.

---

### **📝 Code Example: Implementing Flyweight Pattern in Java**

### **Step 1: Define the Flyweight Interface**

```
// Flyweight Interface
interface CharacterFlyweight {
    void display(int fontSize, String color);
}
```

### Step 2: Create the Concrete Flyweight (Shared Character Objects)

```
// Concrete Flyweight: Shared Character Objects
class ConcreteCharacter implements CharacterFlyweight {
    private final char character; // Intrinsic state (shared)

    public ConcreteCharacter(char character) {
        this.character = character;
    }

    @Override
    public void display(int fontSize, String color) {
        System.out.println("Character: " + character + " | Font Size: " + fontSize + " | Color: " + color);
    }
}
```

### Step 3: Create the Flyweight Factory

```
import java.util.HashMap;
import java.util.Map;

// Flyweight Factory: Manages shared character objects
class CharacterFactory {
    private static final Map<Character, CharacterFlyweight> characterPool = new HashMap<>();

    public static CharacterFlyweight getCharacter(char character) {
        if (!characterPool.containsKey(character)) {
            characterPool.put(character, new ConcreteCharacter(character));
        }
        return characterPool.get(character);
    }

    public static int getPoolSize() {
        return characterPool.size();
    }
}

```

### Step 4: Use Flyweights in the Client Code

```
Character: A | Font Size: 12 | Color: Red
Character: B | Font Size: 14 | Color: Blue
Character: A | Font Size: 16 | Color: Green
Total unique character objects created: 2
```

✅ **Even though we used 'A' twice, only one object was created, saving memory!**

---

## **📌 Summary Table**

|**Aspect**|**Details**|
|---|---|
|**Type**|Structural Design Pattern|
|**Main Goal**|Reduce memory usage by sharing objects|
|**Key Components**|Flyweight, Concrete Flyweight, Flyweight Factory, Client|
|**Best Use Cases**|Text editors, game objects, database caching, GUI components|
|**Pros**|Memory efficiency, improved performance, reduced redundancy|
|**Cons**|Increased code complexity, harder debugging|

---

## **🔚 Conclusion**

The **Flyweight Pattern** is perfect for applications that handle **a large number of similar objects**, **improving performance and memory efficiency** by sharing common instances. It’s widely used in **text rendering, game development, and caching mechanisms**.

🚀 Now you're ready to implement the Flyweight Pattern in your projects! 🚀


# **🔌 Proxy Design Pattern Explained**

The **Proxy Pattern** is a **structural design pattern** that acts as an **intermediary** between the client and the actual object. It controls access, adds security, caching, or lazy initialization without changing the actual object's logic.

---

## **🔑 Key Concepts**

1. **Intermediary Control** – A proxy acts as a middleman between the client and the real object.
2. **Controlled Access** – Adds authentication, caching, logging, or lazy loading.
3. **Same Interface** – The proxy and real object implement the same interface, making it interchangeable.
4. **Enhances, Not Replaces** – The proxy does not alter the real object’s behavior; it adds additional functionality.

---

## **🧩 Main Components**

|**Component**|**Description**|
|---|---|
|**Subject (Interface)** 🎭|Common interface for the real object and proxy.|
|**RealSubject (Actual Object)** 🏗️|The real implementation of the functionality.|
|**Proxy (Intermediary)** 🛡️|Controls access and adds extra functionalities.|
|**Client** 👤|Uses the proxy, unaware of whether it's interacting with the real object or not.|

---

## **📌 When to Use the Proxy Pattern?**

✅ **Lazy Initialization (Virtual Proxy)** – Load large objects only when needed.  
✅ **Security & Access Control (Protection Proxy)** – Restrict unauthorized access.  
✅ **Remote Object Access (Remote Proxy)** – Act as a network proxy for distributed systems.  
✅ **Logging, Caching, and Performance Optimization (Smart Proxy)** – Add performance enhancements like caching or logging.

---

## **💡 Advantages of the Proxy Pattern**

✔ **Encapsulates Additional Functionality** – Security, logging, caching, etc.  
✔ **Improves Performance** – Avoids unnecessary resource loading.  
✔ **Enhances Security** – Controls access to sensitive resources.  
✔ **Provides a Layer of Abstraction** – The client doesn’t interact directly with the real object.

---

## **⚠️ Challenges of the Proxy Pattern**

❌ **Increases Complexity** – Adds an extra layer, making debugging harder.  
❌ **Slight Performance Overhead** – Every request passes through the proxy first.  
❌ **Not Always Necessary** – If the object doesn’t require controlled access, a proxy might be overkill.

---

## **🚀 End-to-End Example: Secure Access to an Admin Dashboard**

### **Scenario:**

A **company’s admin dashboard** should only be accessed by **authorized users**. Instead of modifying the real dashboard class, we **use a proxy to check user credentials before granting access**.

---

### **📝 Code Example: Implementing Proxy Pattern in Java**

### **Step 1: Define the Common Interface (Subject)**

```
// Subject Interface
interface Dashboard {
    void display();
}
```

### Step 2: Implement the Real Subject (Admin Dashboard)

```
// Real Subject: Actual Admin Dashboard
class AdminDashboard implements Dashboard {
    @Override
    public void display() {
        System.out.println("📊 Welcome to the Admin Dashboard!");
    }
}
```

### Step 3: Implement the Proxy (Security Layer)

```
// Proxy: Adds authentication before allowing access
class SecureDashboardProxy implements Dashboard {
    private AdminDashboard adminDashboard;
    private String userRole;

    public SecureDashboardProxy(String userRole) {
        this.userRole = userRole;
    }

    @Override
    public void display() {
        if (userRole.equalsIgnoreCase("ADMIN")) {
            if (adminDashboard == null) {
                adminDashboard = new AdminDashboard(); // Lazy initialization
            }
            adminDashboard.display();
        } else {
            System.out.println("⛔ Access Denied! Only Admins can view the dashboard.");
        }
    }
}
```

### Step 4: Use Proxy in the Client Code

```
public class ProxyPatternExample {
    public static void main(String[] args) {
        Dashboard userDashboard = new SecureDashboardProxy("USER");
        userDashboard.display();  // Access Denied

        Dashboard adminDashboard = new SecureDashboardProxy("ADMIN");
        adminDashboard.display(); // Grants Access
    }
}
```

### **📌 Output of the Program**

```
⛔ Access Denied! Only Admins can view the dashboard.
📊 Welcome to the Admin Dashboard!
```

✅ The **proxy controlled access**, allowing only admins to view the dashboard.

---

## **📌 Other Business Use Cases for Proxy Pattern**

| **Business Context**                | **Use Case**                                                                      |
| ----------------------------------- | --------------------------------------------------------------------------------- |
| **Banking System** 🏦               | Protection Proxy for **verifying user credentials** before allowing transactions. |
| **Streaming Services** 📺           | Virtual Proxy for **loading high-resolution videos** only when needed.            |
| **API Rate Limiting** 🌐            | Smart Proxy for **restricting excessive API calls** from a single client.         |
| **Gaming** 🎮                       | Remote Proxy for **interacting with game servers** via network communication.     |
| **Database Connection Pooling** 🗄️ | Proxy for **managing database connections efficiently**.                          |

---

## **📌 Summary Table**

|**Aspect**|**Details**|
|---|---|
|**Type**|Structural Design Pattern|
|**Main Goal**|Add controlled access, security, or performance improvements|
|**Key Components**|Subject, RealSubject, Proxy, Client|
|**Best Use Cases**|Security, caching, lazy loading, remote access|
|**Pros**|Enhances security, improves performance, reduces load|
|**Cons**|Extra complexity, potential overhead|

---

## **🔚 Conclusion**

The **Proxy Pattern** is a powerful tool for **controlling access to objects** while adding **security, caching, logging, or performance optimizations**. It’s widely used in **security layers, database management, remote access, and API gateways**.

🚀 Now you’re ready to use the Proxy Pattern in your projects! 🚀


# 🔗 **Chain of Responsibility Pattern – A Structured Guide**

The **Chain of Responsibility (CoR)** pattern is a behavioral design pattern that allows multiple handlers to process a request sequentially until one of them handles it. It **decouples senders and receivers**, making the system more flexible and easier to maintain.

---

## **📌 Main Components**

The **Chain of Responsibility** pattern consists of the following key components:

1. **Handler (Abstract Class or Interface)** 🏗️
    
    - Defines a common interface for handling requests.
    - Maintains a reference to the next handler in the chain.
2. **Concrete Handlers (Specific Processors)** ⚙️
    
    - Implements the request-handling logic.
    - Decides whether to handle the request or pass it to the next handler.
3. **Client (Request Sender)** 🎯
    
    - Sends the request to the first handler in the chain.
    - Doesn't know which handler will process the request.

---

## **🔑 Key Concepts**

✅ **Decoupling** – The sender doesn’t need to know which handler will process the request.  
✅ **Sequential Processing** – Requests pass through a chain of handlers until one of them processes it.  
✅ **Flexible Order** – The chain order can be changed dynamically.  
✅ **Stopping Mechanism** – The request stops once it is handled (or reaches the end).

---

## **🚀 Use Cases**

💡 The Chain of Responsibility pattern is useful when:

🔹 **Middleware in Web Applications** – Authentication, Logging, Rate Limiting.  
🔹 **Event Handling in GUI Frameworks** – Handling user interactions like clicking a button.  
🔹 **Workflow Approvals** – Multi-level approval processes (Manager → Director → CEO).  
🔹 **Logging Systems** – Messages can be processed by different log levels (Debug → Info → Warning → Error).  
🔹 **Processing Pipelines** – Data transformation in multiple steps.

---

## **✅ Advantages**

✔ **Decouples sender and receiver** – The client does not need to know the exact handler.  
✔ **Easier to add new handlers** – Just plug a new handler into the chain.  
✔ **Promotes Single Responsibility Principle (SRP)** – Each handler focuses on one task.  
✔ **Flexible processing flow** – Handlers can be reordered or removed dynamically.

---

## **⚠️ Challenges**

❌ **Difficult to Debug** – Since multiple handlers are involved, tracking request flow can be tricky.  
❌ **Performance Overhead** – If the chain is too long, processing can be slow.  
❌ **No Guarantee of Handling** – If no handler processes the request, it might go unhandled.

---

## **💻 End-to-End Example (Java)**

Let’s implement a **support ticket system** using **Chain of Responsibility** in Java.

### **🎯 Scenario**

A customer support system has different levels of request handling:

4. **Low-Level Support** – Handles basic issues.
5. **Mid-Level Support** – Handles more complex issues.
6. **High-Level Support** – Handles critical issues.

If a handler **cannot process the request**, it **forwards it to the next handler**.

---

### **1️⃣ Define the Handler Interface**

```
// Abstract handler defining the chain structure
abstract class SupportHandler {
    protected SupportHandler nextHandler;

    public void setNextHandler(SupportHandler nextHandler) {
        this.nextHandler = nextHandler;
    }

    public abstract void handleRequest(String issue);
}
```

2️⃣ Implement Concrete Handlers

```
// Low-Level Support
class LowLevelSupport extends SupportHandler {
    public void handleRequest(String issue) {
        if (issue.equalsIgnoreCase("password reset")) {
            System.out.println("Low-Level Support: Handling password reset request.");
        } else if (nextHandler != null) {
            nextHandler.handleRequest(issue); // Pass to next handler
        }
    }
}

// Mid-Level Support
class MidLevelSupport extends SupportHandler {
    public void handleRequest(String issue) {
        if (issue.equalsIgnoreCase("software bug")) {
            System.out.println("Mid-Level Support: Handling software bug issue.");
        } else if (nextHandler != null) {
            nextHandler.handleRequest(issue);
        }
    }
}

// High-Level Support
class HighLevelSupport extends SupportHandler {
    public void handleRequest(String issue) {
        if (issue.equalsIgnoreCase("server outage")) {
            System.out.println("High-Level Support: Handling critical server outage.");
        } else {
            System.out.println("No handler found for: " + issue);
        }
    }
}
```

3️⃣ Build the Chain and Process Requests

```
public class SupportSystem {
    public static void main(String[] args) {
        // Create handlers
        SupportHandler lowLevel = new LowLevelSupport();
        SupportHandler midLevel = new MidLevelSupport();
        SupportHandler highLevel = new HighLevelSupport();

        // Set up the chain
        lowLevel.setNextHandler(midLevel);
        midLevel.setNextHandler(highLevel);

        // Client requests
        lowLevel.handleRequest("password reset");   // Handled by Low-Level Support
        lowLevel.handleRequest("software bug");    // Handled by Mid-Level Support
        lowLevel.handleRequest("server outage");   // Handled by High-Level Support
        lowLevel.handleRequest("network issue");   // No handler found
    }
}
```

🛠️ Output

```
Low-Level Support: Handling password reset request.
Mid-Level Support: Handling software bug issue.
High-Level Support: Handling critical server outage.
No handler found for: network issue
```

## **🎯 Summary Table**

|**Concept**|**Description**|
|---|---|
|**Pattern Type**|Behavioral|
|**Purpose**|Pass requests through a chain of handlers|
|**Main Benefit**|Decouples sender and receiver|
|**Common Uses**|Middleware, Logging, Workflow Approvals|
|**Key Components**|Handler, Concrete Handlers, Client|

---

## **🎯 Final Thoughts**

The **Chain of Responsibility** pattern is a powerful technique for handling **dynamic request processing** in applications. It helps in designing **scalable**, **flexible**, and **maintainable** systems by promoting **modular and loosely coupled components**.

🔹 **Use it when:** You need to process requests in a flexible, sequential manner.  
🔹 **Avoid it when:** Requests have strict dependencies or require immediate response.

Would you like another example in a different domain? 😊


## **🕹️ Command Design Pattern Explained**

The Command pattern is a behavioral design pattern that turns a request into a stand-alone object that contains all information about the request. This transformation lets you parameterize 1 clients with different requests, queue or log requests, and support undoable operations.

## **🔑 Key Concepts**

1. **Encapsulation of Requests** – Actions are turned into objects with a common interface.
2. **Decoupling the Sender & Receiver** – The requester (Invoker) does not need to know how the action is performed.
3. **Support for Undo/Redo** – By storing executed commands, you can reverse actions.
4. **Command Queueing & Macro Commands** – Multiple commands can be stored and executed in sequence. Commands can be queued or logged for later execution or auditing.
- **Undo/Redo:** Commands can support undoable operations by storing the necessary state.

## **🧩 Main Components**

| **Component**              | **Description**                                                                                                                                                           |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Command (Interface)** 🎭 | 📜 Defines an interface for executing commands.                                                                                                                           |
| **ConcreteCommand** 🏗️    | Implements 🛠️ the command interface, and defines a binding between a Receiver object and an action.                                                                      |
| **Receiver** 🎯            | The actual business logic or action that will be executed. Knows how to perform the operations associated with carrying out a request. Any class may serve as a Receiver. |
| **Invoker** 🎛️            | Stores and invokes commands. 📣 Asks the Command to carry out the request.                                                                                                |
| **Client** 👤              | 🧑‍💻 Creates and configures command objects.                                                                                                                             |
### 🎯 **Use Cases**

1. **GUI Buttons and Menus**: Each button or menu item can be associated with a command object that performs an action.
    
2. **Undo/Redo Functionality**: Implementing undo/redo operations in applications like text editors.
    
3. **Transactional Behavior**: Executing a series of commands as a single transaction.
    
4. **Macro Recording**: Recording a sequence of commands to be replayed later.
    
5. **Job Queues**: Managing a queue of jobs where each job is a command object.

### ✅ **Advantages**

1. **Decoupling**: Separates the object that invokes the operation from the one that knows how to perform it.
    
2. **Extensibility**: New commands can be added without changing existing code.
    
3. **Undo/Redo**: Easy to implement undoable operations.
    
4. **Composite Commands**: Commands can be composed into more complex commands.
    
5. **Flexibility**: Commands can be queued, logged, or executed at different times.

### ⚠️ **Challenges**

1. **Complexity**: Can introduce a lot of small classes, increasing the complexity of the code.
    
2. **Overhead**: There may be a slight performance overhead due to the additional layer of abstraction.
    
3. **Memory Usage**: Storing state for undo/redo operations can increase memory usage.

## **📌 Other Business Use Cases for the Command Pattern**

|**Business Context**|**Use Case**|
|---|---|
|**Banking System** 🏦|Support for **reversing transactions** (Undo feature).|
|**Gaming** 🎮|Storing a **history of moves** for undo/redo functionality.|
|**Home Automation** 🏠|Controlling multiple **smart devices** via a central remote.|
|**Text Editor** 📝|Implementing **undo/redo** for text modifications.|
|**E-commerce Checkout** 🛒|Processing **multiple actions** (apply discount, calculate total, confirm order) as a macro command.|

## **📌 Summary Table**

|**Aspect**|**Details**|
|---|---|
|**Type**|Behavioral Design Pattern|
|**Main Goal**|Encapsulate requests as objects for decoupled execution|
|**Key Components**|Command, ConcreteCommand, Receiver, Invoker, Client|
|**Best Use Cases**|Undo/redo, task queuing, remote controls, smart home systems|
|**Pros**|Decouples sender & receiver, supports undo/redo, enables command queuing|
|**Cons**|Increases complexity, may cause memory overhead|


# **🏭 Factory Method Design Pattern – Structured Explanation**

The **Factory Method Pattern** is a **creational design pattern** that provides an interface for creating objects but lets subclasses alter the type of objects that will be created. It **promotes loose coupling** and **ensures encapsulation** by delegating the instantiation logic to subclasses.

---

## **📌 Main Components**

1️⃣ **Product (Interface/Abstract Class)** – Defines the common structure for all product types.  
2️⃣ **Concrete Products** – Implement the product interface with specific behaviors.  
3️⃣ **Creator (Abstract Factory Class)** – Declares the factory method that returns an instance of the product.  
4️⃣ **Concrete Creators** – Implement the factory method to create specific product instances.

---

## **💡 Key Concepts**

✅ **Encapsulation** – Object creation logic is hidden from the client.  
✅ **Loose Coupling** – The client code is independent of concrete classes.  
✅ **Extensibility** – New products can be introduced without modifying existing client code.  
✅ **Single Responsibility** – Object creation is handled by specialized factory classes.

---

## **🛠️ Use Cases**

🔹 **Database Connections** – Creating connections for MySQL, PostgreSQL, etc.  
🔹 **Notification System** – Choosing between email, SMS, and push notifications dynamically.  
🔹 **Logging Framework** – Generating different loggers (console, file, cloud-based).  
🔹 **Payment Processing** – Supporting different payment methods (credit card, PayPal, crypto).

---

## **✅ Advantages**

✔ **Reduces code duplication** – Object creation is centralized.  
✔ **Promotes Open/Closed Principle** – New products can be added without changing existing code.  
✔ **Provides flexibility** – The system can decide which product to instantiate at runtime.  
✔ **Improves maintainability** – Changes in object creation logic don’t affect client code.

---

## **⚠️ Challenges**

❌ **Complexity Overhead** – Requires additional classes and interfaces.  
❌ **More Boilerplate Code** – Each product needs a corresponding factory class.  
❌ **May Introduce Tight Coupling** – If not used correctly, creators may depend too much on concrete classes.

---

## **🚀 End-to-End Example: Notification System (Java)**

### **🎯 Goal:**

A system that dynamically chooses whether to send an **Email Notification** or an **SMS Notification** using the Factory Method Pattern.

### **1️⃣ Product Interface – Defines Notification Type**

```
// Product Interface
interface Notification {
    void notifyUser();
}
```

### **2️⃣ Concrete Products – Different Notification Implementations**

```
// Concrete Product 1
class EmailNotification implements Notification {
    public void notifyUser() {
        System.out.println("📧 Sending an Email Notification");
    }
}

// Concrete Product 2
class SMSNotification implements Notification {
    public void notifyUser() {
        System.out.println("📩 Sending an SMS Notification");
    }
}
```

### **3️⃣ Creator (Abstract Factory) – Defines the Factory Method**

```
// Creator Class (Factory)
abstract class NotificationFactory {
    abstract Notification createNotification(); // Factory Method

    public void sendNotification() {
        Notification notification = createNotification();
        notification.notifyUser();
    }
}
```

### **4️⃣ Concrete Factories – Implement the Factory Method**

```
// Concrete Factory 1: Creates Email Notifications
class EmailNotificationFactory extends NotificationFactory {
    @Override
    Notification createNotification() {
        return new EmailNotification();
    }
}

// Concrete Factory 2: Creates SMS Notifications
class SMSNotificationFactory extends NotificationFactory {
    @Override
    Notification createNotification() {
        return new SMSNotification();
    }
}
```

### **5️⃣ Client Code – Using the Factory Method**

```
public class FactoryMethodExample {
    public static void main(String[] args) {
        // Email Notification Factory
        NotificationFactory emailFactory = new EmailNotificationFactory();
        emailFactory.sendNotification();  // Output: 📧 Sending an Email Notification

        // SMS Notification Factory
        NotificationFactory smsFactory = new SMSNotificationFactory();
        smsFactory.sendNotification();  // Output: 📩 Sending an SMS Notification
    }
}
```

---

## **📌 Summary Table**

|**Aspect**|**Factory Method Pattern** 🏭|
|---|---|
|**Type**|Creational Pattern|
|**Purpose**|Centralizes object creation and lets subclasses decide which object to instantiate|
|**Main Benefit**|Promotes loose coupling between client and concrete classes|
|**Common Use Cases**|Notifications, database connections, logging, payment processing|
|**Pros**|Reduces code duplication, improves maintainability, supports Open/Closed Principle|
|**Cons**|Adds complexity, requires additional classes, can introduce tight coupling if misused|

---

## **🏆 Final Thought**

The **Factory Method Pattern** is ideal when a system needs to dynamically decide which class to instantiate while ensuring **scalability and maintainability**. It is a fundamental pattern for **decoupling object creation from business logic** and is widely used in frameworks, libraries, and real-world applications.

🚀 **Use this pattern when you anticipate that your application will need to create objects dynamically based on some input or configuration.**

## **Factory Methods Examples**

---

## **1️⃣ Database Connection Factory**

👉 **Use Case:** Supports different database types dynamically (**MySQL, PostgreSQL, SQLite**).  
This ensures that the client code does not depend on any specific database.

### **🔹 Step 1: Define Database Interface**

```
// Product Interface
interface Database {
    void connect();
}
```

### **🔹 Step 2: Implement Concrete Database Classes**

```
// Concrete Product 1: MySQL Database
class MySQLDatabase implements Database {
    public void connect() {
        System.out.println("✅ Connected to MySQL Database");
    }
}

// Concrete Product 2: PostgreSQL Database
class PostgreSQLDatabase implements Database {
    public void connect() {
        System.out.println("✅ Connected to PostgreSQL Database");
    }
}

// Concrete Product 3: SQLite Database
class SQLiteDatabase implements Database {
    public void connect() {
        System.out.println("✅ Connected to SQLite Database");
    }
}
```

### **🔹 Step 3: Create Factory Class**

```
// Factory Class
class DatabaseFactory {
    public static Database getDatabase(String type) {
        if (type.equalsIgnoreCase("MYSQL")) {
            return new MySQLDatabase();
        } else if (type.equalsIgnoreCase("POSTGRESQL")) {
            return new PostgreSQLDatabase();
        } else if (type.equalsIgnoreCase("SQLITE")) {
            return new SQLiteDatabase();
        }
        throw new IllegalArgumentException("❌ Invalid Database Type");
    }
}
```

### **🔹 Step 4: Client Code**

```
public class FactoryMethodDatabaseExample {
    public static void main(String[] args) {
        Database db1 = DatabaseFactory.getDatabase("MYSQL");
        db1.connect(); // ✅ Connected to MySQL Database

        Database db2 = DatabaseFactory.getDatabase("POSTGRESQL");
        db2.connect(); // ✅ Connected to PostgreSQL Database
    }
}
```
---

## **2️⃣ Payment Processor Factory**

👉 **Use Case:** Supports multiple payment methods dynamically (**Credit Card, PayPal, Bitcoin**).

### **🔹 Step 1: Define Payment Interface**

```
// Product Interface
interface Payment {
    void processPayment(double amount);
}
```

### **🔹 Step 2: Implement Concrete Payment Classes**

```
// Concrete Product 1: Credit Card Payment
class CreditCardPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("💳 Processing Credit Card Payment of $" + amount);
    }
}

// Concrete Product 2: PayPal Payment
class PayPalPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("💰 Processing PayPal Payment of $" + amount);
    }
}

// Concrete Product 3: Bitcoin Payment
class BitcoinPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("₿ Processing Bitcoin Payment of $" + amount);
    }
}
```

### **🔹 Step 3: Create Factory Class**

```
// Factory Class
class PaymentFactory {
    public static Payment getPaymentMethod(String type) {
        switch (type.toUpperCase()) {
            case "CREDITCARD":
                return new CreditCardPayment();
            case "PAYPAL":
                return new PayPalPayment();
            case "BITCOIN":
                return new BitcoinPayment();
            default:
                throw new IllegalArgumentException("❌ Invalid Payment Type");
        }
    }
}
```

### **🔹 Step 4: Client Code**

```
public class FactoryMethodPaymentExample {
    public static void main(String[] args) {
        Payment payment1 = PaymentFactory.getPaymentMethod("CREDITCARD");
        payment1.processPayment(100.00); // 💳 Processing Credit Card Payment of $100.0

        Payment payment2 = PaymentFactory.getPaymentMethod("BITCOIN");
        payment2.processPayment(250.50); // ₿ Processing Bitcoin Payment of $250.5
    }
}
```

---

## **3️⃣ Document Reader Factory**

👉 **Use Case:** Supports different document types (**PDF, Word, Excel**).  
This ensures that the **same interface is used to open different types of documents**.

### **🔹 Step 1: Define Document Interface**

```
// Product Interface
interface Document {
    void open();
}
```

### **🔹 Step 2: Implement Concrete Document Classes**

```
// Concrete Product 1: PDF Document
class PDFDocument implements Document {
    public void open() {
        System.out.println("📄 Opening PDF Document");
    }
}

// Concrete Product 2: Word Document
class WordDocument implements Document {
    public void open() {
        System.out.println("📝 Opening Word Document");
    }
}

// Concrete Product 3: Excel Document
class ExcelDocument implements Document {
    public void open() {
        System.out.println("📊 Opening Excel Spreadsheet");
    }
}
```

### **🔹 Step 3: Create Factory Class**

```
// Factory Class
class DocumentFactory {
    public static Document getDocument(String type) {
        switch (type.toUpperCase()) {
            case "PDF":
                return new PDFDocument();
            case "WORD":
                return new WordDocument();
            case "EXCEL":
                return new ExcelDocument();
            default:
                throw new IllegalArgumentException("❌ Invalid Document Type");
        }
    }
}
```

### **🔹 Step 4: Client Code**

```
public class FactoryMethodDocumentExample {
    public static void main(String[] args) {
        Document doc1 = DocumentFactory.getDocument("PDF");
        doc1.open(); // 📄 Opening PDF Document

        Document doc2 = DocumentFactory.getDocument("WORD");
        doc2.open(); // 📝 Opening Word Document
    }
}
```

---

## **🔹 Summary of Examples**

|Use Case|Factory Class|Concrete Products|
|---|---|---|
|**Database Connection**|`DatabaseFactory`|`MySQLDatabase`, `PostgreSQLDatabase`, `SQLiteDatabase`|
|**Payment Processing**|`PaymentFactory`|`CreditCardPayment`, `PayPalPayment`, `BitcoinPayment`|
|**Document Reader**|`DocumentFactory`|`PDFDocument`, `WordDocument`, `ExcelDocument`|

Each of these examples **follows the Factory Method Pattern** by defining a common interface, implementing concrete products, and creating a factory class that decides which product to return.

---

## **💡 Final Thought**

The **Factory Method Pattern** is ideal when your application needs to **dynamically create objects** while ensuring **loose coupling and scalability**. 🚀
