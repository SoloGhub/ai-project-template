# الكمبيوتر السحابي (Codespaces)

كمبيوتر على GitHub بتفتحه من أي متصفح، متسطب عليه Claude Code وCodex وبلجن Codex. جنب كل معلومة مصدرها: رسمي، ثانوي، استنتاج، أو "اتجرّب" يعني اتشاف شغال هنا.

## تفتحه منين

- **الماك أو أي كمبيوتر:** [github.com/codespaces](https://github.com/codespaces) بحساب GitHub، ودوس على اسمه (اتجرّب من متصفح). أول مرة هيسألك تثق في الفولدر: **Trust Folder & Continue**.
- **الآيفون:** نفس اللينك من Safari. بيفتح، بس الكتابة ضيقة ومفيش تطبيق ليه (ثانوي). الأسهل: سيبه شغال وعليه `claude remote-control`، وكمّل من تطبيق Claude (رسمي، لسه ما اتجرّبش هنا).

## اللوجن، مرة واحدة

في الـ Terminal اللي تحت اكتب:

```bash
bash .devcontainer/login.sh
```

بيدخّلك Codex الأول وبعده Claude. اللوجن محفوظ في `/workspaces/.ai-login`، بره المشروع، فما بيترفعش على GitHub. والمكان ده بيفضل بعد القفل وبعد Rebuild (رسمي، والاتنين اتجرّبوا).

لو Codex رفض الكود: فعّل Device code login من إعدادات الأمان في ChatGPT، وعيد الأمر (رسمي).

## تشتغل إزاي

- `claude` بيفتح Claude Code، و`codex` بيفتح Codex.
- من جوه Claude: `/codex:review` يخلي Codex يراجع الشغل، و`/codex:rescue` يديله مهمة (رسمي).
- الملفات محفوظة على الكمبيوتر نفسه. عشان توصل GitHub قول لـ Claude: "احفظ وارفع".
- `bash .devcontainer/check.sh` يقولك إيه متسطب ومين داخل. و`bash .devcontainer/setup.sh` يحدّث البرامج.

## الحد المجاني

- 120 ساعة معالجة و15 جيجا في الشهر (رسمي). على أصغر جهاز دي 60 ساعة تشغيل (رسمي).
- المساحة: حوالي 4.5 جيجا للـ Codespace الواحد (اتجرّب يوم 30 ديسمبر 2026). بتبان في صفحة Codespaces.
- بيقفل لوحده بعد 30 دقيقة من غير استخدام (رسمي). عشان تقفله بنفسك: صفحة Codespaces، التلات نقط، **Stop codespace**.
- لو فضل مقفول 30 يوم بيتمسح لوحده، إلا لو شلت علامة **Auto-delete codespace** من نفس التلات نقط (رسمي). ارفع شغلك الأول بأول.

## مشروع جديد

أي ريبو معمول من القالب فيه نفس الإعداد: زرار **Code**، تبويب **Codespaces**، **Create codespace**. كل Codespace جديد محتاج لوجن مرة لوحده.

## المصادر

- [الحصة والتكلفة](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)
- [حساب الساعات والمساحة](https://docs.github.com/en/codespaces/troubleshooting/troubleshooting-included-usage)
- [القفل التلقائي](https://docs.github.com/en/codespaces/about-codespaces/understanding-the-codespace-lifecycle)
- [المسح التلقائي](https://docs.github.com/en/codespaces/setting-your-user-preferences/configuring-automatic-deletion-of-your-codespaces)
- [إيه اللي بيفضل بعد Rebuild](https://docs.github.com/en/codespaces/developing-in-a-codespace/rebuilding-the-container-in-a-codespace)
- [Claude Code جوه Codespaces](https://code.claude.com/docs/en/devcontainer)
- [Remote Control](https://code.claude.com/docs/en/remote-control.md)
- [لوجن Codex](https://learn.chatgpt.com/docs/auth)
- [بلجن Codex](https://github.com/openai/codex-plugin-cc)
- الآيفون (ثانوي، من شركة منافسة): [Codespaces على الآيفون](https://cosyra.com/guides/codespaces-on-iphone.html)
