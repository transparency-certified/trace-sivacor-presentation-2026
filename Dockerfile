# Build environment for the decks: R + Quarto (from rocker/verse) plus the
# project's R packages. Packages come from the project's own lists, nothing
# is listed here: renv.lock (renv::restore) and global-libraries.R.
# Build with ./build-docker.sh; the image name and tag live in .myconfig.sh.
FROM rocker/verse:4.4.2

# Keep the package library outside the project folder, which is mounted over
# /home/rstudio/workspace at run time. No renv cache: its symlinks would
# point into root's home. Binary packages from Posit Package Manager.
ENV RENV_PATHS_LIBRARY=/opt/renv/library \
    RENV_CONFIG_CACHE_ENABLED=FALSE \
    RENV_CONFIG_REPOS_OVERRIDE=https://p3m.dev/cran/__linux__/noble/latest

WORKDIR /tmp/project
COPY renv.lock .Rprofile global-libraries.R ./
COPY renv/activate.R renv/settings.json renv/
RUN Rscript -e 'renv::restore(prompt = FALSE)' \
 && Rscript global-libraries.R \
 && chown -R rstudio:rstudio /opt/renv \
 && rm -rf /tmp/project

WORKDIR /home/rstudio
