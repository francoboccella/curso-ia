
import requests
import os

api_key = os.getenv("GEMINI_API_KEY")

modelo = "gemini-3.5-flash-lite"

url = f"https://generativelanguage.googleapis.com/v1beta/models/{modelo}:generateContent"

solicitud = input("Ingrese la solicitud de mantenimiento: ")

headers = {
    "Content-Type": "application/json",
    "x-goog-api-key": api_key
}

body = {
    "systemInstruction": {
        "parts": [
            {
                "text": "Sos un especialista en mantenimiento industrial. Clasifica la solicitud como Electrica, Mecanica o Hidraulica. Responde unicamente con la categoria correspondiente."
            }
        ]
    },
    "contents": [
        {
            "role": "user",
            "parts": [
                {
                    "text": solicitud
                }
            ]
        }
    ],
    "generationConfig": {
        "temperature": 0.2
    }
}

respuesta = requests.post(
    url,
    headers=headers,
    json=body,
    timeout=30
)

if respuesta.status_code == 200:
    datos = respuesta.json()

    clasificacion = datos["candidates"][0]["content"]["parts"][0]["text"]

    tokens_entrada = datos["usageMetadata"]["promptTokenCount"]
    tokens_salida = datos["usageMetadata"]["candidatesTokenCount"]
    tokens_totales = datos["usageMetadata"]["totalTokenCount"]

    modelo = datos["modelVersion"]

    print("Estado: Solicitud exitosa")
    print("Clasificacion:", clasificacion)
    print("Tokens de entrada:", tokens_entrada)
    print("Tokens de salida:", tokens_salida)
    print("Tokens totales:", tokens_totales)
    print("Modelo:", modelo)

else:
    print("Error en la solicitud:", respuesta.status_code)
