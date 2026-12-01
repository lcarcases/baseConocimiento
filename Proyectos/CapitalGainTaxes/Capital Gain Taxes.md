
1-) Crear un proyecto CLI mediante Maven:

Para ello nos colocamos en la ruta donde queremos crear el proyecto (`/var/www/html/localhost`) y ejecutamos el siguiente comando:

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

2-) Añadimos la dependencia `fasterxml.jackson` para el manejo de json.


```
    <!-- Jackson for JSON parsing -->
    <dependency>
        <groupId>com.fasterxml.jackson.core</groupId>
        <artifactId>jackson-databind</artifactId>
        <version>2.15.0</version>
    </dependency>
```


3-) We clean, builds the project and installs the resulting artifact into the local Maven repository

```
mvn clean install
```

4-) We add plugins to manage the build and execution of your Java application

   4.1-) **Maven JAR Plugin**

This plugin is used to create a JAR file for your project. In *mainClass* tag specifies the main class to be executed when the JAR is run. In this case, it is *com.nubank.cli.Infraestructure.Adapters.In.CalculateInvestmentTaxesInAdapter* and has the main method. 

In summary, creates a JAR file and specifies the main class in the manifest.

```
 <plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-jar-plugin</artifactId>
    <version>3.2.0</version>
    <configuration>
        <archive>
            <manifest>   <mainClass>com.nubank.cli.Infraestructure.Adapters.In.CalculateInvestmentTaxesInAdapter</mainClass>
            </manifest>
        </archive>
    </configuration>
</plugin>
```

  4.2-) **Maven Exec Plugin**

This plugin is used to run Java programs from the command line. Allows running the Java application from the command line.

```
<plugin>
    <groupId>org.codehaus.mojo</groupId>
    <artifactId>exec-maven-plugin</artifactId>
    <version>3.1.0</version>
    <configuration>
        <mainClass>com.nubank.cli.Infraestructure.Adapters.In.CalculateInvestmentTaxesInAdapter</mainClass>
    </configuration>
</plugin>
```

4.3-) **Maven Shade Plugin**

Creates a fat JAR that includes all dependencies, in our case `jackson` dependency in order to work with json and specifies the main class in the manifest.

```
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-shade-plugin</artifactId>
    <version>3.4.1</version>
    <executions>
        <execution>
            <phase>package</phase>
            <goals>
                <goal>shade</goal>
            </goals>
            <configuration>
                <transformers>
                    <transformer implementation="org.apache.maven.plugins.shade.resource.ManifestResourceTransformer">
                        <mainClass>com.nubank.cli.Infraestructure.Adapters.In.CalculateInvestmentTaxesInAdapter</mainClass>
                    </transformer>
                </transformers>
            </configuration>
        </execution>
    </executions>
</plugin>
```

5-) Building and executing our project without docker

   5.1-) To build project, in the root folder we execute

```
mvn clean package
```

  5.2-) To execute the project we execute the following command from root folder

```
java -jar target/capitalGainTaxes-1.0-SNAPSHOT.jar < input.txt
```

**Note:** In your root folder you must have the file `input.txt` with content sim[{"operation":"buy", "unit-cost":10.00, "quantity": 100},
{"operation":"sell", "unit-cost":15.00, "quantity": 50},
{"operation":"sell", "unit-cost":15.00, "quantity": 50}]ilar the following:

```
[{"operation":"buy", "unit-cost":10.00, "quantity": 100},
{"operation":"sell", "unit-cost":15.00, "quantity": 50},
{"operation":"sell", "unit-cost":15.00, "quantity": 50}]
```

  6-) Debugging our app:

We create our `launch.json` inside the `.vscode` folder that is located at the root folder

```
{
    // Use IntelliSense to learn about possible attributes.
    // Hover to view descriptions of existing attributes.
    // For more information, visit: https://go.microsoft.com/fwlink/?linkid=830387
    "version": "0.2.0",
    "configurations": [
        {
            "type": "java",
            "name": "Debug (Launch) - CalculateInvestmentTaxesInAdapter",
            "request": "launch",
            "mainClass": "com.nubank.cli.Infraestructure.Adapters.In.CalculateInvestmentTaxesInAdapter",
            "projectName": "capitalGainTaxes",
            "args": ["<", "input.txt"]
        }
    ]
}
```

The `"args": ["<", "input.txt"]` reference the input file with operations and is located at the root project folder

In VScode we press `Ctrl+Shift+D` in order to show `Run and Debug` Panel to the left, select our Debug config file `Debug (Launch) - CalculateInvestmentTaxesInAdapter` and then click `Run` green button to start debugging.

6-) Testing

All test are located at `/var/www/html/localhost/capitalGainTaxes/src/test/java/com/nubank/cli/Infraestructure/Tests/Unit/CalculateInvestmentTaxesTest.java`

For covering percentage in the pom.xml plugins we add the following one:

```
        <plugin>
            <groupId>org.jacoco</groupId>
            <artifactId>jacoco-maven-plugin</artifactId>
            <version>0.8.11</version>
            <executions>
                <execution>
                    <goals>
                        <goal>prepare-agent</goal>
                    </goals>
                </execution>
                <execution>
                    <id>report</id>
                    <phase>test</phase>
                    <goals>
                        <goal>report</goal>
                    </goals>
                </execution>
            </executions>
        </plugin>
```

After running test, the covering test report can be found in the `index.html` file at `target/site/jacoco`

To run test we execute the following command in the root of our project:

```
mvn test
```

7-) Dockenizing the app

   We create the Dockerfile in root folder
   
```
# Use an official OpenJDK 21 runtime as a parent image
FROM eclipse-temurin:21-jre

# Set the working directory in the container
WORKDIR /app

# Copy the fat JAR file into the container at /app
COPY target/capitalGainTaxes-1.0-SNAPSHOT.jar app.jar

# Run the JAR file
ENTRYPOINT ["java", "-jar", "app.jar"]
```

From the root folder we build the image:

```
docker build -t capital-gain-taxes .
```

We run the container:

```
docker run -i capital-gain-taxes < $(pwd)/input.txt
```

`-i`: Keeps the container's `stdin` open so it can receive input.
`< $(pwd)/input.txt`: Redirects the host's `input.txt` file to the container's `stdin`.


