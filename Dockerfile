FROM python:3-slim
RUN pip install flask
WORKDIR /app
COPY sample_app.py /app/
EXPOSE 9999
CMD ["python3", "sample_app.py"]
