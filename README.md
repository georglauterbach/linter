# A Composite Linter

A container image & GitHub Action that you can use to run multiple linters.

## Linters

[`actionlint`]: https://github.com/rhysd/actionlint
[`editorconfig-checker`]: https://github.com/editorconfig-checker/editorconfig-checker
[`hadolint`]: https://github.com/hadolint/hadolint
[`shellcheck`]: https://github.com/koalaman/shellcheck
[`yamllint`]: https://github.com/adrienverge/yamllint
[`zizmor`]: https://github.com/zizmorcore/zizmor

| Linter                   | `LINTER NAME`          | Check                         |
| :----------------------- | :--------------------- | :---------------------------- |
| [`actionlint`]           | `ACTIONLINT`           | GitHub Actions (correctness)  |
| [`editorconfig-checker`] | `EDITORCONFIG_CHECKER` | [EditorConfig](https://editorconfig.org/) conformance |
| [`hadolint`]             | `HADOLINT`             | `Containerfile`s              |
| [`shellcheck`]           | `SHELLCHECK`           | shell scripts                 |
| [`yamllint`]             | `YAMLLINT`             | YAML files                    |
| [`zizmor`]               | `ZIZMOR`               | GitHub Actions (security)     |

## Configuration

| Action                        | ENV Prefix (1)      | Values                                         |
| :---------------------------- | :------------------ | :--------------------------------------------- |
| enable or disable a linter    | `ENABLE_`           | `true` (default) or `false`                    |
| use custom configuration file | `CONFIG_FILE_`      | path to configuration file                     |
| use custom arguments          | `CUSTOM_ARGUMENTS_` | space-separated, unescaped (2) string of arguments |

(1): Supply "`LINTER NAME`" after the environment variable prefix to refer to a specific linter.

(2): All items are split at spaces and surrounded by `""` when used as arguments to the linter. Hence, you do not need extra escaping.
