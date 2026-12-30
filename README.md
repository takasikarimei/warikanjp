# 割り勘計算JP

合計金額と人数から1人あたりの金額を計算する割り勘アプリです。

## 使い方

合計と人数を入力し、丸め単位（10円・100円など）を選ぶと1人あたりと余りが表示されます。

## 対応範囲

- 単純な均等割りに対応。傾斜配分には対応していません。
- Android 8.0（API 26）以上
- 日本語UI、単一Activity、権限は最小限
- パッケージ: `jp.warikanjp.app`
- バージョン: 0.1.0（versionCode 1）
- minSdk 26 / targetSdk 34

## ダウンロード

[Releases](https://github.com/takasikarimei/warikanjp/releases) からAPKをダウンロードしてインストールしてください。

## 注意

- 実機での動作は未確認です。署名・zipalignの検証は済んでいます。
- インストールは自己責任でお願いします。

## ビルド

Gradle不使用（aapt2 + javac + d8 + zipalign + apksigner）。

```bash
export JAVA_HOME=/path/to/jdk17
export ANDROID_BUILD_TOOLS=/path/to/build-tools/35.0.0
export ANDROID_JAR=/path/to/android-35/android.jar
export KEYSTORE_PASS=$(cat .keystore-pass)
./build.sh
```

## ライセンス

MIT License（LICENSE参照）
