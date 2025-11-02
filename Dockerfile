FROM ghcr.io/beast-masters-addons/packager AS builder

RUN apt-get update && apt-get -y install dos2unix

WORKDIR /addon
# COPY *.lua .

COPY Polyfill.toc .
COPY .git .git
COPY .pkgmeta .pkgmeta
COPY 3rdParty 3rdParty
COPY addon addon
COPY blizzard blizzard
COPY LibStubVersionLimit LibStubVersionLimit
COPY tables tables

# RUN git init && git add .

RUN git clone --branch classic https://github.com/Gethe/wow-ui-source /addon/wow-ui-source
WORKDIR /addon/wow-ui-source
RUN git checkout 3.4.3
COPY wow-ui-source.patch .
RUN patch -i wow-ui-source.patch --strip 1
# RUN rm -R .git

# RUN git clone https://github.com/BigWigsMods/packager.git /packager
WORKDIR /addon
COPY git_add_ui.sh .
RUN chmod +x git_add_ui.sh
RUN dos2unix Polyfill.toc
RUN ./git_add_ui.sh


RUN /home/packager/release.sh -d


FROM scratch
COPY --from=builder /addon/.release /
COPY --from=builder /addon /source