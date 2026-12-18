# Contributing

Thanks for taking the time to contribute! This document describes how to propose
changes to this package.

## Requirements

- PHP 8.1 or higher.
- [Composer](https://getcomposer.org/).

## Getting started

Fork and clone the repository, then install the dependencies:

```bash
composer install
```

For the code-style checks, install Pint 1.33.0 with PHP 8.3 or higher. Make sure
Composer's global bin directory is on your `PATH`.

```bash
composer global require laravel/pint:1.33.0
```

## Running the checks

With PHP 8.4 or later, Composer, Make and Pint 1.33.0 on the `PATH`, run the
fresh-clone verification gate:

```bash
make verify
```

This installs dependencies, audits the resolved dependency versions and runs
`composer check`. Libraries intentionally resolve their development dependencies
without a committed lock file.

If you use [pre-commit](https://pre-commit.com/), `pre-commit install` enables an
optional Pint check on staged PHP files.

A single command runs the full gate — tests, static analysis, and code style:

```bash
composer check
```

You can also run each step on its own:

```bash
composer test      # PHPUnit
composer phpstan   # static analysis
composer cs        # code-style check (dry run)
composer cs-fix    # apply code-style fixes
```

Please make sure `composer check` passes before opening a pull request. CI tests
every supported PHP version and runs Pint on PHP 8.5.

## Coding standards

- Follow the existing code style; run `composer cs-fix` to format your changes.
- Keep changes focused, and add tests for new behavior and bug fixes.

## Submitting changes

1. Create a branch off `main`.
2. Make your change with tests, and keep `composer check` green.
3. Write clear commit messages ([Conventional Commits](https://www.conventionalcommits.org/)
   are appreciated).
4. Update `CHANGELOG.md` for user-facing changes.
5. Open a pull request and fill in the template: describe what changes and why, and
   link any related issue.

## Reporting bugs and requesting features

Use the issue templates (Bug report / Feature request). For security issues, please
follow the [security policy](SECURITY.md) rather than opening a public issue.
