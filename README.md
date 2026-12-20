# اكشف بدري عشان تطمن — Early Oral Screening

> ⚠️ **أداة فرز مبدئي (triage) فقط — وليست أداة تشخيص.**
> التشخيص النهائي يكون بالفحص السريري والخزعة والفحص النسيجي (biopsy / histopathology).
> قواعد الفرز في هذه النسخة **مسودة** تحتاج مراجعة لجنة من أخصائيي Oral Medicine / Oral Pathology قبل أي استخدام سريري.

> ⚠️ **This is an initial triage aid only — not a diagnostic tool.**
> Final diagnosis requires clinical examination, biopsy and histopathology.
> The triage rules are a **draft** pending review by Oral Medicine / Oral Pathology specialists before any clinical use.

## ما هي الأداة | What it does
- استمارة منظمة للحالة (الموقع، الحجم، القوام، اللون، المدة، العادات، التاريخ المرضي).
- تصنيف: Benign / Potentially malignant / Suspected malignant.
- أربعة مسارات تحويل: عاجل، خلال أسبوعين، متابعة بعد 14 يوماً، روتيني.
- متابعة نتيجة الخزعة وقياس توافق الفرز مع الوقت.
- عربي/إنجليزي، يعمل بدون إنترنت قوي بعد أول تحميل (PWA).

## الملفات | Files
| File | Purpose |
|---|---|
| `index.html` | التطبيق كله (الشعارات مدمجة بداخله) |
| `manifest.json` | بيانات التثبيت على الموبايل |
| `sw.js` | التشغيل بدون إنترنت |
| `config.js` | إعدادات Supabase (اختياري) |
| `supabase.sql` | جدول الحالات وصلاحيات الأمان |

## التشغيل | Run
- **محلياً:** افتحي `index.html` في Chrome. (الميكروفون والـoffline لا يعملان من ملف محلي.)
- **منشور:** ارفعي على GitHub ثم Vercel (Add New → Project → Deploy). افتحي الرابط في Chrome.

## Supabase (اختياري)
1. أنشئي مشروعاً، وشغّلي `supabase.sql` في SQL Editor.
2. ضعي **Project URL** و**anon public key** في `config.js`.
3. أنشئي حسابات الأطباء من Authentication → Users، وحساب الوزارة بإضافة `{"role":"ministry"}` في app_metadata.
4. **لا تضعي أبداً `service_role` key في أي ملف.** الـanon key مسموح لأن الأمان يعتمد على Row Level Security.

## الخصوصية | Privacy
الاسم وتاريخ الميلاد والحالة المرضية بيانات صحية حساسة. قبل التشغيل بمرضى حقيقيين:
- موافقة المريض المكتوبة، وموافقة لجنة أخلاقيات.
- مراجعة قانونية لقانون حماية البيانات الشخصية المصري ومكان استضافة السيرفر.
- سياسة احتفاظ وحذف مكتوبة.
- لا تصوّري الوجه، ولا ترفعي بيانات حقيقية في GitHub.

Before using with real patients: written consent, ethics approval, legal review of personal-data law and hosting location, and a written retention policy. Never commit real patient data.

## الحالة | Status
نسخة تجريبية للعرض (pilot demo). المحتوى الطبي بحاجة لاعتماد متخصصين.
