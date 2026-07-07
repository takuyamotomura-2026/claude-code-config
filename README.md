# claude-code-config

Claude Code のグローバル設定（`~/.claude/`）を複数PCで共有するためのリポジトリ。

Sonnet 5 など上位モデル以外でも「途中で止まらず最後までやり切る」挙動を引き出すことを狙った、行動指示（`CLAUDE.md`）と権限設定（`settings.json`）をまとめている。

## 含まれるもの

| ファイル | 配置先 | 内容 |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | 全プロジェクト共通の行動指示（完了まで進める／確認場面を絞る／検証してから完了とする） |
| `settings.json` | `~/.claude/settings.json` | `defaultMode: acceptEdits`、検証系コマンドのallowlist、`.env`・secrets の読み取りdeny |

## 別のPCへの導入

> 既に `~/.claude/CLAUDE.md` や `~/.claude/settings.json` がある場合は上書きされる。先に中身を確認・バックアップすること。

### Windows (PowerShell)

```powershell
git clone https://github.com/<YOUR_ACCOUNT>/claude-code-config.git
cd claude-code-config
.\install.ps1
```

### macOS / Linux (bash)

```bash
git clone https://github.com/<YOUR_ACCOUNT>/claude-code-config.git
cd claude-code-config
bash install.sh
```

手動でコピーする場合は、2ファイルを `~/.claude/` 直下に置くだけでよい。

## 注意

- `settings.json` の `allow` は最小構成。プロジェクトで許可プロンプトが増えてきたら、そのプロジェクトで `/fewer-permission-prompts` を実行して実使用に基づくルールを追加する。
- 重いタスクでは effort を `xhigh` に上げると粘りが増す（コスト増とのトレードオフのため、セッションごとに調整する）。
- このリポジトリには認証情報・トランスクリプト・メモリなど個人情報は **含めない**。設定2ファイルのみを管理する。
