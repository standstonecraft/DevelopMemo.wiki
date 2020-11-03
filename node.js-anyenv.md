# Node.js のバージョンを使い分ける

Google の Cloud Functions が常にちょっと前のバージョンを要求してきたりするので。

**下記は Windows で VS Code の WSL を使って UNIX で開発するときのメモ。**

## nodenv の導入

バージョンをプロジェクトごとに自動で切り替えられるやつ。

また入れ直すときに書く。

## Node.js がどんな風に導入されたか調べる

```bash
which npm
```

## PATH を通す

nodenv だとグローバルなモジュールが呼べない。  
`clasp login` とかできない。

```bash
# PATH 通す
echo 'export PATH="$HOME/.nodenv/bin:$PATH"' >> ~/.bashrc
echo 'export PATH=$HOME/.yarn/bin:$PATH' >> ~/.bashrc
# 再読み込み
source ~/.bashrc
```

[Mac 上で anyenv の nodenv で管理している npm で入れたモジュールにパスを通す - Qiita](https://qiita.com/USI/items/20c713ca6b9e5b8b2bea)

※プロファイルの場所を WSL 用に読み替える。→`~/.bashrc`

## バージョン指定する

[nodenv の環境構築 - Qiita](https://qiita.com/282Haniwa/items/a764cf7ef03939e4cbb1)
