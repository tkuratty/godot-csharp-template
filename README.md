# godot-csharp-template

Godot 4.x (.NET / C#) を Windows / headless で開発するためのテンプレート。Claude Code との協調設定込み。

## 使い方

1. GitHub の "Use this template" で新リポジトリを作成
2. ローカルに clone
3. プロジェクト名を反映:

   ```powershell
   ./init.ps1 -Name MyGame
   ```

   - `__PROJECT_NAME__` プレースホルダを一括置換
   - `__PROJECT_NAME__.csproj` をリネーム
   - `dotnet new sln` でソリューション生成
   - `init.ps1` 自身を削除

4. Godot エディタで一度開いて `.godot/` を生成（初回のみ GUI 必要）
5. 以降は headless で開発

## 含まれるもの

- `.claude/settings.json` — Godot/.NET permissions と hooks（`.cs` 編集後の自動ビルド等）
- `CLAUDE.md` — Claude Code 用プロジェクト指示
- `docs/` — state / architecture / commands / conventions の雛形
- `project.godot` — Godot プロジェクト設定（プレースホルダ付き）
- `__PROJECT_NAME__.csproj` — .NET プロジェクト
- `.github/workflows/ci.yml` — PR 時の `dotnet build`
- `.gitignore` — .NET + Godot 4+

## 要件

- Godot 4.x .NET 版（`godot` コマンドが PATH に通っていること）
- .NET SDK 8.0+
- PowerShell 5.1+ / Git
