# Устанавливаем модуль venv (если не установлен)
sudo apt update && sudo apt install -y python3-venv

# Создаем директорию проекта и переходим в нее
mkdir ~/airflow_project && cd ~/airflow_project

# Создаем и активируем виртуальное окружение
python3 -m venv .venv
source .venv/bin/activate

# Обновляем pip внутри окружения
pip install --upgrade pip


# Указываем домашнюю директорию для файлов и настроек Airflow (по умолчанию ~/airflow)
export AIRFLOW_HOME=~/airflow_project/airflow

# Задаем версию Airflow и автоматически определяем версию Python
AIRFLOW_VERSION=3.4.1
PYTHON_VERSION="$(python -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')"
CONSTRAINT_URL="https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${PYTHON_VERSION}.txt"

# Устанавливаем Airflow
pip install "apache-airflow==${AIRFLOW_VERSION}" --constraint "${CONSTRAINT_URL}"


airflow standalone
