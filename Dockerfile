FROM ghcr.io/toltec-dev/base:v3.1

# The curl libraries in the base image clash with the ones git needs by now.
RUN apt-get update -y \
    && apt-get remove -y libcurl4-gnutls-dev libcurl3-gnutls \
    && apt-get install -y --no-install-recommends bison flex libexpat-dev libpng-dev git gperf automake autoconf libtool

ADD scripts/install_dependencies.sh install_dependencies.sh

RUN ./install_dependencies.sh
