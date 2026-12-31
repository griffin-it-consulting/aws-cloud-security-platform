<img src="assets/banner.es.png" alt="Griffin IT Consulting™ · SERIE AWS 05 / 07 · Cloud Security Platform · Alertas de seguridad · SQS · Lambda · DynamoDB · Emanuel G. Michea" width="100%">

# Canal de alertas de seguridad con SQS, Lambda y DynamoDB

[English](README.md) · [![Pruebas](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

| | |
| --- | --- |
| **Problema** | Las alertas de varios servicios llegan repetidas y sin un orden claro de prioridad |
| **Qué construí** | Una cola que las recibe, una función que las normaliza y calcula su riesgo, y un panel para revisarlas |
| **Tecnologías** | Terraform, SQS, Lambda, DynamoDB, API Gateway, Cognito, CloudFront, Python y TypeScript |
| **Resultado** | En AWS: 9 alertas enviadas, 9 guardadas y ninguna fallida |
| **Límite** | Las alertas eran ficticias. No se conectó Security Hub ni GuardDuty con datos reales |

<a id="probada-en-aws"></a>

## La prueba en AWS

[![CloudShell confirma nueve alertas guardadas, la cola de errores vacía y la API protegida](assets/evidence-1920/01-despliegue-y-pruebas.png)](assets/evidence-full-hd/01-despliegue-y-pruebas.png)

[Full HD · 1920 × 1080](assets/evidence-full-hd/01-despliegue-y-pruebas.png) · [Sin márgenes](assets/evidence-1920/01-despliegue-y-pruebas.png) · [Original](assets/aws-test/01-despliegue-y-pruebas.png) · [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png)

<details>
<summary>Ver las 7 capturas y sus resoluciones</summary>

Las ampliaciones conservan el contenido original. La versión Full HD añade márgenes para evitar recortes.

| Captura | Full HD | Sin márgenes | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · Recepción de alertas de seguridad | [Full HD](assets/evidence-full-hd/01-despliegue-y-pruebas.png) | [1920 × 1111](assets/evidence-1920/01-despliegue-y-pruebas.png) | [Original](assets/aws-test/01-despliegue-y-pruebas.png) | [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| 02 · Registro de hallazgos | [Full HD](assets/evidence-full-hd/05-hallazgos-en-dynamodb.png) | [1920 × 1111](assets/evidence-1920/05-hallazgos-en-dynamodb.png) | [Original](assets/aws-test/05-hallazgos-en-dynamodb.png) | [4K](assets/aws-test-4k/05-hallazgos-en-dynamodb.png) |
| 03 · Estado de las colas de Amazon SQS | [Full HD](assets/evidence-full-hd/04-colas-sqs.png) | [1920 × 1111](assets/evidence-1920/04-colas-sqs.png) | [Original](assets/aws-test/04-colas-sqs.png) | [4K](assets/aws-test-4k/04-colas-sqs.png) |
| 04 · Errores del primer despliegue | [Full HD](assets/evidence-full-hd/00-fallos-encontrados.png) | [1920 × 1111](assets/evidence-1920/00-fallos-encontrados.png) | [Original](assets/aws-test/00-fallos-encontrados.png) | [4K](assets/aws-test-4k/00-fallos-encontrados.png) |
| 05 · Procesamiento y lectura | [Full HD](assets/evidence-full-hd/03-funciones-lambda.png) | [1920 × 1111](assets/evidence-1920/03-funciones-lambda.png) | [Original](assets/aws-test/03-funciones-lambda.png) | [4K](assets/aws-test-4k/03-funciones-lambda.png) |
| 06 · Registro de actividad de la cuenta | [Full HD](assets/evidence-full-hd/06-auditoria-cloudtrail.png) | [1920 × 1111](assets/evidence-1920/06-auditoria-cloudtrail.png) | [Original](assets/aws-test/06-auditoria-cloudtrail.png) | [4K](assets/aws-test-4k/06-auditoria-cloudtrail.png) |
| 07 · Retiro de infraestructura | [Full HD](assets/evidence-full-hd/07-eliminado-y-comprobado.png) | [1920 × 1111](assets/evidence-1920/07-eliminado-y-comprobado.png) | [Original](assets/aws-test/07-eliminado-y-comprobado.png) | [4K](assets/aws-test-4k/07-eliminado-y-comprobado.png) |

[Archivo de pruebas](docs/DETALLES.es.md#aws-4k)

</details>

El 26 de diciembre de 2026 creé 82 recursos y los borré el mismo día. La API rechazó una petición sin credenciales (401) y el bucket del panel no se pudo abrir directamente (403).

**El primer intento falló.** AWS rechazó la política del tema de avisos y una regla de EventBridge. Ambas están corregidas y tienen pruebas. [Captura de los fallos](assets/evidence-1920/00-fallos-encontrados.png) · [Registro](VALIDATION.md#aws-test--2026-12-26)

<a id="arquitectura"></a>

## Recorrido de una alerta

![Nueve alertas ficticias pasaron por SQS y Lambda hasta DynamoDB. Falta validar las fuentes reales y la lectura autenticada.](assets/architecture-es.svg)

La prueba inyectó mensajes directamente en SQS. Los errores de entrega y de procesamiento tienen colas separadas.

[Ampliar diagrama](assets/architecture-es.svg) · [Detalle técnico](architecture/diagrams/high-level.svg) · [Implementación](terraform/modules/automation/main.tf) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

## Pruébalo en tu computador

Necesitas Python 3.10 o posterior y Node.js. Usa alertas de ejemplo y no se conecta a AWS.

```bash
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python3 -m venv .venv && .venv/bin/pip install -r requirements.lock
.venv/bin/python -m security_platform build
.venv/bin/python -m security_platform local
```

Abre `http://127.0.0.1:8787`. [Instrucciones para Windows](docs/DETALLES.es.md#pruébala)

## Decisiones técnicas

1. **Una cola entre la alerta y la función.** Si Lambda falla, el mensaje se reintenta hasta cinco veces y luego pasa a una cola de errores con alarma. No se pierde en silencio.
2. **El riesgo es un rango cuando faltan datos.** Una alerta grave sin contexto aparece como 30 a 90 y se ordena como 90. Es más honesto que inventar un número exacto.
3. **Cada servicio declara quién lo administra.** Muchas cuentas ya tienen Config o CloudTrail. Terraform no los crea de nuevo ni los importa por su cuenta.

## Qué cubre y qué sigue

Checkov bajó de 38 hallazgos a 26. Los corregidos agregan trazas, cifrado de variables, un año de registros y recuperación de la tabla. Los restantes tienen [su justificación](docs/SCAN-FINDINGS.md). Esos cambios solo se han probado con un proveedor simulado.

Falta en AWS:

- Entrar al panel con Cognito y ver las alertas.
- Recibir una alerta real de Security Hub.
- Trabajar con más de una cuenta.

Para profundizar: [detalle y capturas](docs/DETALLES.es.md) · [arquitectura](docs/ARCHITECTURE.md) · [seguridad](SECURITY.md)

[Licencia de evaluación](LICENSE)

---

<a name="credenciales"></a>
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Correo</a></sub>
</p>
