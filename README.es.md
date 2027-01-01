<img src="assets/banner.es.png" alt="Griffin IT Consulting™ · SERIE AWS 05 / 07 · Cloud Security Platform · Alertas de seguridad · SQS · Lambda · DynamoDB · Emanuel G. Michea" width="100%">

# Canal de alertas de seguridad con SQS, Lambda y DynamoDB

[English](README.md) · **Español** · [Portafolio AWS](https://griffin-it-consulting.github.io/?lang=es#projects) · [![Pruebas](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

| | |
| --- | --- |
| **Problema** | Las alertas de varios servicios llegan repetidas y sin un orden claro de prioridad |
| **Qué construí** | Una cola que las recibe, una función que las normaliza y calcula su riesgo, y un panel para revisarlas |
| **Tecnologías** | Terraform, SQS, Lambda, DynamoDB, API Gateway, Cognito, CloudFront, Python y TypeScript |
| **Resultado** | En AWS: 9 alertas enviadas, 9 guardadas y ninguna fallida |
| **Límite** | Las alertas eran ficticias. No se conectó Security Hub ni GuardDuty con datos reales |

<a id="probada-en-aws"></a>

## La prueba en AWS

[![CloudShell confirma nueve alertas guardadas, la cola de errores vacía y la API protegida](assets/aws-test-4k/01-despliegue-y-pruebas.png)](assets/aws-test-4k/01-despliegue-y-pruebas.png)

<details>
<summary>Ver las 7 capturas · 4K</summary>

1. [Recepción de alertas de seguridad](assets/aws-test-4k/01-despliegue-y-pruebas.png)
2. [Registro de hallazgos](assets/aws-test-4k/05-hallazgos-en-dynamodb.png)
3. [Estado de las colas de Amazon SQS](assets/aws-test-4k/04-colas-sqs.png)
4. [Errores del primer despliegue](assets/aws-test-4k/00-fallos-encontrados.png)
5. [Procesamiento y lectura](assets/aws-test-4k/03-funciones-lambda.png)
6. [Registro de actividad de la cuenta](assets/aws-test-4k/06-auditoria-cloudtrail.png)
7. [Retiro de infraestructura](assets/aws-test-4k/07-eliminado-y-comprobado.png)

[Archivo de pruebas](docs/DETALLES.es.md#aws-4k)

</details>

El 26 de diciembre de 2026 creé 82 recursos y los borré el mismo día. La API rechazó una petición sin credenciales (401) y el bucket del panel no se pudo abrir directamente (403).

**El primer intento falló.** AWS rechazó la política del tema de avisos y una regla de EventBridge. Ambas están corregidas y tienen pruebas. [Captura de los fallos](assets/evidence-1920/00-fallos-encontrados.png) · [Registro](VALIDATION.md#aws-test--2026-12-26)

<a id="arquitectura"></a>

## Recorrido de una alerta

![Nueve alertas ficticias pasaron por SQS y Lambda hasta DynamoDB. Falta validar las fuentes reales y la lectura autenticada.](assets/architecture-es.svg)

**Gestión de fallos.** Dos colas separan los errores de entrega de EventBridge de los fallos de procesamiento de Lambda. La [función de Lambda](security_platform/lambda_handlers.py) identifica cada registro fallido para que una alerta mal formada no obligue a reintentar todo el lote.

**Validación operativa.** Las nueve alertas sintéticas ingresaron directamente en SQS y llegaron a DynamoDB. Falta seguir una alerta de Security Hub a través de EventBridge y comprobar que la [alarma de la cola](terraform/modules/automation/main.tf) se active cuando el mensaje más antiguo lleve más de cinco minutos pendiente de procesamiento.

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
<p align="center"><strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; Ingeniero de nube</p>

<p align="center">
  <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543" title="AWS Certified Developer – Associate"><img src="assets/credentials/aws-developer-associate.png" width="46" align="middle" alt="AWS Certified Developer – Associate"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce" title="CompTIA Security+ ce"><img src="assets/credentials/comptia-security-plus.png" width="51" align="middle" alt="CompTIA Security+ ce"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6" title="AMD ROCm Certified Associate"><img src="assets/credentials/amd-rocm-associate.png" width="44" align="middle" alt="AMD ROCm Certified Associate"></a>
</p>

<p align="center">
  <a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/" title="LinkedIn"><img src="assets/credentials/linkedin.svg" width="20" align="absmiddle" alt="">&nbsp;LinkedIn</a>
  &nbsp;&nbsp;&nbsp;
  <a href="mailto:emanuelgm1998@gmail.com" title="Correo"><img src="assets/credentials/email.svg" width="20" align="absmiddle" alt="">&nbsp;Correo</a>
</p>
