FROM tomcat:8.5-jdk8

# Instala os webapps "manager" e "host-manager" (copiados dos exemplos padrão)
RUN cp -r /usr/local/tomcat/webapps.dist/manager /usr/local/tomcat/webapps/ && \
    cp -r /usr/local/tomcat/webapps.dist/host-manager /usr/local/tomcat/webapps/

# Copia o arquivo de configuração de usuários (para login no manager)
COPY tomcat-users.xml /usr/local/tomcat/conf/


# Substitui o context.xml do manager para permitir acesso remoto
COPY manager-context.xml /usr/local/tomcat/webapps/manager/META-INF/context.xml

# Garante timezone correto
ENV TZ=America/Sao_Paulo

EXPOSE 8080
