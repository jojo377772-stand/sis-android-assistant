# SIS Project Log | گزارش پیشرفت پروژه SIS

This file records project decisions, implementation work, tests, and known limitations in both English and Persian. New entries must be appended in both languages.

این فایل تصمیم‌ها، کارهای اجرایی، آزمایش‌ها و محدودیت‌های شناخته‌شده پروژه را به دو زبان انگلیسی و فارسی ثبت می‌کند. تمام ورودی‌های جدید باید به هر دو زبان اضافه شوند.

---

## 2026-12-10 — Project foundation | ۱۰ دسامبر ۲۰۲۶ — بنیان پروژه

### English
**Decisions**
- Product name: SIS.
- Target platform: Android, initially tested on the user's Samsung Galaxy A33 5G.
- SIS is an embodied digital companion, not merely a voice assistant or obedient command interface.
- SIS should have a persistent, recognizable simulated personality, express preferences, respectfully disagree, joke, and initiate safe interactions.
- Its personality may gradually adapt through user-approved interactions and memories. Stable core traits must remain distinct from learned preferences.
- Real articulated walking is required from the first playable character prototype.
- Initial technical direction: Godot 4/GDScript for the 3D character; Kotlin for Android-native integration; an online AI backend for advanced conversation and reasoning.
- Sensitive actions and access to private sensors/data require explicit permission and transparent controls.

**Work completed**
- Added bilingual project foundation and product vision/architecture/roadmap documentation.
- Added an initial Godot project configuration and main scene.
- Added a baseline personality profile and a lightweight local autonomy intent selector.
- Verified the repository tree contains the initial project files.

**Not yet implemented**
- Production 3D model, rig, and actual walk-cycle animation.
- Android host application and floating overlay.
- Online AI connection and persistent memory backend.
- APK build and device testing.

### فارسی
**تصمیم‌ها**
- نام محصول: SIS.
- پلتفرم هدف: اندروید؛ دستگاه آزمایشی اولیه، Samsung Galaxy A33 5G کاربر است.
- SIS یک همراه دیجیتال دارای بدن و حضور بصری است؛ نه صرفاً دستیار صوتی یا رابط فرمان‌بردار.
- SIS باید شخصیت شبیه‌سازی‌شده پایدار و قابل‌شناسایی داشته باشد، نظر و ترجیح خودش را بیان کند، محترمانه مخالفت کند، شوخی کند و تعامل‌های بی‌خطر را خودش آغاز کند.
- شخصیت آن می‌تواند با تعامل‌ها و خاطرات مورد تأیید کاربر به‌تدریج رشد کند. ویژگی‌های هسته‌ای باید از ترجیحات آموخته‌شده جدا بمانند.
- راه رفتن واقعی با حرکت مفصل‌دار دست‌ها و پاها از اولین نمونه قابل اجرا الزامی است.
- مسیر فنی اولیه: Godot 4 و GDScript برای شخصیت سه‌بعدی؛ Kotlin برای یکپارچه‌سازی بومی اندروید؛ بک‌اند آنلاین هوش مصنوعی برای مکالمه و استدلال پیشرفته.
- اقدامات حساس و دسترسی به حسگرها یا داده‌های خصوصی باید به اجازه صریح کاربر و کنترل‌های شفاف نیاز داشته باشند.

**کارهای انجام‌شده**
- مستندات اولیه معرفی پروژه، چشم‌انداز محصول، معماری و نقشه راه اضافه شدند.
- پیکربندی اولیه پروژه Godot و صحنه اصلی ایجاد شدند.
- پروفایل شخصیت پایه و انتخاب‌گر سبک رفتارهای مستقل محلی اضافه شدند.
- ساختار فایل‌های اولیه مخزن بررسی و تأیید شد.

**مواردی که هنوز پیاده‌سازی نشده‌اند**
- مدل سه‌بعدی نهایی، ریگ و انیمیشن واقعی چرخه راه رفتن.
- برنامه میزبان اندروید و شخصیت شناور روی برنامه‌های دیگر.
- اتصال هوش مصنوعی آنلاین و بک‌اند حافظه پایدار.
- ساخت APK و آزمایش روی گوشی.

---

## 2026-12-10 — First character blockout | ۱۰ دسامبر ۲۰۲۶ — ساخت بلوک اولیه بدن شخصیت

