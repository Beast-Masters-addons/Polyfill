FROM python:3.13
RUN apt-get update && apt-get -y install curl git subversion zip dos2unix
RUN pip install uv

WORKDIR /app

COPY *.py .
COPY dependencies.yml .
COPY pyproject.toml .
RUN uv sync
RUN wget https://raw.githubusercontent.com/BigWigsMods/packager/master/release.sh
RUN chmod +x release.sh

ENTRYPOINT ["uv", "run" ,"python3", "/app/patch_addon.py"]
