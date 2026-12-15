# Hash Clash: запуск клиента и бэкенда на новом компьютере

Инструкция составлена по исходникам клиента `D:\tarte\flutter\hash_clash` и бэкенда `D:\tarte\backend\hash_clash`. Основной сценарий — Windows 10/11 x64, PowerShell, локальный PostgreSQL и Flutter-клиент в Chrome. Для другого диска замените пути в командах.

Это инструкция для локальной разработки. Команды установки и развёртывания на чистом компьютере в рамках подготовки документа не выполнялись; особенности конфигурации и необходимые исправления определены по коду.

## 1. Как устроен проект

```text
Flutter-клиент (Chrome / Windows / Android)
    → HTTP http://127.0.0.1:8000/api/v1
FastAPI + SQLAlchemy + asyncpg
    → PostgreSQL 127.0.0.1:5432
      база hash_clash, схема hash_clash

DBeaver → тот же PostgreSQL, для просмотра и выполнения SQL
FastAPI → SMTP-сервер, для подтверждения почты и кодов входа
```

DBeaver — отдельный интерфейс к базе. Он не устанавливает и не заменяет сервер PostgreSQL. После настройки DBeaver можно закрыть: приложению нужен работающий PostgreSQL, а не открытый DBeaver.

### Клиент

| Файл / каталог | Назначение |
| --- | --- |
| `lib/main.dart` | Инициализация темы, Riverpod, логирования и приложения |
| `lib/di/di.dart` | GetIt, Dio и адрес бэкенда |
| `lib/di/hash_clash_di.dart` | Провайдеры состояния приложения |
| `lib/repositories/` | HTTP-запросы авторизации, пользователей, текстов и временных кодов |
| `lib/presentation/auth/` | Регистрация, вход, проверка почты и TOTP |
| `lib/presentation/profile/` | Профиль, почта, настройка TOTP |
| `lib/presentation/home/` | Список текстов, фильтрация, создание и редактирование |
| `lib/models/`, `lib/routing/` | Модели Freezed/JSON и маршруты AutoRoute; есть сгенерированные файлы |
| `pubspec.yaml`, `pubspec.lock` | Зависимости и зафиксированные версии |

Клиент использует Flutter, Riverpod, GetIt, Dio, AutoRoute, Freezed и Talker. В запросах и ответах нужно сохранять контракт существующих моделей; например, регистрация отправляет `login` и `password`.

### Бэкенд

| Файл / каталог | Назначение |
| --- | --- |
| `main.py` | Приложение FastAPI, CORS, статические файлы и подключение маршрутов |
| `api/v1/endpoints/` | Маршруты `/auth`, `/users`, `/texts`, `/temp-codes` |
| `services/` | Авторизация, почта, TOTP, операции с текстами и шифрование |
| `repositories/` | Работа с базой через SQLAlchemy |
| `core/config.py` | Настройки из `.env` |
| `core/models/` | ORM-модели и асинхронный движок БД |
| `db/session.py` | Сессии БД и `search_path` |
| `core/utils/` | Стрибог, RSA, Кузнечик, JWT, почта и TOTP |
| `alembic/` | Миграции БД |
| `assets/`, `html_templates/` | Статические ресурсы и шаблоны писем / страниц |

Пароли обрабатываются собственной реализацией Стрибог-512. Для текстов сервер поддерживает `rsa` и `grasshopper` (Кузнечик), выполняя шифрование перед сохранением. Отдельно устанавливать криптографический сервер не требуется: реализации входят в исходники, для RSA нужен Python-пакет `gmpy2`.

### Локальная база

База данных и схема внутри неё — разные сущности, хотя в этой инструкции обе называются `hash_clash`.

| Таблица в схеме `hash_clash` | Данные |
| --- | --- |
| `users` | Логины, хэши паролей, почта, TOTP и признаки активности / подтверждения |
| `texts` | Тексты пользователя, тип шифрования, дата создания и активность |
| `temp_codes` | Временные коды, назначение, срок действия и признаки использования |
| `alembic_version` | Текущая версия миграций |

`texts.user_id` и `temp_codes.user_id` ссылаются на `users.id`.

## 2. Особенности исходников, которые нужно учесть

