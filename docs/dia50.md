
# Día 50 - Fundamentos de APIs de inteligencia artificial

## Objetivos
- Comprender el funcionamiento de los LLM.
- Integrar conceptualmente modelos mediante APIs.
- Diferenciar los roles System, User y Assistant.
- Comprender la temperatura de los modelos.
- Calcular el consumo de tokens y los costos operativos.

## 1. LLM y API

LLM significa Large Language Model.

Una API permite que un programa se comunique con un modelo
de inteligencia artificial de manera automatizada.

El método HTTP POST permite enviar datos para su procesamiento.

## 2. Roles de los mensajes

- System: instrucciones generales del modelo.
- User: información que debe procesar el modelo.
- Assistant: respuesta generada por el modelo.

### Ejemplo industrial

System:
Clasifica las solicitudes de mantenimiento industrial como
eléctricas, mecánicas o hidráulicas.

User:
La máquina número 4 presenta una pérdida de aceite hidráulico.

Assistant:
Hidráulica.

## 3. Temperatura

La temperatura controla la variabilidad de las respuestas
en los modelos compatibles con este parámetro.

- Temperatura baja: mayor consistencia.
- Temperatura alta: mayor variabilidad.

Para clasificación industrial podemos comenzar con 0.2.

Una temperatura baja no garantiza respuestas correctas.

## 4. Tokens

Los tokens son unidades de información procesadas por un LLM.

- Input tokens: instrucciones y datos enviados.
- Output tokens: información generada por el modelo.

Los tokens de procesamiento no son credenciales de acceso.

## 5. Cálculo de costos

Fórmulas:

Tokens mensuales = tokens por solicitud * solicitudes mensuales

Costo de entrada = (tokens de entrada / 1000000) * tarifa

Costo de salida = (tokens de salida / 1000000) * tarifa

Costo total = costo de entrada + costo de salida

### Ejemplo de presupuesto

Solicitudes mensuales: 20000
Tokens System: 100
Tokens User: 150
Tokens Assistant: 50

Tarifa de entrada: USD 1 por millón.
Tarifa de salida: USD 4 por millón.

Resultados:

- Tokens de entrada por solicitud: 250
- Tokens de salida por solicitud: 50
- Tokens de entrada mensuales: 5000000
- Tokens de salida mensuales: 1000000
- Costo mensual de entrada: USD 5
- Costo mensual de salida: USD 4
- Costo mensual total: USD 9
- Costo anual estimado: USD 108

Nota: las tarifas son ficticias y tienen fines educativos.

## 6. Principales proveedores

- OpenAI: GPT.
- Anthropic: Claude.
- Google: Gemini.

Criterios de selección:

- Precisión.
- Costo.
- Latencia.
- Privacidad.
- Capacidad de contexto.
- Compatibilidad.

## 7. Aplicación profesional

Clasificación automatizada de solicitudes industriales
mediante la integración de n8n, APIs de IA y PostgreSQL.

El modelo clasifica la información y n8n ejecuta
las acciones correspondientes.

## 8. Evaluación académica

- Evaluación inicial: 6.67/10.
- Desafío autónomo: 5/10.
- Microevaluación teórica: 9/10.
- Calificación final: 7/10.

## 9. Puntos de mejora

- Interpretación precisa de requisitos.
- Diferenciación de roles en aplicaciones prácticas.
- Cálculo autónomo de tokens y costos.
- Parámetros dinámicos SQL.

## Estado

Fundamentos teóricos trabajados.
Integración real con APIs pendiente de próximas clases.