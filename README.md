# Nomi

Control de ingresos y gastos personal. App nativa para iOS construida con SwiftUI, compatible con iOS 16+.

## Funcionalidades

- Registro de ingresos y gastos
- Categorización de transacciones (Comida, Transporte, Entretenimiento, Salud, Otros)
- Dashboard con balance mensual, resumen y gráfica de gastos por categoría
- Historial completo con ordenamiento por fecha y eliminación

## Requisitos

- iOS 16.0+
- Xcode 16+
- Swift 5.0+

## Instalación

1. Clona el repositorio
2. Abre `Nomi.xcodeproj` en Xcode
3. Selecciona un simulador o dispositivo físico
4. Presiona ⌘R para compilar y ejecutar

## Arquitectura

- **SwiftUI** — UI declarativa
- **PersistenciaManager** — Persistencia mediante JSON en disco, compatible con iOS 16+
- **MVVM** — Vistas con ViewModels para lógica de negocio
- **Swift Charts** — Gráfica de gastos por categoría (donut en iOS 17+, barras en iOS 16)
- **NavigationStack** + **TabView** — Navegación

### Estructura del proyecto

```
Nomi/
├── App/
│   ├── NomiApp.swift          # Entry point con PersistenciaManager como environmentObject
│   └── ContentView.swift      # TabView principal (Inicio, Agregar, Historial)
├── Models/
│   ├── Transaccion.swift       # Modelo Codable + Identifiable con TipoTransaccion y Categoria
│   └── PersistenciaManager.swift # Gestor de persistencia JSON (ObservableObject)
├── ViewModels/
│   ├── InicioViewModel.swift   # Lógica de dashboard (balances, filtros, agrupación)
│   └── AgregarViewModel.swift  # Lógica de formulario (validación, creación)
├── Views/
│   ├── InicioView.swift        # Dashboard: balance, tarjetas, gráfica, últimos movimientos
│   ├── AgregarView.swift       # Formulario para nueva transacción
│   └── HistorialView.swift     # Lista completa con swipe-to-delete
├── Components/
│   ├── TarjetaResumenView.swift # Tarjeta de resumen (ingresos/gastos)
│   └── FilaTransaccionView.swift # Fila de transacción reutilizable
└── Assets.xcassets/
```

## Testing

Los tests unitarios están en `NomiTests/` y usan `XCTest`.

```bash
xcodebuild test -scheme Nomi -destination 'platform=iOS Simulator,name=iPhone 16' -quiet
```

### Cobertura de tests

- **TransaccionTests** — Inicialización, valores por defecto, generación de UUID
- **TipoTransaccionTests** — Casos y raw values
- **CategoriaTests** — Casos e iconos SF Symbol
- **InicioViewModelTests** — Cálculo de balance, filtro por mes, agrupación por categoría, ordenamiento
- **AgregarViewModelTests** — Validación de campos, creación de transacciones, reset del formulario

## Linting

El proyecto incluye configuración de SwiftLint y SwiftFormat:

```bash
swiftlint
swiftformat .
```

## Licencia

© 2026 Edwin Yael Jimenez Serrano
