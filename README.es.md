<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS 05/07 · AWS Cloud Security &amp; CSPM Platform" width="100%"></a>

# AWS Cloud Security & CSPM Platform

**¿Cómo seguir una alerta desde la cola hasta la base de datos y verificar el acceso a la API?**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

[English](README.md) · [Evidencia (8)](#probada-en-aws) · [Arquitectura](#arquitectura) · [Pruébala](#pruébala) · [Alcance](#alcance) · [Contacto](#contacto)

</div>

## Probada en AWS

DynamoDB registró **9 de 9 alertas de prueba**. Ninguna llegó a la cola de errores.

26 dic 2026 · AWS CloudShell · `us-east-1` · Código base [`4902e91`](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/4902e91f7559e872cc348d8336ddd01b9850958c)

<p><a href="assets/aws-test/01-despliegue-y-pruebas.png">
  <picture>
    <source media="(max-width: 700px)" srcset="assets/evidence-mobile-es.svg">
    <img src="assets/evidence-es.svg" width="100%" alt="Resumen de la prueba · DYNAMODB · 9 / 9 alertas registradas. Cola de errores 0 mensajes. API sin credenciales HTTP 401. Acceso directo a S3 HTTP 403.">
  </picture>
</a></p>

[Captura original · 1305 × 755](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/01-despliegue-y-pruebas.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-cloud-security-platform) · [Registro de validación](VALIDATION.md#aws-test--2026-12-26)

<details>
<summary><b>Ver las 8 capturas originales</b></summary>

**01 · Ingesta de alertas y controles de acceso**

[![CloudShell muestra nueve alertas enviadas, nueve registros en DynamoDB y cero mensajes en la cola de errores.](assets/aws-test/01-despliegue-y-pruebas.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/01-despliegue-y-pruebas.png)

[PNG · 1305 × 755](assets/aws-test/01-despliegue-y-pruebas.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-cloud-security-platform)

**02 · Nueve alertas de prueba en DynamoDB**

[![Nueve alertas de prueba en DynamoDB](assets/aws-test/05-hallazgos-en-dynamodb.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/05-hallazgos-en-dynamodb.png)

[PNG · 1305 × 755](assets/aws-test/05-hallazgos-en-dynamodb.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-cloud-security-platform/2)

**03 · Colas de Amazon SQS**

[![Colas de Amazon SQS](assets/aws-test/04-colas-sqs.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/04-colas-sqs.png)

[PNG · 1305 × 755](assets/aws-test/04-colas-sqs.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-cloud-security-platform/3)

**Otras capturas**

- [Errores del primer despliegue](assets/aws-test/00-fallos-encontrados.png) · 1305 × 755
- [Panel en CloudFront, antes de iniciar sesión](assets/aws-test/02-panel-en-cloudfront.png) · 1305 × 755
- [Funciones Lambda](assets/aws-test/03-funciones-lambda.png) · 1305 × 755
- [Auditoría de CloudTrail](assets/aws-test/06-auditoria-cloudtrail.png) · 1305 × 755
- [Retiro de recursos y comprobaciones finales](assets/aws-test/07-eliminado-y-comprobado.png) · 1305 × 755

</details>

- **Acceso** · La API respondió 401 sin credenciales y S3 rechazó el acceso directo con 403. [Registro](VALIDATION.md#aws-test--2026-12-26)
- **Limpieza** · 82 recursos creados y 82 eliminados con Terraform. [Captura](assets/aws-test/07-eliminado-y-comprobado.png)
- **Seguridad** · Dependencias y Terraform. El informe de referencia documenta 38 comprobaciones fallidas en Checkov. [Análisis](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171903) · [Hallazgos](docs/SCAN-FINDINGS.md)

> **Límite de la prueba.** Faltan las pruebas con alertas de origen real e inicio de sesión con Cognito. [Alcance](#alcance)

<details>
<summary><b>Resultados y condiciones de la prueba</b></summary>

**DynamoDB registró las nueve alertas de prueba.** Las alertas ficticias entraron por SQS y ninguna terminó en la cola de errores. La API respondió `401` sin credenciales. La prueba no cubrió la recepción de alertas reales ni el inicio de sesión con Cognito.

| Qué se probó | Resultado |
| --- | --- |
| Alertas | Nueve alertas ficticias enviadas a la cola, nueve guardadas y ninguna fallida |
| API | Rechazó una petición sin credenciales (401) |
| Panel | Servido por CloudFront con HTTPS. Abrir el bucket directamente devolvió 403 |
| Auditoría | CloudTrail activo |
| Eliminación | 82 recursos creados y 82 eliminados |

Prueba temporal en la cuenta del autor con datos de demostración. El entorno se retiró el mismo día. El registro de validación detalla los ajustes de la copia de prueba y los recursos eliminados.

El primer intento falló por la política de SNS y una regla de EventBridge. La prueba se completó tras corregirlas, sin reservar capacidad de Lambda. El cambio posterior en el cifrado de S3 solo se validó con pruebas simuladas.

</details>

### Verificación en GitHub Actions

[Pruebas automatizadas](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171863) · [Seguridad](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171903) · [b591774](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/b59177405d9ceab57381bb4119821e39741e1b22)

<details>
<summary><b>Ejecución de referencia y metodología</b></summary>

**GitHub Actions** · [Motor, panel y seis planes de Terraform con proveedor simulado](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51960435189) · [561b897](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/561b897aee4905b71662be2c391bd9df10afa70a)

Estas comprobaciones no despliegan recursos. La captura de CloudShell corresponde a una prueba independiente.

</details>

## Arquitectura

![Ingesta probada · datos ficticios. Amazon SQS → AWS Lambda → DynamoDB. Acceso a la API · sin credenciales. Cliente de prueba → API Gateway → HTTP 401.](assets/architecture-es.svg)

**¿Dónde comenzó la prueba de ingesta?** Las alertas entraron directamente por SQS. El resultado cubre la escritura en DynamoDB y la cola de errores vacía. Falta probar la fuente real y la consulta autenticada.

**Próxima validación.** Seguir un hallazgo de prueba desde la fuente hasta la API y confirmar que solo lo lee una identidad autorizada para esa cuenta y región.

[Vista de arquitectura](assets/architecture-es.svg) · [Código](terraform/modules/automation/main.tf) · [Integración](security_platform/lambda_handlers.py) · [Ver captura relacionada](assets/aws-test/05-hallazgos-en-dynamodb.png)

El diseño para AWS recoge alertas de Security Hub, las procesa con funciones Lambda y las guarda en DynamoDB. El panel las consulta a través de una API con inicio de sesión. La demostración local usa el mismo motor, con datos ficticios y una base de datos en tu computador.

[Arquitectura y límites](docs/ARCHITECTURE.md) · [Diagrama editable](architecture/diagrams/high-level.svg) · [Vista general](architecture/diagrams/high-level.png)

<details>
<summary><b>Detalles técnicos</b></summary>

- **Alertas.** Formato ASFF, un subconjunto de OCSF y adaptadores seleccionados. Alcance por cuenta y región, y eliminación de duplicados.
- **Riesgo.** Severidad, exposición, importancia del recurso y sensibilidad de los datos.
- **Infraestructura.** Seis stacks de Terraform. Orden: 00 → 01 → 02 → 03 → 05 → 04, porque la automatización usa la tabla de los informes.
- **Servicios.** Security Hub CSPM, GuardDuty, Inspector, Access Analyzer, Config, CloudTrail y Macie opcional.
- **Perfiles.** `starter` activa CSPM, Access Analyzer, Config y CloudTrail. `professional` y `enterprise` agregan GuardDuty e Inspector. Son configuraciones iniciales, no una prueba de cobertura.

| Carpeta | Contenido |
| --- | --- |
| [security_platform](security_platform/) | Alertas, puntaje, almacenamiento, simulador y línea de comandos |
| [application/frontend](application/frontend/) | Panel en React y TypeScript |
| [terraform](terraform/) | Seis stacks, módulos y pruebas simuladas |
| [config](config/) / [profiles](profiles/) | Esquema y configuraciones iniciales |
| [tests](tests/) / [examples](examples/) | Pruebas y datos ficticios |

</details>

<details>
<summary><b>Problema, decisiones y entregables</b></summary>

## El problema

Las herramientas de seguridad de AWS pueden generar muchas alertas. El equipo tiene que decidir por dónde empezar y necesita responder:

- ¿Qué alerta se atiende primero y por qué?
- ¿Qué parte de la cuenta se revisó y qué quedó sin evaluar?
- ¿Quién aprueba la corrección antes de aplicarla?
- ¿Qué evidencia queda para una auditoría?

Una lista larga de alertas, sin prioridad ni responsable, no reduce el riesgo.

## Qué entrega esta demostración

Es un ejemplo completo, con alertas ficticias, de cómo ordenar, explicar y aprobar respuestas de seguridad antes de cambiar algo en AWS.

| Pregunta | Qué puedes revisar |
| --- | --- |
| ¿Qué va primero? | Una lista ordenada por riesgo, con la explicación de cada puntaje |
| ¿Qué falta saber? | Un rango de riesgo visible cuando no hay contexto suficiente |
| ¿Qué se evaluó? | Cobertura y resultado por separado: lo que no se revisó no cuenta como aprobado |
| ¿Quién aprueba? | Propuestas de corrección con segundo revisor, vencimiento y detección de cambios (simulado) |
| ¿Qué queda registrado? | Exportación a JSON, CSV y HTML |

![Panel local con alertas ficticias](assets/dashboard.png)

<div align="center"><sub>Panel propio de la demostración, con datos ficticios. No es la consola de AWS.</sub></div>

</details>

## Pruébala

Genera el panel local con alertas ficticias y revisa cómo cambia la puntuación de riesgo según los datos disponibles.

<details>
<summary><b>Reproducir la prueba local paso a paso</b></summary>

Todo esto se ejecuta en tu computador. Necesitas Git, Python 3.10 o posterior, Node.js y npm. No hace falta una cuenta de AWS y no se crea nada en AWS.

**Windows (PowerShell)**

```powershell
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock
.\.venv\Scripts\python.exe -m security_platform build
.\.venv\Scripts\python.exe -m security_platform local
```

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.lock
.venv/bin/python -m security_platform build
.venv/bin/python -m security_platform local
```

Abre `http://127.0.0.1:8787` y detén el panel con Ctrl+C.

**Qué mirar.** Una alerta de severidad alta sin más contexto aparece con un riesgo de 30 a 90, y se ordena como 90. El rango muestra lo que falta averiguar: si está expuesta a Internet, qué tan importante es el recurso y qué datos guarda.

[Todos los comandos](QUICKSTART.md)

</details>

## Alcance

[Registro completo de validación](VALIDATION.md) · Cobertura, riesgos y comprobaciones pendientes

<details>
<summary><b>Cobertura, validaciones anteriores y limitaciones</b></summary>

**Esto es una demostración con datos ficticios.** Las cuentas, alertas y revisores son ejemplos. No provienen de un cliente y este repositorio no presenta resultados de clientes.

**Qué se validó.** El 25 de diciembre de 2026, GitHub Actions aprobó:

- [40 pruebas de Python y seis de Terraform](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879050), estas últimas con un proveedor AWS simulado, y la compilación del panel.
- Las instrucciones de instalación para Linux, hasta comprobar que el panel responde.
- [El análisis de secretos y de vulnerabilidades](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879055) en las dependencias.

Las mismas comprobaciones se ejecutan en cada cambio.

**Qué sigue pendiente.** Checkov, un analizador de seguridad para Terraform, registra 171 comprobaciones aprobadas y [38 fallidas](docs/SCAN-FINDINGS.md), explicadas una por una. La comprobación automática las muestra todas y falla si aparece otra. TFLint y OPA no se han validado.

**Qué no se ha probado en AWS**

- El inicio de sesión con Cognito ni la vista de alertas en el panel de la nube.
- Alertas reales de Security Hub, GuardDuty, Inspector o Macie. Las alertas se enviaron directo a la cola.
- El trabajo entre varias cuentas.

La herramienta sigue bloqueando la evaluación, el plan y el despliegue en la nube: la prueba usó Terraform directamente.

**Otros límites**

- Las correcciones son simuladas. No modifica recursos.
- No descubre cuentas de una organización ni construye el inventario de controles en la nube.
- Los grupos autorizados comparten las cuentas configuradas. No separa clientes entre sí.
- La configuración de AWS usa por defecto el certificado de CloudFront, sin firewall web (WAF), y la recuperación de la base de datos a un momento anterior es opcional.
- No es una certificación ni un servicio de monitoreo, y no reemplaza una auditoría.

**Costos y seguridad.** Ejecutarla en tu computador no genera cargos de AWS. Desplegarla sí generaría cargos en cada cuenta y región, y no hay una estimación mensual verificada: lee antes la [guía de costos](COST-ESTIMATION.md) y las [notas de seguridad](SECURITY.md). Usa solo datos ficticios o sin información sensible.

</details>

## Contacto

Elige una fuente de alertas e indica quién puede autorizar una respuesta.

**[Solicitar una revisión](https://griffin-it-consulting.github.io/?lang=es#contacto)** · [Email](mailto:emanuelgm1998@gmail.com)

[Piloto propuesto](COMMERCIAL-BRIEF.es.md) · [Comparar soluciones](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md) · [Versión 1.0.0 (preliminar)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/releases/tag/v1.0.0-engineering)

**Licencia.** [Solo evaluación](LICENSE). Puedes leer el código y probarlo para evaluarlo. El uso comercial, el uso en producción y la redistribución requieren un acuerdo escrito con el autor. No es una licencia de código abierto.

Alcance, precio y soporte se acuerdan por separado. Este repositorio no incluye un servicio gestionado ni un acuerdo de nivel de servicio (SLA). El proyecto es independiente y no está afiliado a AWS ni avalado por AWS.

## Autor

**Emanuel G.Michea** · [GitHub](https://github.com/griffin-it-consulting) · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Griffin IT Consulting](https://griffin-it-consulting.github.io/?lang=es)

<p>
<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" alt="" height="30" align="middle">&nbsp; AWS Certified Developer – Associate</a><br>
<a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" alt="" height="30" align="middle">&nbsp; CompTIA Security+ ce</a><br>
<a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/amd-rocm-associate.png" alt="" height="30" align="middle">&nbsp; AMD ROCm Certified Associate</a>
</p>

<p>
<a href="https://www.credly.com/users/emanuel-gonzalez-michea/badges/credly"><img src="assets/credly.png" alt="Credly by Pearson" height="17" align="middle"></a>
</p>

---

<div align="center">

[04 · Serverless SaaS](https://github.com/griffin-it-consulting/aws-serverless-saas-platform/blob/main/README.es.md) &nbsp; → &nbsp; **05 / 07** &nbsp; → &nbsp; [06 · Intelligent FinOps](https://github.com/griffin-it-consulting/aws-intelligent-finops/blob/main/README.es.md)

</div>