1. В `lib/di/di.dart` зашит адрес `http://10.82.75.198:8000/api/v1`. На новом компьютере его нужно заменить.
2. В `core/config.py` адрес по умолчанию — `192.168.0.104`. Настройки `HOST`, `BASE_URL` и `STATIC_URL` нужно явно задать в `.env`. Значения URL вычисляются при объявлении класса и автоматически из нового `HOST` не пересобираются.
3. `requirements.txt` содержит старые закреплённые версии, включая `asyncpg==0.29.0` и `pydantic==2.5.0`. В `pyproject.toml` указан Python `>=3.13` и другой набор версий. Два файла не согласованы.
4. В обоих описаниях зависимостей отсутствует полный набор импортируемых пакетов: как минимум нужны `PyJWT` (`import jwt`) и `gmpy2`.
5. Для воспроизведения набора из `requirements.txt` ниже используется **Python 3.12 x64**, а установка выполняется через `pip -r`, без установки проекта как пакета. Это осознанный обход конфликта с метаданными `pyproject.toml`, а не подтверждение его совместимости с Python 3.12. Для перехода на Python 3.13+ нужно отдельно согласовать и проверить зависимости.
6. `schema.sql` в бэкенде создаёт схему **`cybersecurity_lab`**, тогда как ORM и сессии используют **`hash_clash`**. Для этой инструкции не выполняйте `schema.sql`: таблицы создаются миграциями.
7. Перед миграциями нужно создать схему `hash_clash`, потому что Alembic хранит в ней свою служебную таблицу ещё до выполнения первой миграции.
8. В `alembic/env.py` есть дополнительный `SET search_path` перед началом транзакции Alembic. Ниже приведена поправка, чтобы миграции фиксировались явно.
9. `pubspec.yaml` допускает Dart `^3.8.0`, но текущий `pubspec.lock` требует Dart **`>=3.11.0-0 <4.0.0`**. Ориентируйтесь также на lock-файл. На исходном компьютере установлен Flutter **3.47.7 stable / Dart 3.13.5**; это ориентир версии SDK, а не результат проверки чистой сборки.

Старый `readme.md` бэкенда описывает систему экзаменов, а `bd_config.md` — другие сущности. Для Hash Clash ориентируйтесь на текущий код и эту инструкцию.

## 3. Установить инструменты

Для основного сценария нужны Git, Python 3.12 x64, Flutter, Chrome, PostgreSQL 16 и DBeaver Community. Android Studio и Visual Studio понадобятся только для соответствующих платформ.

### 3.1. Git и Chrome

При наличии Windows Package Manager:

```powershell
winget install --id Git.Git --exact --source winget
winget install --id Google.Chrome --exact --source winget
```

