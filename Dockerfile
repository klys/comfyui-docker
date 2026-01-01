FROM ubuntu:24.04
RUN apt-get update \
    && apt-get install -y ca-certificates libvulkan1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
#RUN apt install software-properties-common -y
#RUN add-apt-repository ppa:deadsnakes/ppa
RUN apt update -y && apt upgrade -y
RUN apt install python3 python3-pip -y
RUN python3 --version
RUN apt install git -y
RUN git --version
RUN git clone https://github.com/comfyanonymous/ComfyUI
RUN pip install -r ComfyUI/requirements.txt --break-system-packages
EXPOSE 8188
CMD [ "python3", "ComfyUI/main.py", "--listen", "0.0.0.0", "--port", "8188" ]