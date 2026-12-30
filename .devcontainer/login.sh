#!/usr/bin/env bash
# اللوجن في خطوة واحدة: Codex الأول، وبعده Claude. اللي داخل قبل كده بيتعدّى.
cd "$(dirname "$0")"

if ! codex login status >/dev/null 2>&1; then
  printf '\n1) Codex: افتح اللينك اللي هيظهر، ادخل بحساب ChatGPT، واكتب الكود.\n\n'
  codex login --device-auth || echo "لوجن Codex ما كملش. شغّل الأمر ده تاني."
fi

if ! claude auth status >/dev/null 2>&1; then
  printf '\n2) Claude: افتح اللينك اللي هيظهر، وافق، وانسخ الكود والصقه هنا.\n\n'
  # من غير BROWSER، عشان ما يفتحش صفحة localhost اللي مش بتشتغل من الكمبيوتر السحابي.
  BROWSER=/bin/true claude auth login || echo "لوجن Claude ما كملش. شغّل الأمر ده تاني."
fi

echo
bash ./check.sh
