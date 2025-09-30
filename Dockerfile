# Imagem base: Alpine Linux minimal
FROM alpine:latest

# Versão do apache_exporter
ENV APACHE_EXPORTER_VERSION=1.0.10

# Instalação de ferramentas necessárias
RUN apk add --no-cache wget tar

# Diretório de trabalho
WORKDIR /opt/apache_exporter

# Download e extração do apache_exporter
RUN wget https://github.com/Lusitaniae/apache_exporter/releases/download/v${APACHE_EXPORTER_VERSION}/apache_exporter-${APACHE_EXPORTER_VERSION}.linux-amd64.tar.gz \
    && tar -xzf apache_exporter-${APACHE_EXPORTER_VERSION}.linux-amd64.tar.gz \
    && mv apache_exporter-${APACHE_EXPORTER_VERSION}.linux-amd64/apache_exporter . \
    && rm -rf apache_exporter-${APACHE_EXPORTER_VERSION}.linux-amd64*

# Exposição da porta padrão
EXPOSE 9117

# Comando de execução
CMD ["./apache_exporter"]