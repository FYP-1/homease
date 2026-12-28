#!/usr/bin/env bash
# Usage: PLANTUML_JAR=/path/to/plantuml.jar bash render-diagrams.sh
set -euo pipefail
JAR="${PLANTUML_JAR:-plantuml.jar}"
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
java -Djava.awt.headless=true -jar "$JAR" -checkonly ./*.puml
java -Djava.awt.headless=true -jar "$JAR" -tsvg ./*.puml
java -Djava.awt.headless=true -jar "$JAR" -tpng ./*.puml
echo "Validated and rendered SVG and PNG exports in $DIR"
