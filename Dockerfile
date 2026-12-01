FROM selenium/standalone-chrome:158.0.8127.36-20261123

ENV JAVA_TOOL_OPTIONS="-XX:-UseBASE64Intrinsics"

RUN sudo apt-get update && \
    sudo apt-get install -y openjdk-17-jdk awscli && \
    sudo rm -rf /var/lib/apt/lists/*

COPY . /test
RUN sudo chmod -R a+rwx /test && sudo mv /test/run-tests.sh /run-tests.sh
WORKDIR /test
RUN /test/gradlew -Dorg.gradle.java.home=/usr/lib/jvm/java-17-openjdk-amd64 clean build :acceptance-tests:compileTestJava -x :acceptance-tests:test
WORKDIR /

CMD ["/run-tests.sh"]
