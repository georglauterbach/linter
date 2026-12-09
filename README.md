# A Composite Linter

A container image & GitHub Action that you can use to run multiple linters.

## Linters

[`actionlint`]: https://github.com/rhysd/actionlint
[`editorconfig-checker`]: https://github.com/editorconfig-checker/editorconfig-checker
[`hadolint`]: https://github.com/hadolint/hadolint
[`shellcheck`]: https://github.com/koalaman/shellcheck
[`yamllint`]: https://github.com/adrienverge/yamllint
[`zizmor`]: https://github.com/zizmorcore/zizmor

[EditorConfig]: https://editorconfig.org/

| Linter                   | `LINTER NAME` in ENV   | Check                         |
| :----------------------- | :--------------------- | :---------------------------- |
| [`actionlint`]           | `ACTIONLINT`           | GitHub Actions (correctness)  |
| [`editorconfig-checker`] | `EDITORCONFIG_CHECKER` | [EditorConfig] conformance    |
| [`hadolint`]             | `HADOLINT`             | `Containerfile`s              |
| [`shellcheck`]           | `SHELLCHECK`           | shell scripts                 |
| [`yamllint`]             | `YAMLLINT`             | YAML files                    |
| [`zizmor`]               | `ZIZMOR`               | GitHub Actions (security)     |

## Configuration

| Action                        | ENV Prefix          | Value                                         |
| :---------------------------- | :------------------ | :-------------------------------------------- |
| enable or disable a linter    | `ENABLE_`           | `true` (default) or `false`                   |
| use custom configuration file | `CONFIG_FILE_`      | path to configuration file                    |
| use custom arguments          | `CUSTOM_ARGUMENTS_` | string \[1\] of arguments                     |
| supply specific files \[2\]   | `FIND_COMMAND_`     | string \[1\] with an expression for `find(1)` |

\[1\]: The string is split at each space; the resulting individual arguments are then surrounded by `""` when their command is invoked; hence, you do not need extra escaping.

\[2\]: This is currently only used by [`hadolint`] and [`shellcheck`]
