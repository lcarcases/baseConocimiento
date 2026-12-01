

**IntelliJ IDEA**

-- Ejecutar el IDE:

1. Te vas a la ruta donde está el instalador:

   *Documentos/Instaladores/idea-IC-231.8109.175/bin*

2. Abrimos la terminal y ejecutamos el siguiente comando:

```
 ./idea.sh
```

-- Debuggear una app en de Spring Boot:

  1-) Pones un punto de ruptura tal cual lo haces en otros IDE

  2-) Vas al Menú: `Run > Debug 'Nombre de tu App'

   Ejem:  `Run > Debug 'EmployeesApplication'`

**Caso de uso: Incrementar salario a empleado**

   *Endpoint:* http://localhost:8080/employees/10005/salary/increase/95500/fromDate/2001-09-10/toDate/2023-05-15

   ![[increaseSalary.jpeg]]

-- Inyección de dependencias:

En el proyecto, la inyección de dependencias se llevó a cabo mediante el uso de los *annotations* *@UseCase, @PersistenceAdapter, @WebAdapter y @Component*. La definición de estos Custom Annotations está en *com.microservices.employees.common.annotations*.

```
package com.microservices.employees.common.annotations;

  

import java.lang.annotation.Documented;

import java.lang.annotation.ElementType;

import java.lang.annotation.Retention;

import java.lang.annotation.RetentionPolicy;

import java.lang.annotation.Target;

  

import org.springframework.core.annotation.AliasFor;

import org.springframework.stereotype.Component;

  

@Target({ElementType.TYPE})

@Retention(RetentionPolicy.RUNTIME)

@Documented

@Component

public @interface UseCase {

  

/**

* The value may indicate a suggestion for a logical component name,

* to be turned into a Spring bean in case of an autodetected component.

* @return the suggested component name, if any (or empty String otherwise)

*/

@AliasFor(annotation = Component.class)

String value() default "";

  

}
```

The code above defines a custom annotation named `@UseCase` in Java. This annotation is itself annotated with several standard Java and Spring annotations, which give it the following properties:

- `@Target({ElementType.TYPE})`: This annotation can be applied to types (i.e., classes or interfaces).

- `@Retention(RetentionPolicy.RUNTIME)`: This annotation is retained at runtime, which means it can be read reflectively.

- `@Documented`: This annotation should be documented by javadoc and similar tools by default.

- `@Component`: This is a Spring annotation that marks the annotated class as a component. Such classes are considered as candidates for auto-detection when using annotation-based configuration and classpath scanning.

- `@AliasFor(annotation = Component.class)`: This is a Spring annotation that indicates that the `value` attribute of this annotation serves as an alias for the `value` attribute of the `@Component` annotation.

The `@UseCase` annotation is a custom stereotype for Spring components. When you annotate a class with `@UseCase`, Spring will automatically register it as a bean in the application context, just like it would for a class annotated with `@Component`. The `value` attribute can optionally be used to specify a name for the bean.

**Nota:** En el párrafo anterior vemos como spring boot registra las clases marcadas con @UseCase como un Bean dentro del contexto de la aplicación. Cuando Spring ve un constructor que requiere cierto tipo, buscará un Bean de ese tipo en su contexto y lo inyecta.

A continuación comentamos como se lleva a cabo la inyección de dependencias en el siguiente código, específicamente para el caso de uso *increaseSalaryUseCase*:

```
package com.microservices.employees.salaries.infraestructure.adapters.in.web;

  

import com.microservices.employees.common.annotations.WebAdapter;

import com.microservices.employees.salaries.application.dto.in.SalaryToIncreaseDTO;

import com.microservices.employees.salaries.application.dto.out.SalaryIncreasedDTO;

import com.microservices.employees.salaries.application.ports.in.IncreaseSalaryUseCase;

import lombok.RequiredArgsConstructor;

import org.springframework.web.bind.annotation.*;

  

@WebAdapter

@RestController

@RequiredArgsConstructor

public class IncreaseSalaryEmployeeAdapter {

  

private final IncreaseSalaryUseCase increaseSalaryUseCase;

  

@GetMapping(path = "/employees/{empNo}/salary/increase/{increasedSalary}/fromDate/{fromDate}/toDate/{toDate}")

@ResponseBody

public SalaryIncreasedDTO increaseSalary(

@PathVariable("empNo") Integer empNo,

@PathVariable("increasedSalary") Integer increasedSalary,

@PathVariable("fromDate") String fromDate,

@PathVariable("toDate") String toDate

) {

SalaryToIncreaseDTO salaryToIncreaseDTO = new SalaryToIncreaseDTO(empNo,increasedSalary,fromDate,toDate);

SalaryIncreasedDTO salaryIncreasedDTO = this.increaseSalaryUseCase.increaseSalary(salaryToIncreaseDTO);

return salaryIncreasedDTO;

}

}
```


La anotación *@RequiredArgsConstructor* nos genera un constructor que espera como parámetro un *IncreaseSalaryUseCase*. Ahora bien, como Spring sabe que clase instanciar en esa interfaz. Pues en la siguiente clase que se encuentra en la ruta *com.microservices.employees.salaries.application.services* e implementa la interfaz *IncreaseSalaryUseCase* se hace uso del annotation *@UseCase*, con esto Spring en tiempo de compilación sabe que cada vez que aparezca un atributo del tipo *IncreaseSalaryUseCase* va a inyectar la clase *IncreaseSalaryService* que viene siendo la implementación del caso de uso *Incrementar Salario*.


```
package com.microservices.employees.salaries.application.services;

  

import com.microservices.employees.common.annotations.UseCase;

import com.microservices.employees.salaries.application.converters.in.IncreaseSalaryConverter;

