# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Comandos

```bash
dotnet build
dotnet run --launch-profile http    # http://localhost:5253
dotnet run --launch-profile https   # https://localhost:7090 y http://localhost:5253
dotnet format                       # formato de código
```

No hay proyecto de tests, así que `dotnet test` no ejecuta ninguna prueba. El proyecto apunta a `net10.0`.

## Arquitectura

Web API de ASP.NET Core en un solo proyecto, creada como ejercicio de integración con Git/GitHub.

- Los endpoints van en controladores dentro de `Controllers/`, con la ruta base `api/[controller]` (por ejemplo, `GET /api/hola/hola` y `GET /api/hola/holatu`).
- `Program.cs` todavía contiene restos de la plantilla de minimal API (un bloque `MapGet` comentado y el record `WeatherForecast`), que no se usan.
- El documento OpenAPI (`/openapi/v1.json`) solo se expone en el entorno `Development`. No hay Swagger UI.

## Cosas a tener en cuenta

- `HolaMundoApi.http` apunta a `/weatherforecast/`, una ruta que no existe.
- Parte de `obj/` está versionado aunque `.gitignore` lo excluye, por lo que compilar ensucia `git status`. No incluyas esos cambios en los commits.

## Flujo de Git

Las tareas se identifican con claves `SCRUM-N`. Se trabaja en ramas `feature/SCRUM-N-descripcion` que entran a `main` mediante pull request, con mensajes como `feat(api):SCRUM-4 Add another End Point`.