Если `winget` недоступен, используйте официальные установщики [Git for Windows](https://git-scm.com/downloads/win) и [Chrome](https://www.google.com/chrome/). После установки откройте новый PowerShell.

```powershell
git --version
```

### 3.2. Python

Установите Python 3.12 x64. Для обычного Windows-установщика можно использовать [Python 3.12.10](https://www.python.org/downloads/release/python-31210/), где опубликован `Windows installer (64-bit)`. Включите Python Launcher и добавление Python в PATH.

```powershell
py --list
py -3.12 --version
```

Почему именно эта ветка: для закреплённого [asyncpg 0.29.0](https://pypi.org/project/asyncpg/0.29.0/) опубликованы сборки для Python 3.12. Установка старого набора на более новый Python может потребовать сборки расширений из исходников и завершиться ошибкой.

### 3.3. Flutter и Dart

Скачайте Flutter SDK для Windows x64 из [официального архива](https://docs.flutter.dev/install/archive). Для повторения SDK исходного компьютера выберите `3.47.7 stable`; если выбираете другую версию, убедитесь в совместимости с Dart из `pubspec.lock`. Dart уже входит в Flutter SDK.

Пример распаковки скачанного архива; имя файла замените, если оно отличается:

```powershell
New-Item -ItemType Directory -Force -Path C:\src
Expand-Archive -LiteralPath "$env:USERPROFILE\Downloads\flutter_windows_3.47.7-stable.zip" -DestinationPath C:\src
$env:Path = "C:\src\flutter\bin;$env:Path"
flutter --version
dart --version
flutter doctor -v
```

Через настройки Windows «Переменные среды» добавьте `C:\src\flutter\bin` в пользовательский `Path`, чтобы путь сохранился после закрытия терминала. Не устанавливайте SDK в каталог, требующий прав администратора для обычной работы. Подробности — в [инструкции Flutter](https://docs.flutter.dev/install/manual).

Для запуска в Chrome отсутствие Android SDK или Visual Studio в выводе `flutter doctor` не мешает. Проверяйте компоненты выбранной платформы.

### 3.4. PostgreSQL

1. Откройте [официальную страницу PostgreSQL для Windows](https://www.postgresql.org/download/windows/) и перейдите к установщику EDB.
2. Выберите PostgreSQL **16 x64**, актуальный исправляющий выпуск ветки 16.
3. Установите PostgreSQL Server и Command Line Tools. pgAdmin необязателен: в этой инструкции используется DBeaver. Stack Builder и дополнительные расширения для проекта не нужны.
4. Можно оставить каталог `C:\Program Files\PostgreSQL\16` и стандартный каталог данных.
5. Задайте и сохраните пароль администратора БД **`postgres`**.
6. Укажите порт **5432**. Если порт занят другой установкой PostgreSQL, используйте другой свободный порт и замените его во всех следующих настройках.
7. Завершите установку. Служба PostgreSQL должна работать в фоне.

Проверка из PowerShell:

```powershell
$pgBin = 'C:\Program Files\PostgreSQL\16\bin'
& "$pgBin\psql.exe" --version
Get-Service -Name '*postgres*'
Test-NetConnection 127.0.0.1 -Port 5432
& "$pgBin\psql.exe" -h 127.0.0.1 -p 5432 -U postgres -d postgres -W -c 'SELECT version();'
```

Последняя команда запросит пароль `postgres`. Если служба остановлена, найдите её точное имя через `Get-Service` и запустите в PowerShell с правами администратора, например:

```powershell
Start-Service -Name postgresql-x64-16
```

### 3.5. DBeaver Community

Скачайте Windows x64 EXE с [официальной страницы DBeaver Community](https://dbeaver.io/download/), выполните установщик и запустите программу. Выбирайте Community Edition. Пошаговая установка также описана в [документации DBeaver](https://dbeaver.com/docs/dbeaver/Installation/).

При первом подключении DBeaver предложит скачать JDBC-драйвер PostgreSQL: разрешите скачивание. Для этого нужен доступ в интернет.

## 4. Получить исходники

По `git remote` существующих репозиториев адреса следующие:

```powershell
New-Item -ItemType Directory -Force -Path D:\tarte\backend
New-Item -ItemType Directory -Force -Path D:\tarte\flutter
git clone https://github.com/MeTpali/hash_clash_backend.git D:\tarte\backend\hash_clash
git clone https://github.com/MeTpali/hash_clash.git D:\tarte\flutter\hash_clash
```

Если репозитории приватные, потребуется доступ к ним. Если каталоги уже скопированы или клонированы, повторно `git clone` не выполняйте. Для точного переноса текущего состояния учитывайте также незакоммиченные файлы: clone их не переносит.

Не переносите `.venv`, `.dart_tool`, `build`, `android/local.properties`: они зависят от компьютера. Сохраните исходники, клиентские `assets`, бэкендовые `assets` и `html_templates`, миграции и `pubspec.lock`. Файл `.env` создайте заново по разделу 6.

## 5. Создать локальную базу и подключить DBeaver

### 5.1. Создание роли и базы

Откройте административную SQL-сессию:

```powershell
$pgBin = 'C:\Program Files\PostgreSQL\16\bin'
& "$pgBin\psql.exe" -h 127.0.0.1 -p 5432 -U postgres -d postgres -W
```

Внутри `psql` выполните:

```sql
CREATE ROLE hash_clash_app LOGIN;
\password hash_clash_app
CREATE DATABASE hash_clash OWNER hash_clash_app ENCODING 'UTF8' TEMPLATE template0;
\q
```

Команда `\password` дважды запросит новый пароль приложения и не записывает его открытым текстом в SQL-команду. Запомните его: он понадобится для `.env` и DBeaver. Роль и база создаются один раз; сообщение `already exists` при повторном выполнении означает, что нужно проверить существующие настройки.

Подключитесь уже от имени приложения:

```powershell
& "$pgBin\psql.exe" -h 127.0.0.1 -p 5432 -U hash_clash_app -d hash_clash -W
```

Выполните SQL:

```sql
CREATE SCHEMA IF NOT EXISTS hash_clash AUTHORIZATION hash_clash_app;
ALTER ROLE hash_clash_app IN DATABASE hash_clash SET search_path TO hash_clash, public;
SELECT current_database(), current_user;
\q
```

`\password` и `\q` — команды программы `psql`, в SQL-редакторе DBeaver они не работают. Таблицы вручную пока не создавайте.

### 5.2. Подключение DBeaver

Создайте соединение: **Database → New Database Connection → PostgreSQL**.

| Поле | Значение |
| --- | --- |
| Host | `127.0.0.1` |
| Port | `5432` |
| Database | `hash_clash` |
| Username | `hash_clash_app` |
| Password | Пароль, заданный через `\password` |
| SSL / SSH | Для описанной локальной установки не нужны |

Нажмите **Test Connection**, скачайте драйвер при запросе, затем **Finish**. В SQL Editor проверьте:

```sql
SELECT current_database(), current_user;
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'hash_clash';
```

В дереве соединения откройте **Schemas → hash_clash**. После миграций обновите дерево через Refresh / F5; там появятся таблицы. Если схема скрыта, проверьте фильтр схем соединения.

## 6. Настроить Python-окружение и `.env`

Откройте PowerShell в корне бэкенда:

```powershell
Set-Location D:\tarte\backend\hash_clash
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pip install "PyJWT==2.10.1" "gmpy2==2.2.1"
.\.venv\Scripts\python.exe -m pip check
```

Активация окружения необязательна: команды используют его интерпретатор напрямую, поэтому ограничение выполнения `Activate.ps1` не мешает. Не выполняйте параллельно `poetry install` или `pip install .`: это другой набор зависимостей и конфликтующие ограничения Python.

Пакет для `import jwt` называется [PyJWT](https://pypi.org/project/PyJWT/2.10.1/), а для `from gmpy2 import mpz` — [gmpy2](https://pypi.org/project/gmpy2/2.2.1/). Приведённые версии дополняют существующий набор; они не зафиксированы в исходном `requirements.txt`. Полный результат установки можно сохранить после успешной проверки:

```powershell
.\.venv\Scripts\python.exe -m pip freeze | Out-File -Encoding utf8 requirements.local.lock.txt
```

Создайте файл **`D:\tarte\backend\hash_clash\.env`** в UTF-8. Если он уже существует, сначала сохраните его локальную резервную копию и отредактируйте значения. В файле должны быть:

```dotenv
DATABASE_URL=postgresql+asyncpg://hash_clash_app:REPLACE_WITH_URL_ENCODED_DB_PASSWORD@127.0.0.1:5432/hash_clash
DB_ECHO=false

SECRET_KEY=REPLACE_WITH_RANDOM_SECRET
SECRET_ALGORITHM=HS256
TOKEN_EXPIRE_MINUTES=60

SMTP_SERVER=localhost
SMTP_PORT=465
SMTP_USER=local@example.com
SMTP_PASSWORD=REPLACE_WITH_SMTP_PASSWORD

HOST=127.0.0.1
PORT=8000
BASE_URL=http://127.0.0.1:8000/api/v1
STATIC_URL=http://127.0.0.1:8000
```

Замените `REPLACE_WITH_URL_ENCODED_DB_PASSWORD` на пароль роли `hash_clash_app`. Специальные символы в части пароля URL должны быть закодированы, например `@` → `%40`, `#` → `%23`, `%` → `%25`. Драйвер в URL обязателен: **`postgresql+asyncpg://`**, а не обычный `postgresql://` для приложения. Для локальной БД не добавляйте `sslmode=require`.

Сгенерируйте `SECRET_KEY`:

```powershell
.\.venv\Scripts\python.exe -c "import secrets; print(secrets.token_hex(32))"
```

Вставьте результат вместо `REPLACE_WITH_RANDOM_SECRET`. Не копируйте реальные пароли и секреты исходного компьютера в общую документацию. Проверьте `git status` и исключения Git перед коммитом `.env`, `.venv` или резервных копий.

### Почта: минимальная проверка и полный сценарий

Поля `SMTP_*` обязательны при загрузке настроек, даже если почта пока не используется. Приведённый `localhost:465` — заполнитель, а не установленный почтовый сервер. С ним можно запустить API, зарегистрироваться и войти новым пользователем без подтверждённой почты и TOTP. Отправка писем работать не будет.

Для подтверждения почты и получения кодов укажите настоящий SMTP-сервер, логин и пароль приложения почтового провайдера. Код использует **`smtplib.SMTP_SSL`**, поэтому нужны настройки SMTP с прямым TLS, обычно порт `465`. Сервер с одним лишь STARTTLS на `587` или обычный SMTP на `1025` не подходит без изменения `core/utils/email.py`.

Включите автоматическую синхронизацию часов на компьютере и телефоне перед проверкой TOTP. Если ссылка из письма открывается на другом устройстве, `BASE_URL` и `STATIC_URL` должны содержать доступный ему адрес компьютера, а не `127.0.0.1`.

## 7. Создать таблицы через Alembic

### 7.1. Поправка транзакции в `alembic/env.py`

В текущем коде функция `do_run_migrations(connection)` выполняет `SET search_path` до `context.begin_transaction()`. В SQLAlchemy 2 выполнение SQL начинает транзакцию автоматически. Alembic может принять её за внешнюю, и без явного commit изменения откатятся при закрытии соединения. Поведение транзакций описано в [документации SQLAlchemy](https://docs.sqlalchemy.org/en/20/tutorial/dbapi_transactions.html).

Перед запуском миграций откройте **`alembic/env.py`** и именно внутри **`do_run_migrations`** добавьте `connection.commit()` сразу после `SET search_path`:

```python
def do_run_migrations(connection):
    connection.execute(text("SET search_path TO hash_clash, public"))
    connection.commit()
    context.configure(
        connection=connection,
        target_metadata=target_metadata,
        version_table_schema="hash_clash",
        include_schemas=True,
    )

    with context.begin_transaction():
        context.run_migrations()
```

В `run_migrations_online()` уже есть свой `connection.commit()`, но он расположен перед вызовом `do_run_migrations` и не фиксирует повторный `SET` внутри неё. Существующий commit оставьте. Эта правка приведена как шаг настройки; при подготовке документа бэкенд не изменялся.

### 7.2. Применить и проверить миграции

Схема `hash_clash` уже должна существовать после раздела 5. Из корня бэкенда:

```powershell
Set-Location D:\tarte\backend\hash_clash
.\.venv\Scripts\python.exe -m alembic heads
.\.venv\Scripts\python.exe -m alembic upgrade head
.\.venv\Scripts\python.exe -m alembic current
```

Ожидаемая цепочка имеющихся миграций:

```text
001 → c6ba697a11dd → 527b8c2bcc8c (head)
```

Проверьте через DBeaver:

```sql
SELECT version_num FROM hash_clash.alembic_version;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'hash_clash'
ORDER BY table_name;
```

Ожидаются версия `527b8c2bcc8c` и таблицы `alembic_version`, `temp_codes`, `texts`, `users`. Одного сообщения `Running upgrade` в терминале недостаточно: проверьте, что версия и таблицы сохранились после завершения команды.

`alembic.ini` в текущем состоянии получает URL из `.env`; `alembic/env.py` заменяет `postgresql+asyncpg://` на синхронный `postgresql://`. Поэтому установленный через `requirements.txt` драйвер `psycopg2-binary` также нужен. Если в вашем `alembic.ini` появилась активная строка `sqlalchemy.url`, проверьте её: она может перекрывать `.env`.

Не выполняйте поверх миграций `schema.sql`, не создавайте те же таблицы вручную и не используйте `alembic stamp head` для сокрытия ошибки отсутствующих таблиц.

## 8. Запустить и проверить API

В первом терминале:

```powershell
Set-Location D:\tarte\backend\hash_clash
.\.venv\Scripts\python.exe main.py
```

`main.py` читает `HOST` и `PORT` из настроек и запускает Uvicorn с перезагрузкой. Альтернативный запуск с явными аргументами:

```powershell
.\.venv\Scripts\python.exe -m uvicorn main:app --host 127.0.0.1 --port 8000 --reload
```

Выберите одну из двух команд. Запускайте из корня бэкенда: `.env` и каталог `assets` используются относительно рабочего каталога.

Откройте:

- Swagger: <http://127.0.0.1:8000/api/v1/docs>
- ReDoc: <http://127.0.0.1:8000/api/v1/redoc>
- OpenAPI JSON: <http://127.0.0.1:8000/api/v1/openapi.json>

Отдельного health endpoint в `main.py` нет. Ответ `404` на `/` или `/docs` сам по себе не означает поломку сервера.

Во втором терминале проверьте API и базу запросом регистрации:

```powershell
$apiBase = 'http://127.0.0.1:8000/api/v1'
Invoke-RestMethod -Uri "$apiBase/openapi.json"
$demoLogin = 'local_' + (Get-Date -Format 'yyyyMMddHHmmss')
$demoPassword = 'LocalDemo_ChangeMe123!'
$authBody = @{ login = $demoLogin; password = $demoPassword } | ConvertTo-Json
$registration = Invoke-RestMethod -Method Post -Uri "$apiBase/auth/register" -ContentType 'application/json' -Body $authBody
$registration
Invoke-RestMethod -Method Post -Uri "$apiBase/auth/login" -ContentType 'application/json' -Body $authBody
```

Регистрация должна вернуть `user_id` и HTTP `201`, вход — HTTP `200`. Этот тест создаёт обычного демонстрационного пользователя в локальной базе. Уникальный логин позволяет повторять проверку без конфликта имени.

При желании проверьте сохранение и чтение текста без клиента:

```powershell
$textBody = @{ user_id = $registration.user_id; encryption_type = 'grasshopper'; text = 'Local setup test' } | ConvertTo-Json
$createdText = Invoke-RestMethod -Method Post -Uri "$apiBase/texts/" -ContentType 'application/json' -Body $textBody
Invoke-RestMethod -Uri "$apiBase/texts/$($createdText.id)?user_id=$($registration.user_id)"
```

В DBeaver:

```sql
SELECT id, username, user_type, created_at FROM hash_clash.users ORDER BY id DESC;
SELECT id, user_id, encryption_type, created_at, is_active FROM hash_clash.texts ORDER BY id DESC;
```

## 9. Подключить и запустить клиент

### 9.1. Изменить адрес API

В клиенте откройте **`lib/di/di.dart`**, функцию `_setupDio`, и замените:

```dart
baseUrl: 'http://10.82.75.198:8000/api/v1',
```

на адрес, соответствующий устройству:

| Где запущен клиент | `baseUrl` |
| --- | --- |
| Chrome на компьютере с API | `http://127.0.0.1:8000/api/v1` |
| Windows-приложение на компьютере с API | `http://127.0.0.1:8000/api/v1` |
| Стандартный Android Emulator из Android Studio | `http://10.0.2.2:8000/api/v1` |
| Физический телефон / другой компьютер | `http://<IPv4-компьютера-с-API>:8000/api/v1` |

Сохраните суффикс `/api/v1`. Поддержки `--dart-define=API_BASE_URL=...` в текущем коде нет: такой параметр сам по себе зашитый адрес не изменит. После изменения адреса полностью перезапустите клиент, чтобы пересоздался Dio.

### 9.2. Основной сценарий: Chrome

В отдельном терминале, пока API продолжает работать:

```powershell
Set-Location D:\tarte\flutter\hash_clash
flutter config --enable-web
flutter pub get
flutter devices
flutter run -d chrome --web-hostname 127.0.0.1 --web-port 5173
```

Сохраняйте имеющийся `pubspec.lock`; `flutter pub upgrade` для первого запуска не требуется. Если сгенерированные модели или маршруты отсутствуют либо изменились их исходники, выполните:

```powershell
dart run build_runner build --delete-conflicting-outputs
```

Эта команда пересоздаёт производные `.g.dart`, `.freezed.dart` и маршруты. Не редактируйте такие файлы вручную. При уже согласованных закоммиченных файлах генерация для каждого запуска не нужна.

На сервере уже разрешены CORS-запросы со всех origin, поэтому для описанного локального web-запуска отдельный reverse proxy не нужен.

### 9.3. Проверка через интерфейс

1. Зарегистрируйте нового пользователя или войдите демонстрационным логином из раздела 8.
2. Откройте профиль и убедитесь, что данные загружаются.
3. Создайте короткий текст с Кузнечиком, затем отдельный текст с RSA.
4. Проверьте список, фильтры, открытие, редактирование и удаление текста.
5. Убедитесь через DBeaver, что записи относятся к нужному `user_id` в `hash_clash.texts`.
6. Если настроен SMTP, добавьте почту и пройдите подтверждение; отдельно проверьте настройку и вход с TOTP.

Первые пять пунктов можно проверять без работающей почты для пользователя без подтверждённой почты и TOTP.

## 10. Дополнительные платформы

### Windows desktop

Установите Visual Studio с workload **Desktop development with C++**, включая MSVC, CMake и Windows SDK. VS Code не заменяет эти средства сборки. См. [подготовку Windows toolchain для Flutter](https://docs.flutter.dev/platform-integration/windows/setup).

```powershell
Set-Location D:\tarte\flutter\hash_clash
flutter config --enable-windows-desktop
flutter doctor -v
flutter pub get
flutter run -d windows
```

Адрес API при работе на том же ПК — `http://127.0.0.1:8000/api/v1`.

### Android

Установите Android Studio, Android SDK, Platform Tools, Command-line Tools и создайте эмулятор через Device Manager. В проекте зафиксированы AGP `8.7.3`, Kotlin `2.1.0`, Gradle `8.12` и NDK `27.0.12077973`; `compileSdk` берётся из Flutter SDK. Установите нужный NDK через SDK Manager, если Gradle не сможет получить его автоматически. Для запуска Gradle нужен совместимый JDK, как минимум Java 17 для AGP 8.x; заданный в `build.gradle.kts` Java target 11 не является версией JDK для запуска Gradle. См. [настройку Android для Flutter](https://docs.flutter.dev/platform-integration/android/setup).

```powershell
flutter doctor --android-licenses
flutter doctor -v
flutter emulators
flutter devices
flutter run -d <device-id>
```

`<device-id>` замените реальным идентификатором из `flutter devices`. Для стандартного Android Emulator укажите в клиенте `10.0.2.2`, для физического устройства — LAN-адрес компьютера. `127.0.0.1` на телефоне указывает на сам телефон.

Для физического устройства запустите API с прослушиванием сетевых интерфейсов:

```powershell
Set-Location D:\tarte\backend\hash_clash
.\.venv\Scripts\python.exe -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload
ipconfig
```

Телефон и компьютер должны находиться в одной доступной сети. В `.env` задайте `BASE_URL` и `STATIC_URL` с IPv4 компьютера, если используете ссылки из писем. `0.0.0.0` — адрес прослушивания сервера, его не нужно вписывать в клиент.

Если доступ блокирует Windows Firewall, в PowerShell с правами администратора можно разрешить порт API только для частной локальной сети:

```powershell
New-NetFirewallRule -DisplayName 'Hash Clash local API' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 8000 -Profile Private -RemoteAddress LocalSubnet
```

PostgreSQL при этом остаётся локальным: телефону не нужен доступ к порту 5432.

При ошибке Android `Cleartext HTTP traffic not permitted` разрешите локальный HTTP в debug-конфигурации: в `android/app/src/debug/AndroidManifest.xml` добавьте внутрь `<manifest>` элемент `<application android:usesCleartextTraffic="true" />`. Debug-манифест уже содержит разрешение INTERNET. В основном манифесте INTERNET сейчас отсутствует; перед отдельной release-сборкой с сетью потребуется добавить `<uses-permission android:name="android.permission.INTERNET" />` непосредственно внутрь `<manifest>` и настроить HTTPS либо отдельную политику сети.

В `MainActivity.kt` уже объявлен `package com.metpali.hash_clash`, совпадающий с Android namespace. Расположение файла в каталоге `com/example/hash_clash` само по себе не требует изменения для запуска.

Запуск iOS требует macOS и Xcode; с Windows этот сценарий не выполняется.

## 11. Обычный запуск после первоначальной настройки

Убедитесь, что служба PostgreSQL работает. DBeaver открывайте по необходимости.

Терминал 1 — API:

```powershell
Set-Location D:\tarte\backend\hash_clash
.\.venv\Scripts\python.exe main.py
```

Терминал 2 — клиент:

```powershell
Set-Location D:\tarte\flutter\hash_clash
flutter run -d chrome --web-hostname 127.0.0.1 --web-port 5173
```

Для остановки каждого процесса нажмите `Ctrl+C` в соответствующем терминале. Повторно устанавливать зависимости и создавать базу не нужно. После изменения зависимостей используйте `pip install -r requirements.txt` / `flutter pub get`, после получения новых миграций — `python -m alembic upgrade head` из виртуального окружения.

## 12. Частые ошибки

| Ошибка / симптом | Что проверить |
| --- | --- |
| `py -3.12` не находит интерпретатор | Установлен ли Python 3.12 и Launcher; вывод `py --list` |
| Ошибка сборки `asyncpg` / `pydantic-core` | Для набора `requirements.txt` используйте Python 3.12 x64 и новое `.venv`, а не окружение от Python 3.13+ |
| `No module named jwt` | Установите `PyJWT` в `.venv`, а не одноимённый пакет `jwt` |
| `No module named gmpy2` | Установите `gmpy2==2.2.1` в то же окружение |
| Pydantic сообщает `Field required` | `.env` лежит в корне бэкенда, заполнены все обязательные настройки, запуск идёт из этого каталога |
| `Directory 'assets' does not exist` | Правильный рабочий каталог и наличие бэкендового `assets` |
| `connection refused` / `WinError 10061` к 5432 | Служба PostgreSQL, адрес, порт и `Test-NetConnection` |
| `password authentication failed` | Пароль роли `hash_clash_app`; правильное URL-кодирование пароля в `.env` |
| `database ... does not exist` | База создана именно в том экземпляре PostgreSQL и на том порту, который указан в `.env` |
| `schema hash_clash does not exist` / ошибка создания `alembic_version` | Выполнен ли `CREATE SCHEMA` до запуска Alembic |
| `relation hash_clash.users does not exist` | Миграции применены и зафиксированы; схема `cybersecurity_lab` из `schema.sql` не заменяет `hash_clash` |
| Alembic пишет `Running upgrade`, но `current` пустой | Добавлен ли commit после SET внутри `do_run_migrations`; проверьте таблицы после завершения процесса |
| Flutter сообщает о несовместимом Dart SDK | Сверьте `flutter --version`, `dart --version`, `pubspec.yaml` и более строгое ограничение в `pubspec.lock` |
| Нет `.g.dart`, `.freezed.dart`, `app_router.gr.dart` | `flutter pub get`, затем `dart run build_runner build --delete-conflicting-outputs` |
| Клиент получает timeout / connection error | Адрес в `lib/di/di.dart`, API работает, выбран правильный адрес для устройства, выполнен полный перезапуск клиента |
| Swagger открывается, а регистрация падает | Swagger не проверяет подключение к БД; смотрите серверный traceback, миграции, роль и схему |
| `404` на `/docs` | Правильный путь — `/api/v1/docs` |
| Письма не приходят | Заполнители SMTP заменены, используется SMTP_SSL, правильные учётные данные и доступ к серверу |
| TOTP не проходит | Часы устройств, правильный секрет и актуальный код |
| Порт 8000 или 5173 занят | Освободите порт либо согласованно поменяйте настройки / аргументы запуска |

При сетевой ошибке web-клиента посмотрите вкладку Network в DevTools Chrome и серверный терминал: фактический URL запроса помогает отличить неверный адрес от ошибки API.

## 13. Если нужно перенести существующие данные

Чистая установка создаёт пустую базу. Для переноса данных используйте `pg_dump` / `pg_restore`, а не копирование каталога данных PostgreSQL. Команды ниже предполагают одинаковую ветку PostgreSQL 16 и новую пустую базу назначения; для восстановления используйте утилиты не старше версии, создавшей архив.

На исходном компьютере подставьте реальные адрес, роль и имя базы:

```powershell
$pgBin = 'C:\Program Files\PostgreSQL\16\bin'
& "$pgBin\pg_dump.exe" -h 127.0.0.1 -p 5432 -U hash_clash_app -d hash_clash -W --format=custom --no-owner --no-acl --file .\hash_clash.dump
```

На новом компьютере создайте роль и базу по разделу 5.1, затем восстановите архив **до** ручного создания схемы и выполнения миграций:

```powershell
$pgBin = 'C:\Program Files\PostgreSQL\16\bin'
& "$pgBin\pg_restore.exe" -h 127.0.0.1 -p 5432 -U hash_clash_app -d hash_clash -W --no-owner --no-acl --exit-on-error .\hash_clash.dump
```

Этот вариант заменяет создание таблиц на пустой базе. Не восстанавливайте архив поверх уже заполненных таблиц. После восстановления проверьте `alembic current`, состав схемы и соответствие миграций исходникам. Архив содержит данные пользователей и должен храниться как приватный файл.

## 14. Признаки успешного запуска

- PostgreSQL работает на локальном порту 5432.
- DBeaver подключается ролью `hash_clash_app` к базе `hash_clash`.
- В схеме `hash_clash` есть три таблицы приложения и `alembic_version` с версией `527b8c2bcc8c` для разобранного состояния исходников.
- Swagger доступен по `/api/v1/docs`, регистрация и вход проходят.
- Flutter-клиент обращается к доступному API и сохраняет / читает тексты.
- Если настроен SMTP, проходят подтверждение почты и получение кодов; TOTP проверен отдельно.
