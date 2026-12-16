#!/usr/bin/env bash
set -e

W="$RUNNER_TEMP/work"
OUT="$GITHUB_WORKSPACE/out"
mkdir -p "$W" "$OUT"
cd "$W"

cat > "$W/nojavadoc.init.gradle" <<'EOF'
allprojects {
  tasks.configureEach { t ->
    if (t.name in ['prepareJavadocLinks', 'generateOfflineLinks', 'javadoc']) {
      t.enabled = false
    }
  }
}
EOF

GR="./gradlew --no-daemon --stacktrace -I $W/nojavadoc.init.gradle -Dorg.gradle.java.installations.fromEnv=JAVA_HOME_17_X64,JAVA_HOME_21_X64,JAVA_HOME_25_X64"
