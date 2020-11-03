# VS Code で Google Apps Script 書いてみたい

WSL で Node と Yarn 入れるところまでは [[node.js-anyenv]] に記載。

```bash
# インストール
yarn global add @google/clasp
yarn add @types/google-apps-script
clasp login
```

`clasp create --rootDir` はソースを src に置いて clasp.json と分離しつつプロジェクトを作れるコマンドだけどうまく行かないので、後で自分で動かして json をいじる

```bash
mkdir GmailMiniTools
cd GmailMiniTools
clasp create --rootDir ./src GmailMiniTools
```

```json
{
  "scriptId": "~~~~~~~~~",
  "rootDir": "./src"
}
```

```bash
# 一度Webで開かないとファイルが生成されないらしい
clasp open
```

```bash
# ダウンロード
clasp pull
# アップロード
clasp push
```
