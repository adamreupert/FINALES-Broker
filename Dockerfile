FROM docker.io/python:3.11-slim

# --- Installing FINALES
COPY . /root/app
WORKDIR /root/app
RUN pip install --no-cache-dir -e .
WORKDIR /root

# --- For when developing in the container
#RUN mkdir -p /root/.ssh
#RUN echo 'Host github.com' > /root/.ssh/config
#RUN echo '  HostName github.com' >> /root/.ssh/config
#RUN echo '  IdentityFile ~/data/ssh_keys/github_key' >> /root/.ssh/config

# ---
CMD ["jupyter-lab","--ip=0.0.0.0","--no-browser","--allow-root"]
