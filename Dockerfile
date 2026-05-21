# ===========================================
# Clostino Dockerfile (Starter)
# ===========================================

# ビルドステージ（AlpineはARM64非対応のためDebianベースを使用）
FROM maven:3.9-eclipse-temurin-25 AS build
WORKDIR /app

# 依存関係をキャッシュするため、pom.xmlを先にコピー
COPY pom.xml .
RUN mvn dependency:go-offline -B

# ソースコードをコピーしてビルド
COPY src ./src
RUN mvn clean package -DskipTests

# 実行ステージ（Debianベース = Windows/Mac/Linux でマルチアーキ対応）
FROM eclipse-temurin:25-jre
WORKDIR /app

# ヘルスチェック用（curlは全プラットフォームで利用可能）
RUN apt-get update && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

# アプリケーションJARをコピー
COPY --from=build /app/target/*.jar app.jar

# ポート公開
EXPOSE 8080

# 起動コマンド
ENTRYPOINT ["java", "-jar", "app.jar"]
