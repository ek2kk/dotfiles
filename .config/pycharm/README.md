# PyCharm

PyCharm используется для просмотра проекта. Код, Git и диффы остаются в терминале.

## Подключение

Для PyCharm 2026.3 нужны шрифт `Obel Mono` и плагин `Kanagawa Dragon Theme`
(`com.gnakic.kanagawa.dragon`). Полностью закройте PyCharm, затем из корня dotfiles
запустите `./install.sh --pycharm`. Скрипт подключит `editor-font.xml`, `laf.xml` и
`colors.scheme.xml` в `~/Library/Application Support/JetBrains/PyCharm2026.3/options/`.
Исходные файлы сохранятся там же с суффиксом `.bak.<timestamp>`.

При переходе на новую ветку PyCharm проверьте каталог версии и обновите путь в
`install.sh`. После изменения шрифта или темы в самой IDE проверьте ссылки через
`ls -l` в каталоге `options`.

## Просмотр проекта

- В панели `Project` через `⋮ → Behavior` включите `Enable Preview Tab`,
  `Open Directories with Single Click` и `Always Select Opened File`. Один клик
  по файлу показывает его в общем предпросмотре. Чтобы оставить файл открытым,
  дважды кликните по вкладке или вызовите `Keep Tab Open`.
- Через `⋮ → Appearance` выключите `Members`, `Excluded Files` и
  `Scratches and Consoles`.
- В `View → Appearance` включите `Compact Mode` и `Tool Window Bars`, скройте
  `Toolbar` и `Navigation Bar`. С боковой панели доступны `Project` и `Structure`.
- В `Settings → Appearance & Behavior → System Settings` включите синхронизацию
  внешних изменений при возврате в окно IDE или открытии вкладки.
- В `Settings → Version Control → Confirmation` выключите
  `Highlight modified lines in the gutter`.
