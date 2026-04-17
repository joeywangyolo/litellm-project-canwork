FROM python:3.10-slim

# 安裝最新的 LiteLLM + Proxy + UI
RUN pip install --no-cache-dir "litellm[proxy]==1.35.0" 

WORKDIR /app

EXPOSE 4000

# 修正命令行參數 - 移除 --proxy，使用正確的啟動方式
CMD ["litellm", "--config", "/app/config.yaml", "--port", "4000", "--num_workers", "1"]