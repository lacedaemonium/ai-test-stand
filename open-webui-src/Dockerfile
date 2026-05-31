FROM ghcr.io/open-webui/open-webui:main
# Ставим NumPy от имени root, не меняя дефолтного пользователя самого контейнера
RUN pip install --user --no-cache-dir --force-reinstall "numpy<2.4.0"
