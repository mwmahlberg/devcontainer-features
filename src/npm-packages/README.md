# Global npm Packages (npm-packages)

Installs a list of npm packages globally inside the dev container.

## Example Usage

```json
"features": {
    "ghcr.io/devcontainers/feature-starter/npm-packages:1": {
        "packages": "typescript,eslint"
    }
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| packages | Comma-, space-, or newline-separated npm packages to install globally. | string | - |

## Notes

This Feature depends on `ghcr.io/devcontainers/features/node:1` and uses that Feature's default Node.js configuration.

If you need a specific Node.js version or additional Node Feature options, declare `ghcr.io/devcontainers/features/node:1` explicitly in your `devcontainer.json` and align this Feature accordingly.

---

_Note: This file was authored for this repository and follows the structure of the auto-generated Feature READMEs._