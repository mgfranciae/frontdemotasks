@echo off
echo Creando estructura de carpetas para Proyecto Flutter Clean Code...

:: Navegar a la carpeta lib
cd lib

:: Crear Carpetas
mkdir core\constants
mkdir core\utils
mkdir data\models
mkdir data\services
mkdir screens\splash
mkdir screens\login
mkdir screens\register
mkdir screens\tasks
mkdir widgets

:: Crear Archivos Vacios en Core
type nul > core\constants\api_constants.dart
type nul > core\utils\validators.dart

:: Crear Archivos Vacios en Data
type nul > data\models\user_model.dart
type nul > data\models\register_response.dart
type nul > data\services\auth_service.dart

:: Crear Archivos Vacios en Screens
type nul > screens\splash\splash_screen.dart
type nul > screens\login\login_screen.dart
type nul > screens\register\register_screen.dart
type nul > screens\tasks\task_principal_screen.dart

:: Crear Archivos Vacios en Widgets
type nul > widgets\custom_text_field.dart

echo.
echo ============================================
echo   Estructura creada exitosamente.
echo ============================================
pause