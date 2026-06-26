#!/bin/bash

echo "🚀 Detectando dispositivos conectados..."
flutter devices

echo "📦 Limpiando caché y obteniendo dependencias..."
flutter pub get

echo "🛠️ Compilando la aplicación e instalando en tu móvil..."
# Este comando compila la app y la lanza directamente en el teléfono conectado
flutter run --release

echo "✅ ¡Proceso completado! Mira la pantalla de tu móvil."
