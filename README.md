# homebrew-tap

Формулы Homebrew для патченых сборок.

## likec4-patched

LikeC4 1.62.0 с двумя исправлениями, отправленными в upstream:

- [likec4/likec4#3769](https://github.com/likec4/likec4/pull/3769): кэшированная раскладка сохраняет направление ребра, из-за чего пропадает ложный `direction-changed` drift после попадания в кэш layout;
- [likec4/likec4#3748](https://github.com/likec4/likec4/pull/3748): при слиянии двунаправленных рёбер сохраняются связи обоих направлений.

Установка:

```sh
brew tap DenisMayorko/tap
brew trust denismayorko/tap
brew install DenisMayorko/tap/likec4-patched
```

В Homebrew 7 сторонние tap-и нужно явно пометить доверенными; без `brew trust` установка остановится с ошибкой «Refusing to load formula from untrusted tap».

Формула ставит бинарник `likec4`. Если раньше стояли core-формула `likec4` или npm-пакет `likec4`, их нужно убрать:

```sh
brew uninstall likec4
npm uninstall -g likec4
```

Формула закреплена на версии 1.62.0. После того как исправления примут в LikeC4 и выйдет релиз, tap можно удалить:

```sh
brew uninstall likec4-patched
brew untap DenisMayorko/tap
```

Исходный tarball с патчами лежит в [релизе форка](https://github.com/DenisMayorko/likec4/releases/tag/v1.62.0-patched.1).
