# InterviewTrainer-iOS

Aplicación para iOS orientada a practicar y prepararse para entrevistas. Permite configurar un examen, responder preguntas de opción múltiple y revisar los resultados con explicaciones.

## Funcionalidades actuales

- Pantalla de inicio para comenzar una práctica.
- Configuración del examen por tema, dificultad e idioma (español o inglés).
- Generación de exámenes y carga de preguntas desde un servicio HTTP.
- Navegación entre preguntas y selección de respuestas.
- Envío de respuestas y consulta de puntuación, respuestas correctas e incorrectas y explicaciones.
- Validaciones de respuestas y manejo de errores del servicio.

## Tecnologías

- Swift 5.9
- SwiftUI
- iOS 15 o posterior
- Tuist para definir y generar el proyecto Xcode
- `URLSession` para la comunicación con el backend

## Requisitos y ejecución

1. Abre `InterviewTrainer.xcworkspace` en Xcode.
2. Selecciona el esquema `InterviewTrainer` y un simulador o dispositivo iOS.
3. Ejecuta la aplicación con **Run**.

La aplicación espera que el backend esté disponible en `http://127.0.0.1:8000`. La URL base se configura en `Features/Ajustes/Sources/Data/Services/APIConfiguration.swift`; actualízala si tu backend utiliza otra dirección. El backend no está incluido en este repositorio.

Para ejecutar las pruebas, selecciona el esquema `InterviewTrainer`, `Home` o `Ajustes` en Xcode y usa **Product > Test**.

## Estructura del proyecto

```text
InterviewTrainer/
  Sources/App/           Inicio y composición de pantallas
InterviewTrainerTests/   Pruebas de integración de la aplicación
Features/
  Home/                  Inicio
  Ajustes/               Configuración del examen, dominio, API y pruebas
  Configuration/         ConfigurationSettingsView
  Exam/                  Pantalla de preguntas y respuestas
  Results/               Resultados del examen
  Resumen/               Resumen de resultados
  Historial/             Historial de exámenes
  RevisionRespuestas/    Revisión detallada de respuestas
Project.swift           Definición de targets y dependencias con Tuist
Tuist.swift             Configuración de Tuist
```

## Recorrido de las pantallas

1. `InterviewTrainer/Sources/App/AppRootView.swift` presenta Inicio y conecta los targets de pantalla.
2. `ConfigurationSettingsView` configura el tema, la dificultad y el idioma.
3. Al generar el examen, pasa al target `Exam`, que muestra las preguntas y permite avanzar o retroceder.
4. Al finalizar, pasa al target `Results`, que muestra la puntuación y la explicación por pregunta.

Cada módulo de pantalla bajo `Features/` tiene su propio target: `Home`, `Ajustes`, `Configuration`, `Exam`, `Results`, `Resumen`, `Historial` y `RevisionRespuestas`. `AjustesView` coordina el estado del flujo y recibe las demás vistas desde la app; así no se crean dependencias circulares. Los targets de pantalla reutilizan los modelos y servicios compartidos de `Ajustes`, evitando duplicar datos o llamadas HTTP. `Ajustes` conserva las capas completas: la presentación depende del contrato `ExamRepository`; `DefaultExamRepository` conecta ese contrato con `ExamAPIService`, y `AjustesAssembly` reúne las dependencias.
