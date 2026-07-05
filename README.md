# Быстрый запуск

## 1. Запуск сервисов

В корне проекта запустить
```bash
docker compose up -d --build
```

### Сервисы с UI

Airflow - http://localhost:8081

Пользователи
```text
airflow / airflow
```

Фронтенд приложение - http://localhost:3000

Пользователи
```text
prothetic1 / prothetic123 - пользователь с отчетом
prothetic2 / prothetic123 - пользователь с отчетом
user1 / password123 - пользователь, у которого нет прав 
```

## 2. Проверка пустого отчета

Перейти на http://localhost:3000 и авторизоваться:

```text
prothetic1 / prothetic123
```

Нажать `Download Report`.

Дожен скачаться "пустой" отчет

## 3. Запуск Airflow DAG

Открыть Airflow:

```text
http://localhost:8081
```

Авторизоваться:

```text
airflow / airflow
```

Найти DAG `bionicpro_reports_mart` и запустить его

## 4. Проверка отчета с данными

Перейти на http://localhost:3000 как `prothetic1` и нажать `Download Report`.

Должен скачать не пустой отчет с `"user_id": "prothetic1"`


## 5. Проверка прав

```bash
curl -i http://localhost:8000/reports ## 401
```

```bash
curl -s -H "Authorization: Bearer <Access Token prothetic1>" \
  "http://localhost:8000/reports?userId=prothetic1" ## 200
```

```bash
curl -i -H "Authorization: Bearer <Access Token prothetic1>" \
  "http://localhost:8000/reports?userId=prothetic2" ## 403
```

## 6. Проверка авторизации

Авторизоваться как user1

```text
user1 / password123
```

Нажать `Download Report`.

Должны получить 403
