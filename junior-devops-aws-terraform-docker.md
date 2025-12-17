# Prueba Técnica Junior DevOps -- AWS + Terraform + Docker

## Descripción general

El objetivo de esta prueba es crear una infraestructura sencilla en AWS
utilizando Terraform.

La infraestructura debe consistir en una instancia EC2 que, al
iniciarse, instale Docker automáticamente y despliegue una **imagen
Docker** que contiene una API escuchando en el **puerto 3000**.

No se evaluará que recuerdes configuraciones exactas de AWS, sino tu
capacidad para construir una solución funcional, documentada y razonada.

Para esta prueba debes utilizar una instancia **EC2 de tipo t3.medium**, con **Ubuntu 22.04** como sistema operativo, y debe lanzarse en la región **eu-west-1**, en la VPC **default**. Aunque el proyecto de Terraform debe permitir parametrizar el tipo de instancia, el despliegue final debe realizarse utilizando este tipo concreto.

---

## Requisitos técnicos

### 1. Infraestructura (Terraform)

Puedes organizar el proyecto Terraform con la estructura que consideres
más adecuada. Como referencia opcional, una estructura habitual sería:

```
repositorio/
    |-- terraform/
    |      |-- providers.tf
    |      |-- main.tf
    |      |-- outputs.tf
    |      |-- variables.tf
    |      |-- user_data.sh
    |
    |-- README.md
```

#### providers.tf

El archivo providers.tf debe contener exactamente la siguiente configuración:

```hcl
provider "aws" {
  region                      = var.aws_region
  access_key                  = var.localstack_dummy
  secret_key                  = var.localstack_dummy
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3          = var.localstack_endpoint
    iam         = var.localstack_endpoint
    ec2         = var.localstack_endpoint
    vpc         = var.localstack_endpoint
  }
}
```

**Las variables region, localstack_dummy y localstack_endpoint son obligatorias.**

- Crear una instancia EC2 en AWS.
- Permitir configurar mediante variables:
  - Tipo de instancia.
  - ID de la AMI.
  - Nombre de la imagen Docker a desplegar.
- Crear un **security group** que permita acceso público al puerto
  **3000**.
- Automatizar la configuración mediante `user_data` para:
  - Instalar Docker.
  - Iniciar su servicio.
  - Descargar la imagen Docker proporcionada.
  - Ejecutarla exponiendo el puerto 3000.

Puedes incluir el script en Terraform o en un archivo externo, según
prefieras.

Se valorará positivamente la automatización del despliegue, por ejemplo
mediante Jenkins.

### 2. Docker / API

La instancia EC2 debe ejecutar un único contenedor con la imagen
proporcionada.\
La API debe ser accesible externamente vía IPv4 a través del puerto 3000.

Imagen a usar:
**`sierrapablo/api-test:latest`**

---

### 3. Documentación requerida

Incluye un archivo `README.md` explicando:

- Un breve resumen de la tarea, mencionando la url de este documento.
- Cómo ejecutar el proyecto.
- Qué variables admite tu infraestructura.
- Decisiones técnicas relevantes (tipo de instancia, región, AMI,
  estructura del proyecto...).
- Breve descripción del flujo del despliegue.

---

## Entrega

Se entregará la url del repositorio con visibilidad pública.
El repositorio debe contener:

- Archivos Terraform en la estructura que decidas.
- Script `user_data` si lo usas como archivo externo.
- `README.md`.
- `output.txt`, con el resultado de la ejecución del despliegue.

---

## Criterios de evaluación

### Se valorará:

- Organización del proyecto y limpieza del código.
- Uso adecuado de variables, outputs y módulos si los incluyes.
- Correcta configuración del security group.
- Automatización correcta mediante `user_data`.
- Que la API sea accesible desde el exterior.
- Uso de buenas prácticas básicas (abrir solo los puertos necesarios).
- Claridad y calidad del README.
- Código documentado.
- Uso de buenas prácticas en el control de versiones (GitFlow, standardized commits, etc.).
- El resultado de `output.txt`.

_En caso de no proporcionar `output.txt`, el proyecto se ejecutará y se valorará el archivo generado._

### No se valorará:

- Robustez de `user_data`. No intentes escribir un script que sea robusto para cualquier situación.
