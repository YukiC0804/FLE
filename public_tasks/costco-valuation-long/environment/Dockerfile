FROM python:3.12-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libreoffice-calc libreoffice-writer libreoffice-impress \
      fonts-noto-cjk fonts-dejavu-core fonts-liberation fontconfig \
      poppler-utils ca-certificates curl procps \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* \
 && fc-cache -f

COPY requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt && rm -f /tmp/requirements.txt

COPY ["Costco_Task_Environment/", "/workspace/Costco_Task_Environment/"]
RUN find "/workspace/Costco_Task_Environment" -name .gitkeep -delete \
 && mkdir -p "/workspace/Costco_Task_Environment/08_Workspace" /var/lib/costco-grading \
 && chmod 0777 /var/lib/costco-grading

WORKDIR /workspace
