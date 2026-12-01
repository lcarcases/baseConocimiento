Un componente de react en su interior contiene Data (Props, State), lógica de negocio y código relativo a su apariencia (HTML y CSS)

Las Properties de un componente le llegan desde afuera, desde el componente padre y son inmutables, son de sólo lectura para los componentes hijos. Mientras que el State representa el estado interno del componente y es actualizado por la lógica interna del componente


![[react_component_props_state.png]]

-- Thinking in React as a process:

![[thinking_in_react_as_process.png]]


![[when_you_know_think_in_react.png]]

-- Local VS Global State:

![[local_vs_global_state.png]]

-- When and when use state ?

![[when_and_where_use_state.png]]


-- Lifting up state:

Es una estrategía para compartir estados entre componentes que son hermanos.

![[lifting_up_state.png]]En la imagen anterior tenemos el componente Checkout de Udemy que está compuesto por dos componentes hijos (Total y Promotions). Cuando se aplica una promoción necesitamos que se actualice nuestro total, por tal razón, en lugar de tener el estado *coupons* en el componente *promotions*, lo pasamos al componente padre checkout y mediante props pasamos e hook *setCoupons* al componente *promotions* para que pueda actualizar el estado. Una vez que esto ocurre Checkout pasa el estado al componente Total para que este se actualice. 

-- Estado derivado o calculable:

Hace referencia a aquellos estados que son innecesarios porque pueden ser calculados a partir. En el siguiente ejemplo observamos que los estados *numItems* y *totalPrice* no son necesarios porque pueden ser calculado a con el estado *cart* .

![[derived_state.png]]

**Children props:**

```
function Button({ textColor, bColor, onClick, children })
{
	return (
			<button style={{ backgroundColor: bColor, color:textColor }}
			        onClick={onClick}
            >
			{children}
			</button>
		   );
}
```

![[react_children_props.png]]

![[react_chioldren_props_2.png]]

![[react_children_props_3.png]]

