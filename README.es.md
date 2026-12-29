<img src="assets/banner.es.png" alt="Canal de alertas con SQS y Lambda. Emanuel G. Michea, Cloud Engineer" width="100%">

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

[![CloudShell confirma nueve alertas guardadas, la cola de errores vacía y la API protegida](assets/aws-test/01-despliegue-y-pruebas.png)](assets/aws-test-4k/01-despliegue-y-pruebas.png)

[Ampliación 4K](assets/aws-test-4k/01-despliegue-y-pruebas.png) · [Todas las capturas (8)](docs/DETALLES.es.md#aws-4k)

El 26 de diciembre de 2026 creé 82 recursos y los borré el mismo día. La API rechazó una petición sin credenciales (401) y el bucket del panel no se pudo abrir directamente (403).

**El primer intento falló.** AWS rechazó la política del tema de avisos y una regla de EventBridge. Ambas están corregidas y tienen pruebas. [Captura de los fallos](assets/aws-test/00-fallos-encontrados.png) · [Registro](VALIDATION.md#aws-test--2026-12-26)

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

---

Proyecto personal de **Emanuel G. Michea**, Cloud Engineer. [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Correo](mailto:emanuelgm1998@gmail.com) · [Licencia de evaluación](LICENSE)
