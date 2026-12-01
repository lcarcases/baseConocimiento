
-- Significado de las colores de las lineas verticales que vemos con el comando htop

![[memoriaHtop.png]]

In the `htop` command, the memory line with pipes of green, blue, and yellow lines represents the memory usage breakdown of the system. Each color represents a different category of memory usage. Here's what each color typically represents:

1.  Green lines: The green lines represent memory that is used by regular processes or applications. This includes executable code, libraries, and data used by running programs.
    
2.  Blue lines: The blue lines represent memory used by the kernel. Kernel memory includes data structures, buffers, and other resources used by the operating system itself.
    
3.  Yellow lines: The yellow lines represent memory used for the page cache. Page cache is a mechanism used by the operating system to cache data from disk in memory for faster access. It includes files that are currently being read or have been read recently.

4.   Read lines: In the "Swp" section of `htop`, the "reads" pipes represent the number of swap page reads that have occurred on your system. Swap refers to a portion of the disk space that is used as virtual memory when the physical memory (RAM) is fully utilized.

     When the system needs to access data that is not currently in physical memory, it may swap out less frequently used pages from RAM to the swap space on the disk. The "reads" pipes indicate the frequency of reading data from the swap space back into the physical memory.

     The number of "reads" pipes in the "Swp" section of `htop` provides an indication of the swap activity happening on your system. If you observe a significant number of "reads" pipes, it suggests that the system is actively swapping data from the disk to the memory, which may indicate high memory usage or heavy memory pressure. This can potentially impact system performance, as disk access is slower compared to accessing data from physical memory.

     Monitoring swap activity can be useful in identifying situations where there might be excessive memory usage or when adjustments to the system's memory configuration may be necessary to optimize performance.
    

     These color-coded lines in the memory section of `htop` provide a visual representation of how memory is allocated and used on your Linux system. They help you quickly identify the different categories of memory usage and understand the overall memory utilization of the system.


Adicionalmente a lo anterior, en la imagen de arriba vemos que se están usando 6.96G de los 31.1G que tenemos disponibles. Lo que indican el tamaño de las líneas es el porcentaje de memoria que está usando cada una de estas porciones del total ocupado ahorita (6.96), o sea, en este caso, el Page Cache (amarillo) está usando el mayor porcentaje de memoria de los 6.96, o sea, si logramos disminuir ese cantidad podemos impactar positivamente en el uso de nuestra Mm RAM. Que no te confunda que el total de todas las líneas abarque más de la mitad porque las lineas sólo indican porcentaje de uso de cada una de estas secciones de memoria del total actual que es 9.69G.

-- Comando `top`:

![[command_top_memory.png]]

A continuación detallamos la imagen anterior

1. **MiB Mem**:
    
    - This section provides information about the physical memory (RAM) usage.
    - **31837.3 total**: The total amount of physical memory in MiB (Mebibytes).
    - **1165.3 free**: The amount of physical memory that is currently unused and available.
    - **14297.2 used**: The amount of physical memory that is currently being used by processes.
    - **16374.8 buff/cache**: The amount of memory used by the kernel for buffers and cache. This memory can be quickly repurposed for other uses if needed.
2. **MiB Swap**:
    
    - This section provides information about the swap space usage.
    - **15625.0 total**: The total amount of swap space available in MiB.
    - **15605.7 free**: The amount of swap space that is currently unused and available.
    - **19.2 used**: The amount of swap space that is currently being used.
    
3. **9227.9 avail Mem**:
    
    - This indicates the amount of memory that is available for new processes or that can be quickly allocated. It includes the free memory plus reclaimable memory from the buffer/cache.

      Nota: Representa la cantidad de Mm que tenemos disponible antes de que el Sistema Operativo comience hacer un uso más intensivo de la Mm Swap.

### Detailed Explanation

- **Total Memory (Mem total)**:
    
    - The total amount of RAM installed on the system. In this case, it is approximately 31,837 MiB.
