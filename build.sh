#!/usr/bin/env bash
# Build Stickman Battle from its modules. Vendors static raylib if no system one.
set -euo pipefail
cd "$(dirname "$0")"
MACHIN="${MACHIN:-machin}"
MODS="raylib.src physics.src fighter.src action.src input.src ai.src combat.src render.src game.src"
if pkg-config --exists raylib 2>/dev/null || [ -f /usr/include/raylib.h ]; then
    "$MACHIN" encode $MODS > battle.mfl
else
    RL="raylib-5.0_linux_amd64"; D="vendor/$RL"
    [ -f "$D/lib/libraylib.a" ] || { mkdir -p vendor; curl -fsSL "https://github.com/raysan5/raylib/releases/download/5.0/$RL.tar.gz" | tar xz -C vendor; }
    INC="$PWD/$D/include"; LIB="$PWD/$D/lib"
    "$MACHIN" encode $MODS | sed "s#header \"raylib.h\"#cflags \"-I${INC} -L${LIB}\" header \"raylib.h\"#; s#link \"raylib\"#link \":libraylib.a\"#" > battle.mfl
fi
"$MACHIN" build battle.mfl -o stickman-battle
echo "built ./stickman-battle"
