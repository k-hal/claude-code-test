# Claude Code Test - Go + Gin API

Go + Gin フレームワークを使用したシンプルなREST APIプロジェクトです。VS Code Dev Containerで開発環境を構築できます。

## 🚀 Features

- **Go 1.24** + **Gin Framework** によるREST API
- **Dev Container** による開発環境の一貫性
- **GitHub Actions** による自動CI/CD
- ユニットテストとカバレッジレポート
- golangci-lintによるコード品質管理
- セキュリティスキャン（Gosec）

## 📋 Prerequisites

以下のいずれかが必要です：

### Option 1: Dev Container（推奨）
- Docker Desktop
- Visual Studio Code
- Remote - Containers 拡張機能

### Option 2: ローカル開発
- Go 1.24 以上
- Git

## 🛠️ Getting Started

### Dev Container で開発する場合

1. リポジトリをクローン:
   ```bash
   git clone https://github.com/k-hal/claude-code-test.git
   cd claude-code-test
   ```

2. VS Codeで開く:
   ```bash
   code .
   ```

3. VS Codeで "Reopen in Container" を選択

4. アプリケーションを起動:
   ```bash
   make run
   # または
   go run main.go
   ```

5. ブラウザで http://localhost:8080/health にアクセス

### ローカルで開発する場合

1. リポジトリをクローン:
   ```bash
   git clone https://github.com/k-hal/claude-code-test.git
   cd claude-code-test
   ```

2. 依存関係をインストール:
   ```bash
   go mod download
   ```

3. アプリケーションを起動:
   ```bash
   go run main.go
   ```

## 📡 API Endpoints

### Health Check
```bash
GET /health
```

**Response:**
```json
{
  "status": "healthy",
  "message": "Service is running"
}
```

### Get All Users
```bash
GET /api/v1/users
```

**Response:**
```json
{
  "users": [
    {
      "id": "1",
      "name": "Alice",
      "email": "alice@example.com"
    }
  ],
  "count": 1
}
```

### Get User by ID
```bash
GET /api/v1/users/:id
```

**Response:**
```json
{
  "id": "1",
  "name": "Alice",
  "email": "alice@example.com"
}
```

### Create User
```bash
POST /api/v1/users
Content-Type: application/json

{
  "id": "3",
  "name": "Charlie",
  "email": "charlie@example.com"
}
```

**Response:**
```json
{
  "id": "3",
  "name": "Charlie",
  "email": "charlie@example.com"
}
```

## 🧪 Testing

### すべてのテストを実行
```bash
make test
# または
go test -v ./...
```

### カバレッジ付きでテストを実行
```bash
make test-coverage
# または
go test -v -race -coverprofile=coverage.out ./...
go tool cover -html=coverage.out
```

## 🔍 Linting

```bash
make lint
# または
golangci-lint run
```

## 📦 Build

```bash
make build
# または
go build -o bin/app main.go
```

## 🐳 Docker

Dev Container外でDockerイメージをビルド:

```bash
docker build -t claude-code-test .
docker run -p 8080:8080 claude-code-test
```

## 🔧 Development Tools

Makefileで利用可能なコマンド:

- `make run` - アプリケーションを起動
- `make test` - テストを実行
- `make test-coverage` - カバレッジ付きでテストを実行
- `make lint` - Lintを実行
- `make fmt` - コードをフォーマット
- `make build` - バイナリをビルド
- `make clean` - ビルド成果物を削除
- `make help` - 利用可能なコマンドを表示

## 📁 Project Structure

```
.
├── .devcontainer/          # Dev Container設定
│   ├── devcontainer.json
│   └── Dockerfile
├── .github/
│   └── workflows/
│       └── ci.yaml         # GitHub Actions CI/CD
├── .claude/                # Claude Code設定
│   ├── settings.json
│   └── CLAUDE.md
├── main.go                 # メインアプリケーション
├── main_test.go            # ユニットテスト
├── go.mod                  # Go モジュール定義
├── go.sum                  # 依存関係ロックファイル
├── Makefile                # 開発タスク
├── .golangci.yaml          # Lint設定
└── README.md
```

## 🔐 Security

`.claude/settings.json` で以下のファイルへのアクセスが制限されています:

- `.env` ファイル
- `secrets/` ディレクトリ

## 🤝 Contributing

1. このリポジトリをFork
2. Feature ブランチを作成 (`git checkout -b feature/amazing-feature`)
3. 変更をCommit (`git commit -m 'Add some amazing feature'`)
4. ブランチをPush (`git push origin feature/amazing-feature`)
5. Pull Requestを作成

## 📝 License

MIT License

## 🙋 Author

k-hal
