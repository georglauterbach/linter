FROM docker.io/ubuntu@sha256:29ac5e68db830ab61b7d77c1ffdb78c73f0631de88a5d77bf4399868f64f38dd

WORKDIR /tmp

ARG VCS_VERSION=edge
ARG VSC_REVISION=unknown

ENV VCS_VERSION=${VCS_VERSION}
ENV VSC_REVISION=${VSC_REVISION}

# https://snyk.io/de/blog/how-and-when-to-use-docker-labels-oci-container-annotations/
LABEL org.opencontainers.image.title="linter"
LABEL org.opencontainers.image.description="A container image composed of common linters"
LABEL org.opencontainers.image.source="https://github.com/georglauterbach/linter"
LABEL org.opencontainers.image.revision="${VSC_REVISION}"
LABEL org.opencontainers.image.base.digest="29ac5e68db830ab61b7d77c1ffdb78c73f0631de88a5d77bf4399868f64f38dd"
LABEL org.opencontainers.image.base.name="docker.io/ubuntu:26.10"
LABEL org.opencontainers.image.version="${VCS_VERSION}"

ENV VERSION_ACTIONLINT=1.7.12
ENV VERSION_EDITORCONFIG_CHECKER=4.0.2
ENV VERSION_HADOLINT=2.15.1
ENV VERSION_SHELLCHECK=0.12.0
ENV VERSION_YAMLLINT=1.38.0-1
ENV VERSION_ZIZMOR=1.33.1

# hadolint ignore=DL3008
RUN apt-get -qq update \
    && apt-get -qq -o=Dpkg::Use-Pty=0 install --no-install-recommends ca-certificates wget \
    && wget --quiet -O- \
        "https://github.com/rhysd/actionlint/releases/download/v${VERSION_ACTIONLINT}/actionlint_${VERSION_ACTIONLINT}_linux_$(dpkg --print-architecture).tar.gz" \
        | tar zx -C /usr/local/bin actionlint \
    && wget --quiet -O- \
        "https://github.com/editorconfig-checker/editorconfig-checker/releases/download/v${VERSION_EDITORCONFIG_CHECKER}/editorconfig-checker-linux-$(dpkg --print-architecture).tar.gz" \
        | tar zx -C /usr/local/bin editorconfig-checker \
    && wget --quiet -O /usr/local/bin/hadolint \
        "https://github.com/hadolint/hadolint/releases/download/v${VERSION_HADOLINT}/hadolint-linux-$(uname -m)" \
    && wget --quiet -O- \
        "https://github.com/koalaman/shellcheck/releases/download/v${VERSION_SHELLCHECK}/shellcheck-v${VERSION_SHELLCHECK}.linux.$(uname -m).tar.gz" \
        | tar zx --strip-components 1 -C /usr/local/bin "shellcheck-v${VERSION_SHELLCHECK}/shellcheck" \
    && apt-get -qq -o=Dpkg::Use-Pty=0 install --no-install-recommends yamllint=${VERSION_YAMLLINT} \
    && wget --quiet -O- \
        "https://github.com/zizmorcore/zizmor/releases/download/v${VERSION_ZIZMOR}/zizmor-$(uname -m)-unknown-linux-gnu.tar.gz" \
        | tar zx -C /usr/local/bin zizmor \
    && chmod +x /usr/local/bin/* \
    && apt-get -qq autoremove --purge ca-certificates wget \
    && rm -rf /var/cache/apt/archives /var/lib/apt/lists

COPY libbash       /etc/linters/libbash
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY configuration /etc/linters/configuration

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
