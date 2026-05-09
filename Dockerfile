
FROM rocker/r-ver:4.5.0

RUN apt-get update && apt-get install -y \
    git-core \
    curl \
    libssl-dev \
    libxml2-dev \
    libcurl4-openssl-dev \
    libz-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY .Rprofile .Rprofile
COPY renv.lock renv.lock
COPY renv/ renv/

RUN R -e "renv::restore(prompt = FALSE)"

COPY . .

EXPOSE 8000

CMD ["Rscript", "index.R"]