- **Free Memory (Mem free)**:
    
    - The portion of RAM that is currently not being used by any process. This is the immediate free memory available for new applications or processes.
- **Used Memory (Mem used)**:
    
    - The portion of RAM currently being used by running processes. This does not include the memory used by the buffer/cache.
- **Buffer/Cache Memory (buff/cache)**:
    
    - Memory used by the kernel to cache disk I/O operations and to buffer files. This memory is not considered "used" because it can be quickly freed if needed by other processes. It improves performance by reducing disk I/O.
- **Swap Space**:
    
    - **Total Swap (Swap total)**: The total swap space allocated. Swap space is used when the physical RAM is full and the system needs more memory.
    - **Free Swap (Swap free)**: The portion of swap space that is currently not being used.
    - **Used Swap (Swap used)**: The portion of swap space that is currently being utilized by the system.
- **Available Memory (avail Mem)**:
    
    - This is an estimation of how much memory is available for starting new applications, without swapping. It considers both free memory and the memory that can be freed from buffers/cache.

-- In `htop`:

![[htop_process_virtual_physical_shared_memory.png]]
 Here's an explanation of the `VIRT`, `RES`, and `SHR` columns:

1. **VIRT (Virtual Memory Size)**:
    
    - This column shows the total amount of virtual memory used by the process. It includes all memory that the process can access, including memory that is swapped out, memory that is allocated but not used, and memory from shared libraries and files mapped into the process's address space.
    - Essentially, `VIRT` represents the complete address space the process can use.
2. **RES (Resident Set Size)**:
    
    - This column shows the amount of physical memory currently being used by the process. This includes memory that is currently in RAM and is actively used by the process.
    - `RES` is a subset of `VIRT` and indicates how much of the virtual memory is actually resident in physical RAM.
3. **SHR (Shared Memory)**:
    
    - This column shows the amount of memory shared with other processes. This typically includes shared libraries and other shared resources.
    - `SHR` is part of `RES` because it represents memory that is resident and shared among processes.

### How They Are Related

- **VIRT** encompasses the total virtual memory a process can access, which includes memory that is resident (`RES`), shared (`SHR`), and allocated but not used.
- **RES** is a portion of `VIRT` that represents the actual physical memory in use. It is part of the process's virtual memory that is actively in RAM.
- **SHR** is a portion of `RES` that represents the memory shared with other processes. Shared memory is counted in the resident set because it is part of the physical memory in use.

To summarize, these columns give a comprehensive view of how memory is being used by processes:

- **VIRT**: Total memory the process can access.
- **RES**: Physical memory currently used by the process.
- **SHR**: Shared portion of the physical memory.

By analyzing these values, you can get a sense of how memory is allocated and utilized by each process.


-- Explicación de porque nuestro SO usa la memoria Swap aún cuando tiene espacio en la memoria física.

If your system is utilizing swap memory despite having available physical memory, it indicates that the operating system is encountering memory pressure. Memory pressure occurs when the system's demand for memory exceeds the available physical memory, and the operating system resorts to using swap space as a fallback.

Here are a few possible reasons for this behavior:

1.  Insufficient physical memory: Even though you have 8.42G/15.3G (8.42 gigabytes used out of 15.3 gigabytes available) in the "Mem" section of `htop`, it's possible that the applications or processes running on your system collectively require more memory than is physically available. When physical memory is exhausted, the operating system starts swapping out less frequently used pages to the swap space to make room for more actively used data.
    
2.  Memory leaks or inefficient memory usage: Some applications may have memory leaks or inefficient memory management, causing them to consume excessive memory over time. This can lead to increased memory usage and swapping, even when physical memory appears to be available.
    
3.  Swappiness configuration: The swappiness value determines the willingness of the system to use swap space. If the swappiness value is set high, the system may be more inclined to use swap even when physical memory is available. You can adjust the swappiness value to influence the system's swapping behavior, as mentioned in a previous response.
    

To investigate further and address the issue, you can take the following steps:

