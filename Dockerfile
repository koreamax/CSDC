FROM tomcat:9-jdk11-temurin

# MySQL 8용 JDBC 드라이버를 톰캣 lib에 포함
# (로컬에 JAR 파일이 있어야 함; 인터넷 다운 금지 환경 대비)
COPY web_based/webapps/src/basic/WEB-INF/lib/mysql-connector-java-8.0.29.jar /usr/local/tomcat/lib/

# 톰캣 기본 webapps 전부 비우고, src 디렉터리 생성
RUN rm -rf /usr/local/tomcat/webapps/* && \
    mkdir -p /usr/local/tomcat/webapps/src

# webapps/src/ 디렉터리만 복사 (중복 방지)
COPY web_based/webapps/src/ /usr/local/tomcat/webapps/src/

# Java 소스 파일 컴파일 (모든 패키지)
WORKDIR /usr/local/tomcat/webapps/src/ROOT/WEB-INF/classes
RUN javac -cp "/usr/local/tomcat/lib/*" -d . ./user/*.java && \
    javac -d . ./bbs/*.java && \
    javac -cp "/usr/local/tomcat/lib/*" -d . ./filebackup/*.java && \
    javac -cp "/usr/local/tomcat/lib/*" -d . ./filetransfer/*.java && \
    javac -cp "/usr/local/tomcat/lib/*" -d . ./admin/*.java && \
    javac -cp "/usr/local/tomcat/lib/*" -d . ./payment/*.java && \
    javac -cp "/usr/local/tomcat/lib/*" -d . ./member/*.java && \
    find . -name "*.java" -exec javac -cp "/usr/local/tomcat/lib/*" -d . {} \;

# basic 디렉터리의 Java 파일들도 컴파일
WORKDIR /usr/local/tomcat/webapps/src/basic/WEB-INF/classes
RUN javac -cp "/usr/local/tomcat/lib/*" -d . ./member/*.java && \
    find . -name "*.java" -exec javac -cp "/usr/local/tomcat/lib/*" -d . {} \;

# 톰캣 설정 파일 복사 (server.xml 등)
COPY web_based/conf/ /usr/local/tomcat/conf/

EXPOSE 8080

CMD ["catalina.sh", "run"]
