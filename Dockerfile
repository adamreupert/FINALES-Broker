FROM docker.io/python:3.11-slim

# --- Installing FINALES
COPY . /root/app
WORKDIR /root/app
RUN pip install --no-cache-dir -e .
WORKDIR /root

# --- Starting jupyter notebook server on port 13371 --> Forwarded to 8889 on host
CMD ["jupyter-lab","--ip=0.0.0.0","--no-browser","--allow-root","--port=13371"]