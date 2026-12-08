# アプリ実行手順（Python・Mac 版）

Python アプリの生成から動作確認までの手順です。データベースは、Python に組み込まれている SQLite を使います。

## 起動方法

1. **プログラム用資材をアップロード** する
2. **Claude でプログラミング** する
3. Claude が、作成したプログラムを **zip で圧縮** する
4. ダウンロード後、**~/fellowsapp に解凍** する(`~/fellowsapp` はホームフォルダの fellowsapp。環境構築で作成済みのフォルダ。同名のファイルは上書きする。myappdb.sqlite3 は zip に入っていないので消えない)
   - Finder で zip をダブルクリックすると、zip と同じ場所に `myapp_Python` のようなサブフォルダができてしまうため、**ターミナルの `unzip` で解凍**します
   - Safari の設定によっては、ダウンロード時に zip が自動で展開されます。その場合は、Safari の［設定］→［一般］→「ダウンロード後、"安全な"ファイルを開く」のチェックを外してから、もう一度ダウンロードしてください

   ```
   mv ~/Downloads/myapp_Python.zip ~/fellowsapp/
   cd ~/fellowsapp
   unzip -o myapp_Python.zip
   ```

   - `~/fellowsapp` の直下に manage.py があること(`ls` で確認)。`~/fellowsapp/myapp_Python/manage.py` のようなサブフォルダになっていないことを確認する
   - ダウンロードしたファイル名が `myapp_Python (1).zip` などになっている場合は、`mv` のファイル名をその名前に読み替える(名前にスペースを含む場合は、`mv ~/Downloads/"myapp_Python (1).zip" ~/fellowsapp/myapp_Python.zip` のように、ファイル名を `"` で囲む)
   - 「"ターミナル"(VS Code のターミナルでは "Code")から"ダウンロード"フォルダ内のファイルにアクセスしようとしています」と表示されたら、［許可］を押す。`Operation not permitted` と出て `mv` できないときは、［システム設定］→［プライバシーとセキュリティ］→［ファイルとフォルダ］で、ターミナル(または Visual Studio Code)の「ダウンロード」フォルダを ON にしてから、もう一度実行する

### 参考: ターミナルについて

Mac では、VS Code のターミナル(メニューの［ターミナル］→［新しいターミナル］)も、Mac の「ターミナル」アプリも、標準で **zsh** です。本書のコマンドはどちらでもそのまま使えます。

| やりたいこと | コマンド |
|---|---|
| ファイルの中身を表示 | `cat ファイル名` |
| フォルダを移動 | `cd ~/fellowsapp` |
| フォルダの中身を表示 | `ls` |
| venv を有効化 | `source venv/bin/activate` |
| ファイルに書き出す | `> file`(そのまま使える。文字コードは UTF-8) |

> **注意**: Mac では `python` ではなく **`python3`** と入力します(`python` は「command not found」になります)。venv を有効化したあとは、`python` / `pip` も使えますが、本書では `python3` で統一しています。
>
> venv が有効になると、行の先頭に `(venv)` と表示されます。表示されていないときは、まだ有効になっていません(`deactivate` も使えません)。

### 1. 仮想環境の作成

ターミナルを起動し、`~/fellowsapp`(manage.py があるフォルダ)に移動します。

```
cd ~/fellowsapp
```

- 初回のみ: 仮想環境を作成する

  ```
  python3 -m venv venv
  ```

- 毎回実施: 仮想環境を有効化する(行の先頭に `(venv)` と出れば成功)

  ```
  source venv/bin/activate
  ```

- 作業終了時に実施: 仮想環境を終了(無効化)する

  ```
  deactivate
  ```

### 2. インストール

```
pip install -r requirements.txt
```

### 3. データベース(SQLite)のファイルの確認

`~/fellowsapp` に **myappdb.sqlite3** があることを確認します(環境構築の `setup.sh` が配置しています)。

```
~/fellowsapp/
  manage.py
  myappdb.sqlite3   ← 環境構築で配置済み(Claude の zip には含まれない)
  config/
  app/
  venv/
  ...
```

- テーブルと初期データは、このファイルの中に入っています。環境変数の設定や migrate は不要です。
- ファイルが無いまま起動すると、Django が空のデータベースを新しく作ってしまい、ログイン時に `no such table` というエラーになります。その場合は、起動を止め(control + C)、できた空の myappdb.sqlite3 を削除して、このフォルダ(`⑥生成アプリ動作検証方法`)の `myappdb.sqlite3` を `~/fellowsapp` にコピーしてください(環境構築の `setup.sh` をもう一度実行しても、DB が無ければ配置されます)。
- データを初期状態に戻したいときは、このフォルダ(`⑥生成アプリ動作検証方法`)の `myappdb.sqlite3` を `~/fellowsapp` に上書きコピーします。
- 講義のあと環境を消したいときは、`~/fellowsapp` フォルダを削除します(アプリ、venv、データベースがまとめて消えます)。

### 4. Django 製の内蔵 Web サーバーを起動

```
python3 manage.py runserver
```

(止めるときは control + C)

### 5. URL へアクセス

- http://127.0.0.1:8000/

| 項目 | 値 |
|---|---|
| ユーザ名 | `user@example.com` |
| パスワード | `1234` |
