# FROM personal-website-base
# WORKDIR /app
# COPY .DS_Store .DS_Store
# COPY .Renviron .Renviron
# COPY controllers/ controllers/
# COPY data/ data/
# COPY helpers/ helpers/
# COPY index.R index.R
# COPY LICENSE LICENSE
# COPY middleware/ middleware/
# COPY public/ public/
# COPY README.md README.md
# COPY store/ store/
# COPY templates/ templates/
# EXPOSE 8000
# CMD ["Rscript", "index.R"] 
FROM rocker/r-ver:4.5.0

RUN apt-get update && apt-get install -y \
    git-core \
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