# AWS Cloud Security & CSPM — piloto propuesto

[English](COMMERCIAL-BRIEF.md) · [Ver la demostración](README.es.md) · [Comparar las demostraciones AWS](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md)

Para equipos que reciben alertas de seguridad de AWS y no saben cuáles atender primero.

## Qué decides con el piloto

**¿Qué alerta va primero, por qué, y quién aprueba la corrección?**

1. Elegimos una fuente de alertas y una cuenta.
2. Revisamos qué datos trae cada alerta y qué falta saber.
3. Ordenamos las alertas por riesgo, con la explicación de cada puntaje.
4. Preparamos una propuesta de corrección y quién debe aprobarla.

## Qué recibes

| Entregable | Está completo cuando |
| --- | --- |
| Lista priorizada | Cada alerta tiene un puntaje explicado y un responsable propuesto |
| Lista de datos faltantes | Lo que no se evaluó aparece aparte y no cuenta como aprobado |
| Propuesta de corrección | Indica el recurso, la acción, el riesgo y quién aprueba |

Son entregables propuestos. El alcance final, el precio y los plazos se acuerdan por escrito antes de empezar.

## Qué necesito de ti

- Un ejemplo de alertas sin información sensible.
- Las cuentas, regiones y herramientas de seguridad que usas.
- La persona que atiende las alertas.

No envíes contraseñas, claves de acceso ni datos de clientes. Tú conservas el control de tus cuentas y autorizas cada cambio.

## Qué está probado y qué no

El puntaje, el panel y la aprobación simulada funcionan en local con alertas ficticias, y 40 pruebas de Python pasan en GitHub Actions. La infraestructura se desplegó una vez en una cuenta de AWS del autor, se probó con alertas ficticias y se eliminó. No se ha conectado a alertas reales. Checkov mantiene [38 hallazgos documentados](docs/SCAN-FINDINGS.md) en el código Terraform. [Registro de validación](VALIDATION.md)

## Qué queda fuera

La conexión con tus cuentas, la aplicación de correcciones reales y el monitoreo continuo. Requieren un alcance propio y pruebas en tu entorno. El piloto no reemplaza una auditoría.

El piloto no garantiza ahorros ni el cumplimiento de una norma, y no incluye soporte continuo ni un acuerdo de nivel de servicio (SLA). Los cargos de AWS y de otros proveedores son del dueño de la cuenta. El uso comercial del código requiere un acuerdo aparte.

## Siguiente paso

[Contacta a Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) e indica qué herramientas de seguridad usas, cuántas cuentas y regiones tienes y qué decisión quieres mejorar.
