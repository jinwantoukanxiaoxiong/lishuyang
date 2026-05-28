FROM ubuntu:20.04

# 避免安装过程中出现交互式提示
ENV DEBIAN_FRONTEND=noninteractive

# 更新源并安装Python 3
RUN apt-get update && apt-get install -y python3 python3-pip && rm -rf /var/lib/apt/lists/*

# 复制依赖文件并安装
COPY requirements.txt .
RUN pip3 install -r requirements.txt

# 复制应用代码
COPY app.py /opt/app.py

# 设置环境变量
ENV FLASK_APP=/opt/app.py

# 启动命令
ENTRYPOINT ["flask", "run", "--host=0.0.0.0"]