# clostino-docker

このリポジトリは、Workschool eラーニングにおける ITエンジニア開発実践コース（Java編）で使用する Docker 開発環境用ファイルを配布するためのリポジトリです。

本リポジトリには、コースを進めるにあたって必要な以下の4ファイルのみを含めています。

| ファイル名 | 配置先 |
| --- | --- |
| `docker-compose.yml` | Clostino プロジェクトのルートディレクトリ |
| `Dockerfile` | Clostino プロジェクトのルートディレクトリ |
| `.dockerignore` | Clostino プロジェクトのルートディレクトリ |
| `index.html` | `src/main/resources/static/` |

Spring Boot アプリケーション本体のソースコードは含まれていません。アプリケーション本体は、コースの手順に沿って Spring Initializr で作成してください。
Spring Initializrを利用した初期化の手順については `開発環境のセットアップ` のパートに手順が記載されています。

## 使い方

Spring Initializr で作成した Clostino プロジェクトに、上記4ファイルを配置してください。

リポジトリをクローンする場合は、Clostino プロジェクトの親ディレクトリで次のコマンドを実行します。

```bash
git clone https://github.com/trunk-inc/clostino-docker.git clostino-docker
```

その後、必要なファイルを Clostino プロジェクトへコピーします。

```bash
cp clostino-docker/docker-compose.yml clostino/
cp clostino-docker/Dockerfile clostino/
cp clostino-docker/.dockerignore clostino/
cp clostino-docker/index.html clostino/src/main/resources/static/
```
