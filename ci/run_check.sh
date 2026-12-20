set -o pipefail

title="$1"
shift

{
  echo "## ${title}"
  echo
  echo "Команда: \`$*\`"
  echo
  echo '```text'
} >> report.md

"$@" 2>&1 | tee -a report.md
rc="${PIPESTATUS[0]}"

{
  echo '```'
  echo
  echo "Код возврата: ${rc}"
  echo
} >> report.md

exit "${rc}"