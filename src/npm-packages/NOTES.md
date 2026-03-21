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