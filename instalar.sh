#!/bin/bash

# Salir inmediatamente si algún comando falla
set -e

echo "🚀 ========================================================"
echo "   MicroReels App - Instalador Rápido para Desarrollo (Mac/Linux)"
echo "   ========================================================"

# 1. Verificar si Flutter está instalado
if ! command -v flutter &> /dev/null
then
    echo "❌ Error: Flutter no está instalado en este sistema."
    echo "Asegúrate de instalar el SDK de Flutter antes de continuar."
    exit 1
fi

# 2. Detectar dispositivos reales conectados
echo "📱 Buscando dispositivos o emuladores conectados..."
flutter devices

# 3. Limpiar residuos y descargar dependencias
echo "📦 Limpiando caché y descargando paquetes..."
flutter clean
flutter pub get

# 4. Compilar y ejecutar directamente en el dispositivo móvil conectado
echo "🛠️ Compilando la aplicación e instalando en tu móvil..."
echo "💡 (Nota: Si tienes varios dispositivos, Flutter te pedirá seleccionar uno)."
flutter run --release

echo "✅ ¡Proceso completado con éxito! Revisa la pantalla de tu teléfono."
