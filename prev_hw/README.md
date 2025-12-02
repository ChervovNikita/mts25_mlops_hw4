# MLOps Homework 3: Kafka + ClickHouse

Проект для загрузки данных транзакций из CSV в Kafka и последующей обработки в ClickHouse.

## Структура проекта

```
.
├── train.csv                         # Исходный CSV файл с данными
├── load_to_kafka.py                  # Скрипт для загрузки CSV в Kafka
├── Dockerfile                        # Dockerfile для скрипта загрузки
├── clickhouse_ddl.sql                # DDL для создания таблиц ClickHouse
├── query_max_transaction.sql         # SQL запрос
├── requirements.txt                  # Python зависимости
├── docker-compose.yml                # Docker Compose конфигурация
├── .gitignore                        # Git ignore файл
└── README.md                         # Этот файл
```

## 1. Подготовка данных
Поместите train.csv в корневую директорию проекта

## 2. Запуск всех сервисов
```docker-compose up -d```

## 3. Ожидание готовности Kafka (10-15 секунд)
```bash ./wait_kafka.sh```

## 4. Создание таблиц в ClickHouse
```docker exec -i clickhouse clickhouse-client --user click --password click < clickhouse_ddl.sql```

## 5. Загрузка данных в Kafka
```docker-compose run --rm load_to_kafka```

## 6. Выполнение запроса
```docker exec -i clickhouse clickhouse-client --user click --password click --format=CSV < query_max_transaction.sql > result.csv```


# Оптимизации для ускорения запросов

1. партиции по времени PARTITION BY toYYYYMM(transaction_time)

2. делаю порядок (us_state, amount) чтобы ускорить запрос GROUP BY us_state и MAX(amount)
