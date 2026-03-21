
# Global npm Packages (npm-packages)

Installs a list of npm packages globally after the Node.js feature is available.

## Example Usage

```json
"features": {
    "ghcr.io/mwmahlberg/devcontainer-features/npm-packages:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| packages | Comma-, space-, or newline-separated npm packages to install globally. | string | - |

## Configuration examples

Install a small set of global npm CLIs.

```jsonc
"features": {
    "ghcr.io/devcontainers/feature-starter/npm-packages:1": {
        "packages": "typescript,eslint,prettier"
    }
}
```

Use whitespace instead of commas if you prefer to keep the list readable.

```jsonc
"features": {
    "ghcr.io/devcontainers/feature-starter/npm-packages:1": {
        "packages": "typescript npm-check-updates @angular/cli"
    }
}
```

Pin versions directly in the package list when you need deterministic installs.

```jsonc
"features": {
    "ghcr.io/devcontainers/feature-starter/npm-packages:1": {
        "packages": "typescript@5.9.2 eslint@9.36.0"
    }
}
```

If you need a specific Node.js version, declare the Node feature explicitly alongside this Feature.

```jsonc
"features": {
    "ghcr.io/devcontainers/features/node:1": {
        "version": "22"
    },
    "ghcr.io/devcontainers/feature-starter/npm-packages:1": {
        "packages": "typescript,eslint"
    }
}
```

---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/mwmahlberg/devcontainer-features/blob/main/src/npm-packages/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