-   Identify memory-intensive processes: Use tools like `top`, `ps`, or `htop` to identify processes that consume significant amounts of memory. This can help you pinpoint memory-hungry applications or services that may be causing excessive memory usage.
    
-   Check for memory leaks: Monitor the memory usage of individual processes over time. If you notice abnormal or continuously increasing memory usage for specific processes, it might indicate a memory leak or inefficient memory management. Restarting or updating the problematic application could help resolve the issue.
    
-   Optimize memory usage: Analyze the memory requirements of your system and the applications running on it. Consider optimizing memory usage by adjusting configurations, reducing unnecessary services, or using more efficient algorithms or data structures in your applications.
    
-   Increase physical memory: If the memory usage consistently reaches the limit, you might consider upgrading the physical memory (RAM) in your system. Increasing the amount of available physical memory can alleviate swapping and improve overall system performance.
    

Remember that swap usage is not inherently bad, as it provides a safety net when physical memory is exhausted. However, excessive swapping can impact system performance. Monitoring memory usage, identifying resource-intensive processes, and optimizing memory usage are crucial steps to ensure efficient memory utilization and a balanced system performance.


-- Multilevel Paging

Cuando el Page table no cabe en una sola page de la Mm, es cuando hablamos de multilevel paging, en la imagen anterior vemos como en un registro del CPU , se guarda la dirección lógica de Mm a la que el sistema operativo quiere acceder. En este caso en particular en los dos primeros bit se guarda el page number al que queremos acceder, y los uso para moverme por las diferentes páginas donde está el page table, en este caso son sólo dos bit porque sólo hay dos niveles de multipaging. El cero me indica que del page table del nivel 2 me quede con el entry 0, y el 1 que del page table del nivel 1 me quede con el entry 1. Finalmente este último entry apunta al frame o page en la memoria y hace usos del page offset para leer el byte exacto, en este caso el 101.

![[multilevel_paging.png]]

Nota: Los 3 bits del page offset sale de restar a los 5 bits del logical address el exponente 3 del page size y luego el pago No. sale de restar Logical addrress (5) - Page offset (3)

-- Page Table Entry:

Para cada página de nuestro proceso en la Mm Ram, existe en el Page Table, una entrada que describe las propiedades la página en la Mm Ram que representa. 

A continuación vemos la estructura interna de un Page Table Entry

*Page Frame No:* Los primeros bit hacen referencia al frame en la Mm Ram donde se encuentra el page que representa

*Referenced bit:* Es un bit que indica si la página ha sido utlizada por el microprocesador recientemente. Uno significa que ha sido accedido recientemente, cero, lo contrario 

*Modified o Dirty bit*: Es un bit que indica si la página ha sido modificada mientras ha estado en Mm. Esto es importante porque en caso de que el espacio ocupado en Mm por esta página necesite ser usado por otra página de otro proceso con mayor prioridad, si el bit está en 1, va ser necesario copiar en disco duro la información de la página para que no se pierda, pero esto lleva un costo producto de la acción de escritura en disco . En caso contrario, si el bit está en 0, se sobreescribe y punto porque de por sí ya la información está en el disco duro, y con esto se eficienta el proceso de liberación del espacio que ocupa la página en Mm.

*Protection bits:* Indica si el que representa page en Mm es de tipo lectura, escritura, lectura-escritura, etc.

*Present/Absent bit:* Indica si el page que representa está en Mm o en disco duro (swapping)


![[page_table_entry.png]]

-- Dirty Paging (Paginado Sucio):

El término "paginado sucio" está relacionado con el *dirty bit* y se refiere a un proceso en los sistemas operativos en los que se trasladan datos desde la memoria principal (RAM) a la memoria de intercambio (swap) en el disco duro. Esta operación se realiza cuando el sistema operativo necesita liberar espacio en la memoria RAM para acomodar nuevos datos y no tiene suficiente memoria física disponible.

