<p align="center">
  <img src="logo.png" alt="Логотип T3KOT" width="136">
</p>

<h1 align="center">T3KOT</h1>

<p align="center">
  <strong>Трёхмерный платформер от первого лица сквозь туман и грозы.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Godot-4.7-478CBF?style=flat-square&logo=godotengine&logoColor=white" alt="Godot 4.7">
  <img src="https://img.shields.io/badge/GDScript-355570?style=flat-square&logo=godotengine&logoColor=white" alt="GDScript">
  <img src="https://img.shields.io/badge/Windows-0078D6?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black" alt="Linux">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android">
  <a href="https://github.com/wafladev/T3KOT/releases/latest"><img src="https://img.shields.io/github/v/release/wafladev/T3KOT?style=flat-square&label=release&color=4c6ef5" alt="Последний релиз"></a>
  <img src="https://img.shields.io/badge/status-first%20game-8A2BE2?style=flat-square" alt="Первая игра">
</p>

<p align="center">
  <a href="README.md">Read in English</a>
</p>

T3KOT — моя первая игра: трёхмерный платформер от первого лица, полностью написанный на Godot 4 во время изучения геймдева. Поднимайтесь по гигантским каменным платформам на цепях, исправляйте неудачные прыжки прыжками от стен в замедлении и пробивайтесь сквозь дождь, молнии и ветер к вершине башни.

## Особенности

- **Графика в духе PlayStation 1.** Игра рендерится в половинном разрешении с 4x4 дизерингом Байера и 5-битной квантованностью цвета. Текстуры используют фильтрацию ближайшего соседа, а весь текст, включая меню и титры, набран пиксельным шрифтом без сглаживания.
- **Процедурное небо.** Облака плавно плывут по небу: один проход скай-шейдера и одна выборка текстуры на пиксель, без расчётов на процессоре.
- **Поддержка геймпада.** Игра полностью проходится с контроллера: стики отвечают за движение и обзор, A — прыжок, Start — пауза, а в меню работают стик, D-pad, A и B.
- **Большая каменная площадка за спавном.** Ровная плита 32 × 40 с каменной текстурой; её размеры и форму (брусок или круг) можно менять в инспекторе.
- **Прыжки от стен в замедлении.** Коснитесь стены в воздухе — время замедлится; нажмите прыжок ещё раз вовремя, чтобы оттолкнуться и спасти неудачный прыжок. Двойного прыжка намеренно нет.
- **Живая гроза.** Дождь следует за вами вверх по башне, крупные пиксельные капли стекают по «линзе» и слегка преломляют картинку, молния дважды вспыхивает и на миг открывает башню, после чего с задержкой гремит гром. Порывы ветра толкают в воздухе, а на платформах поблёскивают лужи.
- **Выразительная камера.** Покачивание при ходьбе, дыхание в покое, пружинистое проседание при приземлении, крен при стрейфе и расширение угла обзора при быстром падении.
- **Честные контрольные точки.** После падения вы возрождаетесь на последней платформе, на которой стояли.
- **Меню паузы и звук.** Трёхмерное меню паузы, звуки приземления, зависящие от силы удара, плавное управление от первого лица и сенсорная раскладка для телефонов.
- **Финал.** Белая вспышка, субтитры и надпись «THE END» на самой высокой платформе.

## Скачать

Последний релиз — **v1.4, Gamepad and Clouds Update**. Сборки доступны для Windows, Linux и Android.

| Платформа | Файл | Как запустить |
|---|---|---|
| Windows 10/11 (x64) | [T3KOT.exe](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.exe) | Запустите файл. Если SmartScreen покажет предупреждение, нажмите **Подробнее**, затем **Выполнить в любом случае**. |
| Linux (x86_64) | [T3KOT.x86_64](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.x86_64) | Сделайте файл исполняемым и запустите:<br>`chmod +x T3KOT.x86_64`<br>`./T3KOT.x86_64` |
| Android (arm64) | [T3KOT.apk](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.apk) | Откройте APK на устройстве. При запросе разрешите установку из неизвестных источников. |

**Обновляетесь со старой версии?** В v1.4 сменился ключ подписи Android, поэтому APK не устанавливается поверх v1.3 и более ранних версий: удалите старую версию и установите v1.4 заново (сохранения не переносятся).

[Все релизы](https://github.com/wafladev/T3KOT/releases)

## Управление

| Действие | ПК | Телефон | Геймпад |
|---|---|---|---|
| Движение | W A S D или стрелки | Левый джойстик | Левый стик |
| Обзор | Мышь | Свайп по правой половине экрана | Правый стик |
| Прыжок / прыжок от стены | Пробел | Кнопка прыжка | A (крест) |
| Пауза | Esc | Кнопка паузы | Start |

В меню паузы: левый стик или D-pad — выбор пункта, A — подтвердить, B или Start — продолжить игру. Подходит любой геймпад, который видит система (XInput, DualShock/DualSense, Switch Pro и т. п.).

## Запуск из исходников

1. Установите [Godot 4.7](https://godotengine.org/download) или новее с рендерером Forward Plus.
2. В Godot выберите **Импорт** и укажите `project.godot` в папке репозитория.
3. Нажмите **F5**, чтобы запустить проект. Главная сцена — `scenes/Main.tscn`.

Пресеты экспорта для Windows, Linux и Android уже есть в `export_presets.cfg`. Для экспорта на Android также понадобятся Android SDK и ключ подписи.

## История версий

| Версия | Релиз | Главное |
|---|---|---|
| [v1.4](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.4) | Gamepad and Clouds Update | Поддержка геймпада, процедурные движущиеся облака, большая ровная каменная площадка за спавном с настраиваемой формой, новая иконка-логотип, отключена заставка Godot |
| [v1.3](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.3) | The Storm Update | Графика PS1, дождь и капли на линзе, молнии и гром, порывы ветра, лужи |
| [v1.2](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.2) | Pause Menu, Sounds and Livelier Camera | Трёхмерное меню паузы, звуки ударов, живая камера, переработанные прыжки от стен, исправления на мобильных |
| [v1.0](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.0) | First Release | Первые сборки для Windows, Linux и Android |

## Технологии

- **Движок:** Godot 4.7 (Forward Plus) и GDScript для геймплея, интерфейса и процедурных систем.
- **Рендеринг:** шейдеры Godot для дизеринга PS1, капель на линзе и экранных эффектов.
- **Шрифт меню:** Pixelify Sans по лицензии SIL Open Font License 1.1.
- **Звуки ударов:** Kenney Impact Sounds по лицензии CC0. Остальные звуки сгенерированы процедурно.

## Структура проекта

```text
project.godot        настройки проекта Godot и карта ввода
scenes/              главная сцена, игрок, платформы и финишная платформа
scripts/             игрок, камера, прыжок от стены, гроза, пауза, сенсорное управление
resources/           материалы и шрифт Pixelify Sans
sounds/              звуковые эффекты и их лицензии
icon.png             иконка приложения
logo.png             логотип проекта
```

## Благодарности

- Звуки: [Kenney Impact Sounds](https://kenney.nl/assets/impact-sounds) (CC0); остальные звуки сгенерированы процедурно.
- Шрифт: [Pixelify Sans](https://fonts.google.com/specimen/Pixelify+Sans) (SIL Open Font License 1.1).
- Движок: [Godot 4.7](https://godotengine.org) (MIT).
- Игра, код и визуал: wafla ([wafladev](https://github.com/wafladev)).

T3KOT — моя первая игра. Отзывы и предложения приветствуются.