import com.microservices.employees.salaries.application.converters.out.IncreasedSalaryConverter;

import com.microservices.employees.salaries.application.dto.in.SalaryToIncreaseDTO;

import com.microservices.employees.salaries.application.dto.out.SalaryIncreasedDTO;

import com.microservices.employees.salaries.application.ports.in.IncreaseSalaryUseCase;

import com.microservices.employees.salaries.application.ports.out.IncreaseSalaryPort;

import com.microservices.employees.salaries.application.ports.out.LoadSalaryEmployeePort;

import com.microservices.employees.salaries.application.ports.out.UpdateSalaryEmployeePort;

import com.microservices.employees.salaries.domain.entity.Salary;

import lombok.RequiredArgsConstructor;

  

@UseCase

@RequiredArgsConstructor

public class IncreaseSalaryService implements IncreaseSalaryUseCase {

  

private final LoadSalaryEmployeePort loadSalaryEmployeePort;

private final UpdateSalaryEmployeePort updateSalaryEmployeePort;

private final IncreaseSalaryPort increaseSalaryPort;

  

private final IncreaseSalaryConverter increaseSalaryConverter;

private final IncreasedSalaryConverter increasedSalaryConverter;

  

@Override

public SalaryIncreasedDTO increaseSalary(SalaryToIncreaseDTO salaryToIncreaseDTO) {

  

Salary salary = this.increaseSalaryConverter.convertToEntity(salaryToIncreaseDTO);

Salary newSalary = this.increaseSalaryPort.increaseSalary(salary);

return this.increasedSalaryConverter.convertToDto(newSalary);

}

}
```

A continuación otro código de ejemplo donde se inyecta el adaptador de persistencia en el atributo *loadSalaryEmployeePort* de tipo *LoadSalaryEmployeePort* 

```
package com.microservices.employees.salaries.application.services;

  

import com.microservices.employees.common.annotations.UseCase;

import com.microservices.employees.salaries.application.converters.in.IncreaseSalaryConverter;

import com.microservices.employees.salaries.application.converters.out.IncreasedSalaryConverter;

import com.microservices.employees.salaries.application.dto.in.SalaryToIncreaseDTO;

import com.microservices.employees.salaries.application.dto.out.SalaryIncreasedDTO;

import com.microservices.employees.salaries.application.ports.in.IncreaseSalaryUseCase;

import com.microservices.employees.salaries.application.ports.out.IncreaseSalaryPort;

import com.microservices.employees.salaries.application.ports.out.LoadSalaryEmployeePort;

import com.microservices.employees.salaries.application.ports.out.UpdateSalaryEmployeePort;

import com.microservices.employees.salaries.domain.entity.Salary;

import lombok.RequiredArgsConstructor;

  

@UseCase

@RequiredArgsConstructor

public class IncreaseSalaryService implements IncreaseSalaryUseCase {

  

private final LoadSalaryEmployeePort loadSalaryEmployeePort;

private final UpdateSalaryEmployeePort updateSalaryEmployeePort;

private final IncreaseSalaryPort increaseSalaryPort;

  

private final IncreaseSalaryConverter increaseSalaryConverter;

private final IncreasedSalaryConverter increasedSalaryConverter;

  

@Override

public SalaryIncreasedDTO increaseSalary(SalaryToIncreaseDTO salaryToIncreaseDTO) {

  

Salary salary = this.increaseSalaryConverter.convertToEntity(salaryToIncreaseDTO);

Salary newSalary = this.increaseSalaryPort.increaseSalary(salary);

return this.increasedSalaryConverter.convertToDto(newSalary);

}

}
```


En en el código a continuación, observamos como la clase *SalaryPersistenceAdapter* que implementa la interfaz *LoadSalaryEmployeePort* hace uso del annotation *@PersistenceAdapter*, con esto, cada vez que spring boot ve que en el código se hace referencia a la interfaz *LoadSalaryEmployeePort*, inyecta la clase SalaryPersistenceAdapter.

```
package com.microservices.employees.salaries.infraestructure.adapters.out.persistence;

  

import com.microservices.employees.common.annotations.PersistenceAdapter;

import com.microservices.employees.common.domain.vo.EmployeeIdVO;

import com.microservices.employees.common.domain.vo.PeriodVO;

import com.microservices.employees.salaries.application.ports.out.IncreaseSalaryPort;

import com.microservices.employees.salaries.application.ports.out.LoadSalaryEmployeePort;

import com.microservices.employees.salaries.application.ports.out.UpdateSalaryEmployeePort;

import com.microservices.employees.salaries.domain.entity.Salary;

import com.microservices.employees.salaries.infraestructure.adapters.out.entities.SalaryJpaEntity;

import com.microservices.employees.salaries.infraestructure.adapters.out.mappers.SalaryMapper;

import com.microservices.employees.salaries.infraestructure.adapters.out.repositories.SalaryRepository;

import lombok.RequiredArgsConstructor;

  

@RequiredArgsConstructor

@PersistenceAdapter

public class SalaryPersistenceAdapter implements

LoadSalaryEmployeePort,

UpdateSalaryEmployeePort,

IncreaseSalaryPort {

  

private final SalaryRepository salaryRepository;

private final SalaryMapper salaryMapper;

  

@Override

public Salary loadSalary(EmployeeIdVO empID, PeriodVO period) {

return null;

}

  

@Override

public void updateSalary(Salary salary) {

  

}

  

@Override

public Salary increaseSalary(Salary salary) {

SalaryJpaEntity newSalaryJPAEntity = salaryRepository.save(this.salaryMapper.mapToJpaEntity(salary));

return this.salaryMapper.mapToDomainEntity(newSalaryJPAEntity);

}

  
  

}
```