# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a personal Emacs configuration built with nix-doom-emacs-unstraightened, a Nix-based Doom Emacs configuration system. The configuration is structured as a Nix flake and provides a comprehensive development environment.

## Essential Commands

### Development Commands

- `nix run .` - Start Doom Emacs with this configuration
- `nix develop` - Enter development shell with all tools available
- `nix flake check` - Validate configuration and run checks
- `nix fmt` - Format all Nix files using treefmt

### Formatting and Linting

- `nix fmt` - Runs treefmt to format multiple file types:
  - Nix files (nixfmt)
  - Markdown files (mdformat)
  - YAML files (yamlfmt)
  - JSON files (jsonfmt)
  - Shell scripts (shfmt, shellcheck)
  - Removes dead code (deadnix, statix)

## Architecture

### Core Structure

- `flake.nix` - Main flake configuration with build system and dependencies
- `config/` - Doom Emacs configuration directory containing:
  - `init.el` - Doom modules and flags configuration
  - `config.el` - Personal configuration and customizations
  - `packages.el` - Additional package declarations

### Configuration Organization

#### Doom Emacs Files

- `config/init.el` - Doom Emacs modules configuration (what features to enable)
- `config/config.el` - Personal Emacs Lisp configuration and customizations
- `config/packages.el` - Additional packages not included in Doom modules

### Key Features

- Doom Emacs framework with extensive module system
- Nix-based package management and reproducible builds
- Integrated development tools and language support
- Built-in formatting and linting for multiple file types

### Development Patterns

#### Adding New Packages

1. Add package declarations to `config/packages.el`
1. Configure the package in `config/config.el`
1. Enable relevant Doom modules in `config/init.el` if available

#### Doom Modules

- Enable/disable features by modifying module flags in `config/init.el`
- Each module provides pre-configured packages and settings
- Customize module behavior in `config/config.el`

### Nix-Specific Patterns

- The flake.nix uses nix-doom-emacs-unstraightened as the base
- Configuration directory is passed via `doomPrivateDir = ./config`
- Use `nix run .` to test configuration changes
- Formatting tools are managed via treefmt

# important-instruction-reminders

Do what has been asked; nothing more, nothing less.
NEVER create files unless they're absolutely necessary for achieving your goal.
ALWAYS prefer editing an existing file to creating a new one.
NEVER proactively create documentation files (\*.md) or README files. Only create documentation files if explicitly requested by the User.
