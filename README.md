## Starting Requirements
python version = 3.12.10
git

## Terminal Commands
pip install uv
uv init
uv sync (Rememeber to change the python-version to your preferred version)
.venv/Scripts/Activate  (Activating virtual environment)
uv add dbt-core  (All dependencies will be visible in pyproject.toml)
uv add dbt-snowflake  (There's a catch - This will give error as uv says the project name and folder name is same so
change the project folder name and then update same name in pyproject.toml file to run this command)
