# Project: Custom Ubuntu for Programming Contests

## Overview
This project contains a collection of shell scripts designed to customize an Ubuntu 22.04 (Jammy Jellyfish) installation for on-site programming contests. It can be used to prepare a custom ISO (e.g., using Cubic) or to configure an existing Ubuntu installation.

The setup installs various compilers, editors, IDEs, and creates specific user accounts for contest administration and participation.

## Key Files & Directories

*   **`install.sh`**: The main entry point. It iterates through the scripts listed in `scripts/run_order.txt` and executes them.
*   **`vars.sh`**: Configuration file containing environment variables, specifically user account names and encrypted passwords (`ADMIN_USER`, `TEAM_USER`, etc.).
*   **`scripts/`**: Contains the individual installation and configuration scripts.
    *   **`run_order.txt`**: Defines the sequence in which scripts in the `scripts/` directory are executed.
*   **`dots/`**: Contains dotfiles (configuration files) for various tools (vim, codeblocks, etc.) that get copied to user directories.
*   **`postinst/`**: Contains administrative scripts intended to be available after installation.

## Usage

### 1. Configuration
Before running the installation, review and modify **`vars.sh`** to set the desired user accounts and passwords.

### 2. Execution
Run the main installation script as root:

```bash
sudo ./install.sh
```

This script will:
1.  Read `scripts/run_order.txt`.
2.  Execute each script listed there in order.

### 3. Workflow
The typical execution flow defined in `run_order.txt` is:
1.  System upgrade (`dist_upgrade.sh`).
2.  Adding repositories (`add_repo.sh`).
3.  Removing unnecessary packages (`trim.sh`).
4.  Installing software (browsers, compilers, editors, IDEs).
5.  Copying configuration files (`copy_dots.sh`).
6.  Creating users (`add_users.sh`).

## Development & Extension

*   **Adding a new tool:**
    1.  Create a new shell script in `scripts/` (e.g., `scripts/my_tool.sh`).
    2.  Add the script name to `scripts/run_order.txt` at the appropriate position.
*   **Modifying User Configs:** Update files in `dots/` and ensure `scripts/copy_dots.sh` handles them correctly.
*   **Changing Users:** Edit `vars.sh`. Note that passwords must be hashed (e.g., using `openssl passwd -1`).
