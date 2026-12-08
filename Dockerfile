FROM ruby:3.4-alpine3.24
LABEL org.opencontainers.image.authors="Bitvai Csaba"

ENV ASCIIDOCTOR_VERSION=2.0.26 \
  ASCIIDOCTOR_PDF_VERSION=2.3.24 \
  ASCIIDOCTOR_DIAGRAM_VERSION=3.2.1 \
  ASCIIDOCTOR_DIAGRAM_DITAAMINI_VERSION=1.0.3 \
  ASCIIDOCTOR_REVEALJS_VERSION=5.2.0 \
  ASCIIDOCTOR_ROUGE_VERSION=0.4.0 \
  ASCIIDOCTOR_LISTS_VERSION=1.1.2 \
  ASCIIDOCTOR_MATHEMATICAL_VERSION=0.3.5 \
  DIAGRAM_PLANTUML_CLASSPATH=/usr/local/bin/plantuml.jar
ENV PLANTUML_VERSION=1.2026.6
ENV PLANTUML_SHA256=89948f14c93756c7a3fb7b69078ff37e8489fd79dd430c582b931e2f65358690

RUN apk add --no-cache \
	bash \
	font-bakoma-ttf \
	git \
	graphviz \
	ruby-bigdecimal \
	ruby-mathematical \
	ttf-liberation \
	ttf-dejavu \
	tzdata \
	unzip \
	which \
	nodejs \
	npm \
	openjdk17-jre \
	pandoc \
 && apk add --no-cache --virtual .rubymake \
	build-base \
	bison \
	cairo-dev \
	cmake \
	flex \
	gdk-pixbuf-dev \
	glib-dev \
	libxml2-dev \
	pango-dev \
	python3 \
	wget \
 && npm install -g wavedrom-cli \
 && CMAKE_POLICY_VERSION_MINIMUM=3.5 gem install --no-document \
    "asciidoctor:${ASCIIDOCTOR_VERSION}" \
    "asciidoctor-diagram:${ASCIIDOCTOR_DIAGRAM_VERSION}" \
    "asciidoctor-diagram-ditaamini:${ASCIIDOCTOR_DIAGRAM_DITAAMINI_VERSION}" \
	"asciidoctor-pdf:${ASCIIDOCTOR_PDF_VERSION}" \
    "asciidoctor-lists:${ASCIIDOCTOR_LISTS_VERSION}" \
    "asciidoctor-mathematical:${ASCIIDOCTOR_MATHEMATICAL_VERSION}" \
    "asciidoctor-revealjs:${ASCIIDOCTOR_REVEALJS_VERSION}" \
    "asciidoctor-rouge:${ASCIIDOCTOR_ROUGE_VERSION}" \
    coderay \
    haml \
    pygments.rb \
    rouge \
    slim \
    thread_safe \
    tilt \
    text-hyphen \
 && wget "https://github.com/plantuml/plantuml/releases/download/v${PLANTUML_VERSION}/plantuml-${PLANTUML_VERSION}.jar" -O /tmp/plantuml.jar \
 && echo "${PLANTUML_SHA256}  /tmp/plantuml.jar" | sha256sum -c - \
 && mv /tmp/plantuml.jar /usr/local/bin/plantuml.jar \
 && apk del -r --no-cache .rubymake \
 && npm cache clean --force

WORKDIR /documents
VOLUME /documents

CMD ["/bin/bash"]
