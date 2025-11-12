# Ghook, a simple tool for git hooking

ghook, a tiny tool for git hooking, just easy.


## Compile Or Run
```sh
dmd ghook.d # Compile to binary

rdmd ghook.d # Other options..., Run ghook
```

## Usage
```sh
ghook install # Install current .ghook hooks to this git repo, or add the working directory after it
ghook uninstall # Uninstall current .ghook hooks, or add the working directory after it
```

## How to make it?

### `install` command
Same as `git config core.hooksPath <hooks-dir>`

### `uninstall` command
Same as `git config core.hooksPath .git/hooks`