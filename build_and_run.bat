@echo off
echo 🚀 Detectando dispositivos conectados...
call flutter devices

echo 📦 Limpiando cache y obteniendo dependencias...
call flutter pub get

echo 🛠️ Compilando la aplicacion e instalando en tu movil...
call flutter run --release

echo ✅ ¡Proceso completado! Mira la pantalla de tu movil.
pause
