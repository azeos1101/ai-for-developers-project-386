# Деплой на VPS (шаг 6, #33)

Файлы каталога описывают инфраструктуру; пишет их только агент, а применяет — человек
под своей учёткой на VPS. Данные приложения хранятся в памяти процесса:
перезапуск контейнера **сбрасывает все типы встреч и брони**.

Публичная ссылка после выката: <https://hexlet-ai-386.6411130.xyz>.

## Что должно быть готово на VPS (один раз)

1. Docker + плагин `docker compose` (и пользователь в группе `docker` или `sudo`).
2. Домен `hexlet-ai-386.6411130.xyz`: A-запись указывает на внешний IP VPS.
3. Открытые входящие порты `80/tcp` и `443/tcp` (`443/udp` опционально для HTTP/3) в firewall VPS.

## 1. Образ: собрать или перенести

Вариант А — сборка прямо на VPS (там копия репозитория):

```bash
git clone https://github.com/azeos1101/ai-for-developers-project-386.git
cd ai-for-developers-project-386
docker build -t hexlet-ai-386:latest .
```

Вариант Б — собрать локально и перенести образ (на VPS не нужен исходник и достаточно скопировать `deploy/`):

```bash
docker build -t hexlet-ai-386:latest .
docker save hexlet-ai-386:latest | gzip | ssh ИМЯ_ПОЛЬЗОВАТЕЛЯ@АДРЕС_VPS "gunzip | docker load"
```

## 2. Запуск контейнеров (приложение + Caddy)

```bash
cd deploy
docker compose up -d
docker compose ps             # app станет healthy через ~10–15 с, затем поднимется caddy
docker compose logs -f caddy  # убедиться, что сертификат Let's Encrypt получен
```

Контейнер `app` слушает `0.0.0.0:8080` внутри себя (на хосте опубликован только на loopback `127.0.0.1:8081` для отладки), а контейнер `caddy` принимает трафик на портах `80`/`443`, автоматически получает и продлевает сертификат Let's Encrypt (хранится в volume `caddy_data`), редиректит HTTP → HTTPS и проксирует запросы на `app:8080`. `restart: unless-stopped` возвращает оба контейнера в работу после перезагрузки VPS.

## 3. Проверка развёрнутого сервиса

```bash
curl -fsS https://hexlet-ai-386.6411130.xyz/api/health   # {"status":"ok"}
E2E_BASE_URL=https://hexlet-ai-386.6411130.xyz mise run test:e2e:remote
```

`test:e2e:remote` гоняет браузерный сценарий гостя и владельца по публичной ссылке:
создание типа встречи с уникальным id, запись гостя на свободный слот из календаря,
просмотр брони владельцем на «Предстоящих событиях» и отказ повторной брони (409).
Тест не требует пустого хранилища и безопасен на живом сервисе.

## Обновление версии

```bash
docker build -t hexlet-ai-386:latest .        # или docker save/load, см. п. 1
cd deploy && docker compose up -d             # compose пересоздаст app; сертификат в caddy_data сохранится
```

После обновления хранилище пусто: типы встреч создаются заново — через форму на `/events`
или через `script/setup.rb` (например, `docker exec -i hexlet-ai-386 env PORT=8080 ruby < script/setup.rb`
либо `PORT=8081 mise run setup` через SSH-туннель на `127.0.0.1:8081`).
