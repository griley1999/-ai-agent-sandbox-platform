FROM python:3.12-alpine

RUN addgroup -S agentgroup && adduser -S agentuser -G agentgroup

WORKDIR /sandbox
COPY requirements.txt .
RUN pip install --no-cache-dir --no-warn-script-location -r requirements.txt

COPY --chown=agentuser:agentgroup agent.py .

USER agentuser

EXPOSE 8080
CMD ["python", "agent.py"]
