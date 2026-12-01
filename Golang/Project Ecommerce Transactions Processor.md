**Crear un password de app para poder enviar correos:**

Con tu password normal de google no vas a poder enviar correos directamente, para poder enviar correos vas a necesitar crear una app en la siguiente url y google te genera una contraseña para esa app que es la que vas a poder utilizar en tu app

https://myaccount.google.com/apppasswords

Módulos instalados:

*godotenv:* Leer archivo .env
```
go get github.com/joho/godotenv
```

*pgx:* Interacción con postgres.
```
go get github.com/jackc/pgx/v4
```

Docker:

Nos ubicamos en la raíz de nuestro proyecto y ejecutamos el siguiente comando para construir nuestra imagen:

```
docker-compose up --build
```

Accedemos a nuestro container para verficicar que nuestraBD se haya creado correctamente.

```
docker-compose exec postgres /bin/bash
```

Acciendo a nuestro docker de postgres

```
psql -U myuser -d mydatabase
```

Verificamos la existencia de la tabla de transacciones:

```
\d transactions;
```

#### AWS

**Preparing or code**

In the root of our project we execute the following line to compile or code, the compiled code for linux will be called *bootstrap*

```
GOOS=linux GOARCH=amd64 go build -tags lambda.norpc -o bootstrap main.go
```

Once done this, from the root of our project we execute the following command to create the .zip that will be uploaded to the lambda function 

```
zip ecommerceTransactionProcessorLambda.zip bootstrap
```

**Creating Lamda Function**

![[Pasted image 20241130193831.png]]

![[Pasted image 20241130193933.png]]

![[Pasted image 20241130194132.png]]

We create enviroment variable with gmail password credential

![[Pasted image 20241130195304.png]]

**Giving Access Lamda function Rol to S3**

![[Pasted image 20241130194323.png]]

![[Pasted image 20241130194510.png]]

```
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::ecommerce25/transacciones.csv"
    }
  ]
}

```

**Creating Bucket S3:**

![[Pasted image 20241130194841.png]]

![[Pasted image 20241130194929.png]]

We upload csv file to S3 selecting file clicking *Add files* button and then *Upload function*

![[Pasted image 20241130195027.png]]