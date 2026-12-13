#!/bin/zsh
#
# tlaplus - TLA+ のモデル検査器 TLC をターミナルから呼ぶ
#
# 使い方: tlc Foo.tla（同じフォルダの Foo.cfg を設定として読む）
#
# VS Code の拡張 tlaplus.vscode-ide が同梱する jar を使い、エディタと TLC の版を揃える。
# 拡張は更新のたびにフォルダ名の版が変わるので、呼び出すたびに最新のフォルダを探す。
#

tlc() {
    # n: 数値順、On: 名前の降順、[1]: 先頭（最新版）、N: 無ければ空
    local -a jars=("$HOME"/.vscode/extensions/tlaplus.vscode-ide-*/tools/tla2tools.jar(NnOn[1]))
    if (( ! $#jars )); then
        echo "tlc: TLA+ 拡張がない。code --install-extension tlaplus.vscode-ide で入れる" >&2
        return 1
    fi
    java -XX:+UseParallelGC -cp "${jars[1]}:${jars[1]:h}/CommunityModules-deps.jar" tlc2.TLC "$@"
}
