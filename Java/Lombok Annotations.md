Lombok es una libería en java que permite la autogeneración de código mediante *Annotations*

```
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class SalaryId implements Serializable {
    private Long id;
    private LocalDate fromDate;
}
```

@Data: 
     Generates getters, setters, equals(), hashCode(), and a default constructor.
     
@NoArgsConstructor: 
      Generates a no-argument constructor.
      
@AllArgsConstructor: 
      Generates a constructor with all fields.
      
@EqualsAndHashCode: 
      Generates equals() and hashCode() methods based on all fields.
      