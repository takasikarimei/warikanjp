# 割り勘計算JP

割り勘の金額を計算するシンプルなAndroidアプリです。

- パッケージ: `jp.warikanjp.app`
- バージョン: 0.1.0（versionCode 1）
- minSdk 26 / targetSdk 34
- 日本語UI、単一Activity、権限は最小限

## ビルド

Gradle不使用（aapt2 + javac + d8 + zipalign + apksigner）。

```bash
export JAVA_HOME=/path/to/jdk17
export ANDROID_BUILD_TOOLS=/path/to/build-tools/35.0.0
export ANDROID_JAR=/path/to/android-35/android.jar
export KEYSTORE_PASS=$(cat .keystore-pass)
./build.sh
```

※実機での動作は未確認です。
