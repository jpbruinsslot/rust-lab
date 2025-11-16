# 👩‍🔬 Rust Lab

This repository serves as a personal "Rust Lab" for experimenting with various
Rust concepts, features, and small projects. It's set up to easily create,
build, run, and test individual Rust binaries.

## 🚀 Getting Started

These instructions will get you a copy of the project up and running on your
local machine for development and experimentation purposes.

### 🛠️ Prerequisites

You will need the following installed:

- [Rust](https://www.rust-lang.org/tools/install) (including Cargo)
- `make`
- `cargo-watch` (optional, for `make watch-%` command):

  ```bash
  cargo install cargo-watch
  ```

### 📦 Installation

1.  Clone the repository:

    ```bash
    git clone https://github.com/jpbruinsslot/rust-lab.git
    cd rust-lab
    ```

## 💻 Usage

This project uses a `Makefile` to streamline common development tasks.

### ✨ Creating a New Experiment

To start a new Rust experiment:

```bash
make new name=my_new_experiment
```

This will create `src/bin/my_new_experiment.rs` based on `template.rs`. You can
then edit this file and run it using `make my_new_experiment`.

### ▶️ Run an Experiment

To run a specific experiment, use the `make <experiment_name>` command:

```bash
make hello

# Or using the explicit run command
make run-hello
```

### 🧪 Test an Experiment

To run all tests for the project, use:

```bash
make test
```

To run tests for a specific experiment, use `make test-<experiment_name>`:

```bash
make test-hello
```

### 🐞 Debug an Experiment

To build and debug a specific experiment using `rust-gdb`, use
`make debug-<experiment_name>`:

```bash
make debug-hello
```

This command will build the experiment in debug mode and then launch `rust-gdb`
attached to it.

### ⚙️ Available Commands

Run `make help` to see a list of all available commands:

```bash
make help
```

Here are some common commands:

- **`make <experiment_name>`**: Run a specific experiment (e.g., `make hello`).
- **`make run-<experiment_name>`**: Alias for `make <experiment_name>`.
- **`make build`**: Build all binaries in release mode.
- **`make build-<experiment_name>`**: Build a specific experiment in release
  mode.
- **`make test`**: Run all tests.
- **`make test-<experiment_name>`**: Run tests for a specific experiment.
- **`make clean`**: Remove build artifacts.
- **`make fmt`**: Format code according to Rust style guidelines.
- **`make fmt-check`**: Check if code is formatted correctly without applying
  changes.
- **`make check`**: Check code for errors without building.
- **`make clippy`**: Run Clippy linter for common code mistakes and style
  issues.
- **`make watch-<experiment_name>`**: Watch for file changes and automatically
  re-run a specific experiment (requires `cargo-watch`).
- **`make new name=<experiment_name>`**: Create a new Rust experiment file
  (`src/bin/<experiment_name>.rs`) from a template.

## 📖 License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE)
file for details.
