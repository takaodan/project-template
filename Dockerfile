# 軽量版（API・CLI・汎用開発用）
FROM ghcr.io/takaodan/dev-base:1.0.0

# フロントエンド開発・ブラウザ検証が必要な場合は上に替えてこちらを使う
# FROM ghcr.io/takaodan/dev-base:1.0.0-browser

WORKDIR /app

# プロジェクト固有のOSパッケージやツールが必要な場合だけここに追加する
# USER root
# RUN apt-get update \
#     && apt-get install --yes --no-install-recommends <package> \
#     && rm -rf /var/lib/apt/lists/*
# USER node
