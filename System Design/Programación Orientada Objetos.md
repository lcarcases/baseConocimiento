
-- **Composition over inheritance**

"Composition over inheritance" is a principle in object-oriented design that suggests favoring composition (building complex objects by combining simpler ones) over inheritance (creating new classes based on existing ones). Here are some reasons why it's often considered a better approach:

1. **Flexibility**: With composition, you can change the behavior of a class at runtime by changing the components it is composed of. This provides more flexibility compared to inheritance, where the behavior is fixed at compile time.

     Ejemp: Cuando estás haciendo pruebas unitarias que necesitas mockear ciertas clases para que los test se ejecuten más rápido.
    
2. **Encapsulation**: Composition encourages encapsulation, as each class focuses on its own functionality rather than inheriting behavior from a parent class. This leads to more modular and maintainable code.
    
3. **Reduced Coupling**: Inheritance can create tight coupling between classes, making the code harder to maintain and extend. Composition promotes loose coupling by allowing classes to interact through interfaces rather than concrete implementations.
    
4. **Code Reusability**: While inheritance can lead to code reuse through subclassing, it often introduces dependencies that can hinder reuse in different contexts. Composition allows for more granular reuse of components across different classes.
    
5. **Avoiding the Fragile Base Class Problem**: Inheritance can lead to the "fragile base class problem," where changes to a base class can have unintended consequences on derived classes. Composition avoids this issue by not relying on a shared base class.
    
6. **Hierarchy Simplification**: Inheritance hierarchies can become complex and difficult to manage over time. Composition allows you to build complex objects by combining smaller, more manageable components, resulting in simpler and more maintainable code.