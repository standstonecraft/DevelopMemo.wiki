# .NET コンソールアプリ開発 with VS Code

## ソフトウェア導入

前提：chocolatey 導入済み(そうでない場合は`dotnet-console-develop-choco.config`で必要なソフトを確認して全手順自分でやってください)

```powershell
# PowerShell(管理者権限で起動)
# 不要なソフトはコメントアウトするか消してから実行
cinst dotnet-console-develop-choco.config --log-file=installResult.txt -y

```

## 拡張導入

VS Code の GUI でも導入可能だが数が多いので一括で導入する

VS Code の初期設定を済ませておくこと [[vscode]]

```powershell
# PowerShell
# 日本語化
code code --install-extension 'ms-ceintl.vscode-language-pack-ja'
# .NET Core 開発ツール・デバッグ支援
code code --install-extension 'ms-dotnettools.csharp'
# C# using オートコンプリート
code code --install-extension 'fudge.auto-using'
# C# コメントドキュメンテーション
code code --install-extension 'k--kato.docomment'
# SQL Server クライント
code code --install-extension 'ms-mssql.mssql'
# SQL 整形
code code --install-extension 'adpyke.vscode-sql-formatter'
# XML 整形
code --install-extension 'dotjoshjohnson.xml'
# JSON ソート
code --install-extension 'richie5um2.vscode-sort-json'
# カッコを色分けして見やすくする
code code --install-extension 'coenraads.bracket-pair-colorizer'
# ファイルをデフォルトアプリで開く
code --install-extension 'sandcastle.vscode-open'
# SVN (入れる場合)
code --install-extension 'johnstoncode.svn-scm'
# PowerShell 統合(任意)
code --install-extension 'ms-vscode.powershell'

```

使い方は [[vscode]]

editorconfig を Omnisharp に実行させる場合は、`%USERPROFILE%\.omnisharp`
に下記のファイルを配置する。またここで Omnisharp 用の設定も記述する。

omnisharp.json

```json
{
  "$desc": ["設定項目はこちらを参照", "https://github.com/OmniSharp/omnisharp-roslyn/wiki/Configuration-Options"],
  "RoslynExtensionsOptions": {
    "enableAnalyzersSupport": true
  },
  "FormattingOptions": {
    "enableEditorConfigSupport": true,
    "OrganizeImports": true
  }
}

```

また、 `settings.json` にも設定の追加が必要。

```json
{
  "omnisharp.enableEditorConfigSupport": true,
  "omnisharp.enableRoslynAnalyzers": true,
}
```

## プロジェクト作成

### .NET Core

```powershell
# PowerShell
$ProjectName = "SomethingCoolName"
dotnet new console -n "${ProjectName}" -o src
dotnet new xunit -o test -n "${ProjectName}.Test"
cd test
dotnet add reference ../src/"${ProjectName}.csproj"
cd ..

```

### .NET Framework

.NET Framework でも開発可能。その場合は`--target-framework-override`オプションを使用する。

下記 `net47` は .NET Framework 4.7 の場合。
バージョンの表記方法は [Target frameworks in SDK-style projects - .NET | Microsoft Docs](https://docs.microsoft.com/en-us/dotnet/standard/frameworks) で確認のこと

```powershell
# PowerShell
$ProjectName = "SomethingCoolName"
dotnet new console --target-framework-override net47 -n "${ProjectName}" -o src
dotnet new xunit --target-framework-override net47 -o test -n "${ProjectName}.Test"
cd test
dotnet add reference ../src/"${ProjectName}.csproj"
cd ..

```

## ライセンス管理

ライブラリのライセンスを一括出力する方法

```powershell
# PowerShell
dotnet tool install --global dotnet-project-licenses
```

出力方法

```powershell
# PowerShell
dotnet-project-licenses -i .
```

[visual studio 2010 - How to generate model from database using Dapper? - Stack Overflow](https://stackoverflow.com/questions/11056141/how-to-generate-model-from-database-using-dapper)
