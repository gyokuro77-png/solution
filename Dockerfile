FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/instance /app/uploads

ENV PORT=5000
EXPOSE 5000

# instance(DB)とuploads(写真)を永続化したい場合は、
# この2つのディレクトリに対してホスティング先のボリューム/永続ディスクを割り当ててください。
CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:5000", "app:app"]
