<div align="center">
  <img src="assets/logo.svg" width="200" alt="CONTAPI Logo">
  
  # CONTAPI
  
  ![Flutter](https://img.shields.io/badge/Flutter-3.11.4-02569B?logo=flutter&logoColor=0175C2)
  ![Dart](https://img.shields.io/badge/Dart-3.11.4-0175C2?logo=dart&logoColor=0175C2)
  ![License](https://img.shields.io/badge/License-MIT-green)
  ![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue)
  
  **App personal de control de gastos para usuarios mexicanos**
  
  📊 Registra tus gastos | 💰 Gestiona presupuestos | 📈 Visualiza tus finanzas
</div>

---

## ✨ Características

| Característica | Descripción |
|----------------|-------------|
| 📝 **Registro de Gastos** | Registra transacciones con categorías, montos y fechas |
| 📂 **Categorías** | Categorías predefinidas y personalizadas para organizar tus gastos |
| 💵 **Presupuestos** | Establece límites de gasto por categoría |
| 📊 **Gráficos** | Visualiza tus gastos con gráficos interactivos (fl_chart) |
| 🌐 **Español** | Interfaz completamente en español (locale es_ES) |
| 💾 **Sin conexión** | Base de datos local SQLite - funciona sin internet |
| 📱 **Material Design** | Interfaz moderna y atractiva con Material 3 |

---

## 🚀 Comenzar

### Requisitos previos

- Flutter SDK 3.11.4 o superior
- Dart SDK 3.11.4 o superior
- Android Studio / Xcode (para desarrollo móvil)

### Instalación

```bash
# Clonar el repositorio
git clone https://github.com/Heberjfet/Contapi-app.git
cd Contapi-app

# Instalar dependencias
flutter pub get

# Ejecutar la app
flutter run
```

### Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada
├── core/
│   ├── constants/               # Colores y temas
│   └── utils/                  # Utilidades (formatters)
├── data/
│   ├── models/                 # Modelos de datos
│   │   ├── budget.dart
│   │   ├── category.dart
│   │   └── transaction.dart
│   ├── repositories/           # Repositorios de datos
│   └── services/               # Servicios (DatabaseService)
└── presentation/
    ├── screens/                # Pantallas de la app
    │   ├── home_screen.dart
    │   ├── transactions_screen.dart
    │   ├── budgets_screen.dart
    │   ├── settings_screen.dart
    │   ├── onboarding_screen.dart
    │   └── main_shell.dart
    └── viewmodels/             # ViewModels (Provider)
        └── app_viewmodel.dart
```

---

## 🛠️ Tech Stack

| Tecnología | Uso |
|------------|-----|
| **Flutter** | Framework UI multiplataforma |
| **Provider** | Gestión de estado |
| **sqflite** | Base de datos SQLite local |
| **fl_chart** | Gráficos interactivos |
| **shared_preferences** | Almacenamiento de preferencias |
| **intl** | Formateo de fechas en español |

---

## 📱 Capturas de Pantalla

| Home | Transacciones | Gráficos |
|:----:|:-------------:|:---------:|
| Resumen de gastos del mes | Lista de todas las transacciones | Visualización de gastos por categoría |

---

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/nueva-caracteristica`)
3. Commit tus cambios (`git commit -m 'Agregar nueva característica'`)
4. Push a la rama (`git push origin feature/nueva-caracteristica`)
5. Abre un Pull Request

---

## 📄 Licencia

Este proyecto está bajo la licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.

---

<div align="center">
  Hecho con ❤️ para usuarios mexicanos
</div>
