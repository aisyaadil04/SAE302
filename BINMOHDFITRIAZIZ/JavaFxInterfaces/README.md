# CyberQuest JavaFX

JavaFX desktop application for the SAÉ 3.02 project.

## Requirements

- Java JDK 25
- Apache Maven 3.10+
- Internet access on the first Maven build to download JavaFX dependencies

## Run

From the project directory:

```bash
mvn clean javafx:run
```

The application currently uses local demonstration questions. MariaDB integration will be added later. Do not add database passwords to source files.

## Included

- JavaFX dashboard
- Local quiz flow with answer feedback and score
- French user interface
- `PRODUCT.md` product context
- `DESIGN.md` visual design system
- `presentation.pdf` official SAÉ 3.02 requirements

## Linux notes

Maven resolves the JavaFX dependencies for the current operating system. If JavaFX cannot start because of a missing Linux display or native library, run it inside the VM's graphical desktop and install the required JavaFX/OpenGL system packages for that distribution.
