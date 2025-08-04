#!/bin/bash

mvn clean package
[ -f layer.zip ] && rm -v layer.zip
[ -d java ] && rm -rvf java
mkdir -p java/lib
cp layer/target/*.jar java/lib
curl -L -o java/lib/aws-lambda-java-core-1.2.3.jar https://repo1.maven.org/maven2/com/amazonaws/aws-lambda-java-core/1.2.3/aws-lambda-java-core-1.2.3.jar
curl -L -o java/lib/javafaker-1.0.2.jar https://repo1.maven.org/maven2/com/github/javafaker/javafaker/1.0.2/javafaker-1.0.2.jar
curl -L -o java/lib/snakeyaml-1.23.jar https://repo1.maven.org/maven2/org/yaml/snakeyaml/1.23/snakeyaml-1.23.jar
curl -L -o java/lib/commons-lang3-3.12.0.jar https://repo1.maven.org/maven2/org/apache/commons/commons-lang3/3.12.0/commons-lang3-3.12.0.jar
zip -r layer.zip java
echo "layer created"
