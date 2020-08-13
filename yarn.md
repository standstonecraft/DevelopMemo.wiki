# Yarn(npm よりも)

##前提

[Node.js](https://nodejs.org/en/)

## 導入

```sh
# shell
npm install yarn --global
```

プロジェクト(フォルダ)で Yarn を有効にする

```sh
# shell
yarn init
```

## 依存性の最新化

Node.js のバージョンを変えたり久しぶりに改修するときなど

```sh
yarn upgrade --latest
```

## Yarn 自体の更新

> Note: self-update is not available.

[yarn self-update | Yarn](https://classic.yarnpkg.com/en/docs/cli/self-update)

```bat
npm uninstall yarn -g
npm install yarn -g
```

## トラブルシューティング

### `Response code 404` を含むエラーが出た

```sh
# jpeg のimagemin でのエラーがこれで治った
sudo apt-get install libtool automake autoconf nasm
# gifsicle でのエラーがこれで治った
sudo apt-get install dh-autoreconf
```