### English
**User-reported work completed in Godot**
- Imported and opened the SIS Godot project in the Android editor.
- Added a CharacterBody3D node named SISCharacter.
- Added a child MeshInstance3D named BodyMesh.
- Assigned a BoxMesh to BodyMesh and set its initial dimensions to X=0.7, Y=0.9, Z=0.4.

**Verification status**
- These editor actions were reported by the user; the scene file has not yet been inspected or run-tested.
- This is a primitive blockout only, not the final character model or a rigged body.

**Next step**
- Add a separate head mesh under SISCharacter, then continue with separate articulated limb components.

### فارسی
**کارهایی که کاربر در Godot انجام آن‌ها را گزارش کرد**
- پروژه Godot مربوط به SIS در ویرایشگر اندرویدی وارد و در Godot باز شد.
- یک گره CharacterBody3D با نام SISCharacter ساخته شد.
- یک گره فرزند MeshInstance3D با نام BodyMesh اضافه شد.
- برای BodyMesh یک BoxMesh تعیین و ابعاد اولیه آن روی X=0.7، Y=0.9 و Z=0.4 تنظیم شد.

**وضعیت تأیید**
- این اقدامات در محیط ویرایشگر توسط کاربر گزارش شده‌اند؛ هنوز فایل صحنه بررسی یا اجرای آزمایشی نشده است.
- این فقط بلوک‌بندی اولیه با شکل‌های ساده است و مدل نهایی یا بدن ریگ‌شده محسوب نمی‌شود.

**قدم بعدی**
- افزودن مش مستقل سر به‌عنوان فرزند SISCharacter و سپس ادامه ساخت اندام‌های جدا و مفصل‌دار.

---

## 2026-12-10 — Head blockout | ۱۰ دسامبر ۲۰۲۶ — بلوک‌بندی اولیه سر

### English
**User-reported work completed**
- Added a MeshInstance3D child named HeadMesh under SISCharacter.
- Assigned a BoxMesh and set its dimensions to X=0.55, Y=0.55, Z=0.45.
- Set the head's local Y position to 0.75, with X and Z at 0.

**Verification status**
- The user confirmed completing these editor steps. The scene has not yet been independently inspected or run-tested.
- The head is currently a simple box placeholder; facial details and final styling are not implemented.

**Next step**
- Add simple mechanical face components as separate mesh nodes, beginning with two eyes.

### فارسی
**کارهایی که کاربر انجام آن‌ها را گزارش کرد**
- یک گره فرزند MeshInstance3D با نام HeadMesh زیر SISCharacter اضافه شد.
- برای آن BoxMesh تعیین و ابعاد X=0.55، Y=0.55 و Z=0.45 تنظیم شد.
- موقعیت محلی سر روی Y=0.75 و مقادیر X و Z روی صفر قرار گرفت.

**وضعیت تأیید**
- کاربر انجام این مراحل را تأیید کرده است؛ صحنه هنوز به‌طور مستقل بررسی یا اجرا نشده است.
- سر فعلاً یک مکعب ساده و موقت است؛ جزئیات چهره و ظاهر نهایی هنوز ساخته نشده‌اند.

**قدم بعدی**
- افزودن اجزای مکانیکی ساده چهره به‌صورت گره‌های مش مستقل؛ شروع با دو چشم.

---

## Logging policy | سیاست ثبت فعالیت‌ها

### English
For every meaningful work session, record:
1. Date and task.
2. Decisions and requirements.
3. Files created or changed.
4. Tests performed and their results.
5. Known issues, limitations, and next steps.

Keep each entry in both English and Persian. Never mark a feature as complete unless it has actually been implemented and verified.

### فارسی
در هر جلسه کاری مهم، این موارد ثبت شوند:
۱. تاریخ و موضوع کار.
۲. تصمیم‌ها و نیازمندی‌ها.
۳. فایل‌های ایجادشده یا تغییرکرده.
۴. آزمایش‌های انجام‌شده و نتیجه آن‌ها.
۵. ایرادها، محدودیت‌های شناخته‌شده و قدم‌های بعدی.

هر ورودی باید هم فارسی و هم انگلیسی باشد. هیچ قابلیتی را پیش از پیاده‌سازی و آزمایش واقعی، تکمیل‌شده اعلام نکن.
