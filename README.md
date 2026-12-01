# 🎮 Roblox Hanoi Simulator

Репозиторий для роблокс-режима **Hanoi Simulator** с исходниками, библиотекой звуков и инструкциями для подключения в различных ИИ-средах.

## 📋 Содержание

- [О проекте](#о-проекте)
- [Структура репозитория](#структура-репозитория)
- [Как подключить в другом ИИ-пространстве](#как-подключить-в-другом-ии-пространстве)
- [Библиотека звуков](#библиотека-звуков)
- [Лицензия](#лицензия)

## 🎯 О проекте

**Hanoi Simulator** — режим для Roblox, реализующий классическую головоломку "Ханойские башни" с возможностью видеомонтажа, кастомизации звуков и интеграции с внешними ИИ-агентами.

## 📁 Структура репозитория

```
roblox-hanoi-simulator/
├── .github/
│   └── workflows/           # CI/CD для Roblox
├── src/                     # Исходный код (Luau)
│   ├── game/
│   ├── ui/
│   └── sounds/
├── sounds/                  # Готовые звуковые файлы (WAV)
│   ├── Clicks_Ticks/
│   ├── UI_Pop/
│   ├── Bell_Chime/
│   ├── Whoosh_Transition/
│   ├── Hit_Impact/
│   └── Riser_Downer/
├── docs/                    # Документация
├── .gitignore
├── LICENSE
└── README.md
```

## 🔗 Как подключить в другом ИИ-пространстве

Чтобы подключить этот репозиторий к другому ИИ-ассистенту,Cursor, Windsurf, Cline или любому другому инструменту:

### 1. Склонируйте репозиторий

```bash
# Через HTTPS
git clone https://github.com/ProWarm/roblox-hanoi-simulator.git

# Через SSH
git clone git@github.com:ProWarm/roblox-hanoi-simulator.git
```

### 2. Добавьте как удалённый репозиторий (если уже есть локальный проект)

```bash
git remote add origin https://github.com/ProWarm/roblox-hanoi-simulator.git
git branch -M main
git push -u origin main
```

### 3. Подключение через GitHub API / токен

Если ваш ИИ-инструмент поддерживает подключение через GitHub Personal Access Token:

1. Перейдите в [Настройки GitHub → Developer settings → Personal access tokens](https://github.com/settings/tokens)
2. Создайте новый токен с правами `repo` (полный доступ к репозиториям)
3. Скопируйте токен и вставьте в настройки вашего ИИ-инструмента
4. Укажите репозиторий: `ProWarm/roblox-hanoi-simulator`

### 4. Подключение через Composio (для агентов)

Если вы используете ИИ-агента с поддержкой Composio:

1. В интерфейсе агента выберите подключение GitHub
2. Пройдите OAuth-авторизацию
3. Укажите `owner: ProWarm`, `repo: roblox-hanoi-simulator`
4. Агент сможет читать файлы, создавать коммиты и пул-реквесты

## 🔊 Библиотека звуков

В папке `/sounds/` собраны сгенерированные звуковые эффекты для видеомонтажа:

| Папка | Назначение |
|-------|------------|
| `Clicks_Ticks/` | Короткие клики и тики для интерфейса |
| `UI_Pop/` | Звуки появления объектов и лайков |
| `Bell_Chime/` | Колокольчики и звуки искрения |
| `Whoosh_Transition/` | Переходы и whoosh-эффекты |
| `Hit_Impact/` | Удары и импакт-звуки |
| `Riser_Downer/` | Подъёмы и сбросы для переходов |

Все файлы в формате **WAV 48 кГц 16-bit** — подходят для любого видеоредактора.

## 🚀 Быстрый старт для разработки

```bash
# Клонирование
cd roblox-hanoi-simulator

# Просмотр файлов
ls -la

# Внесение изменений
git add .
git commit -m "feat: your changes"
git push origin main
```

## 📄 Лицензия

MIT License — свободное использование, модификация и распространение.

---

🔗 **Ссылка на репозиторий:** https://github.com/ProWarm/roblox-hanoi-simulator

👤 **Автор:** Dmitrii Reghentovschii (@ProWarm)