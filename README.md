# <project-name>

`dev-base` 共通イメージを利用する新規プロジェクト用テンプレートです。  
GitHub の「Use this template」から新しいリポジトリを作成して使います。

## 新規プロジェクト開始手順

1. このテンプレートから新しいリポジトリを作成する
2. 母艦へ clone する
3. 必要に応じて `compose.override.yaml.example` を `compose.override.yaml` にコピーし、母艦の共有マウントを有効化する
4. 必要に応じて `.env.example` を `.env` にコピーする
5. フロントエンド開発・Playwright 検証を使う場合は `Dockerfile` の `FROM` を `:1.0.0-browser` に切り替える
6. VS Code でフォルダを開き、`Reopen in Container` を実行する
7. `AGENTS.md` と `README.md` の `<project-name>` などを実プロジェクトの内容に更新する
8. アプリの検証スクリプトが整ったら `.github/workflows/ci.yml` の `checks` ジョブを有効化する

## ベースイメージの切替

- 軽量版（API・CLI・汎用）: `ghcr.io/takaodan/dev-base:1.0.0`
- ブラウザ検証版（フロント・Playwright）: `ghcr.io/takaodan/dev-base:1.0.0-browser`

更新時は `Dockerfile` のタグを上げ、Dev Container を再ビルドします。