El paginado sucio ocurre cuando los datos que se están trasladando a la memoria de intercambio han sido modificados después de ser cargados en la memoria RAM. Esto significa que los datos en la memoria RAM no coinciden con los datos en el disco en ese momento, por lo que se consideran "sucios". Estos datos se escriben en la memoria de intercambio para mantener la coherencia entre la memoria RAM y el disco.

El paginado sucio es una parte normal de la administración de la memoria en los sistemas operativos. Ayuda a garantizar que los datos se mantengan consistentes y que haya suficiente espacio en la memoria RAM para nuevas operaciones y procesos. Sin embargo, un alto paginado sucio constante puede ser un indicativo de que el sistema está experimentando una alta carga de memoria y podría estar afectando negativamente el rendimiento del sistema debido a la necesidad frecuente de transferir datos entre la RAM y la memoria de intercambio en el disco.

Nota: Aquí la clave reside en identificar y controlar aquellos procesos que constantemente están invalidando o modificando su Pages en Mm (dirty page en 1) para tratar de reducir esto al máximo y así el sistema operativo no tenga que hacer escrituras al disco duro para mantener la consistencia de los datos al momento de sacar un page de un proceso de la Mm y reemplazarlo por otro page de otro proceso.

  
Dirty paging, also known as excessive or frequent swapping, can have several negative effects on the performance of a computer:

1. **Slower Performance:** Writing data from RAM to disk (dirty paging) is significantly slower than accessing data directly from RAM. This can lead to increased response times for applications, causing overall sluggishness in system performance.
    
2. **Increased Disk I/O:** Frequent dirty paging generates a high volume of disk input/output (I/O) operations. This can saturate the disk subsystem and lead to slower read and write operations for both the swap space and other files, causing bottlenecks.
    
3. **Reduced Responsiveness:** As the system spends more time swapping data in and out of the swap space, the overall responsiveness of the system decreases. Applications might appear to freeze or take longer to respond to user inputs.
    
4. **Excessive Wear on Storage Devices:** If the swap space is located on a traditional hard disk drive (HDD) or even a solid-state drive (SSD), excessive swapping can contribute to wear and tear on the storage device. SSDs, in particular, have a limited number of write cycles, so excessive swapping can lead to premature degradation.
    
5. **Resource Contention:** Frequent swapping consumes valuable CPU cycles and system resources, which could otherwise be used for productive tasks. This can impact the ability of the system to efficiently execute applications and tasks.
    
6. **Thrashing:** When the system's memory is heavily utilized and dirty paging is occurring constantly, a situation known as "thrashing" can occur. Thrashing is characterized by the system spending a significant amount of time swapping data in and out of memory without making progress on actual tasks. This results in extremely poor performance.
    
7. **Reduced Multi-Tasking Capability:** Excessive swapping can lead to memory fragmentation and a lack of available memory for new processes. This can limit the ability of the system to effectively multitask and run multiple applications simultaneously.
    
8. **Poor User Experience:** For end users, the most noticeable effect of dirty paging is a poor computing experience. Applications take longer to load, respond slowly, and might even crash due to insufficient available memory.

-- Virtual Memory:
Se conoce como virtual memory a nivel de SO, al hecho de que el SO no carga completamente un programa en Mm Ram, sino que lo va haciendo paulatinamente.
En la actualidad los sistemas operativos cuando ejecutan un programa no cargan de manera inmediata todos los pages de un proceso en Mm Ram, cargan sólo aquella porción de Pages que es más probable que usen, esto eficienta la Mm Ram ya que de este modo podemos colocar más procesos en la Mm y el CPU va a incrementar su eficiencia ya que va  a tener la opción de ejecutar más procesos. Esto nos permite ejecutar programas que son inclusive más grande que nuestra Mm Ram, ya que no se carga de golpe todo el programa en Mm, sino sólo aquellas partes que se van necesitando. A modo de ejemplo, la implementación del Virtual Memory en los SO modernos, es lo que nos permite ejecutar un programa de 8GB en un computadora de 4GB de RAM. 

