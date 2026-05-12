from python:3.11

WORKDIR /app

COPY . /app

RUN pip install -r requirements.txt

RUN python -m nltk.downloader punkt punkt_tab stopwords

EXPOSE 8501

CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0"]