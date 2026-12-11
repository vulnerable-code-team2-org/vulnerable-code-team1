FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

WORKDIR /app

RUN pip install --no-cache-dir pip==26.2.1 setuptools==83.0.0

COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY vulnerable_examples.py /app/
COPY 41_scan_stream_default.py /app/

RUN useradd --create-home --uid 10001 appuser
USER appuser

CMD ["python3", "-c", "print('Container built successfully. Files present:'); import os; print(os.listdir('/app'))"]
