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

---

## 2026-12-10 — Procedural character prototype | ۱۰ دسامبر ۲۰۲۶ — نمونه اولیه شخصیت رویه‌ای

### English
**Implementation**
- Added Scripts/Character/sis_character.gd, which creates a robot blockout from separate runtime mesh nodes: torso, head, face panel, illuminated eyes, neck, shoulders, upper/lower arms, hands, thighs, shins, knees, and feet.
- Added a simple in-place limb swing preview so arm and leg parts visibly articulate.
- Updated Scenes/main.tscn to attach the character script and add a camera and directional light.
- This code-based prototype is intended to replace repetitive manual node creation and provide a foundation for later rigging and final art.

**Limitations and verification**
- Files have been committed to GitHub, but have not yet been imported and run in the user's Godot editor.
- The current motion is a basic walk-in-place preview, not locomotion across the environment and not a finished animation system.
- The user's manually added editor nodes may exist only in the local project; the updated repository scene is now the authoritative version for the next project refresh.

**Next step**
- Refresh the project from the updated repository, run the main scene, and report any parser/runtime errors or visual issues before expanding the model.

### فارسی
**پیاده‌سازی**
- فایل Scripts/Character/sis_character.gd اضافه شد. این اسکریپت بلوک‌بندی ربات را با مش‌های جداگانه در زمان اجرا می‌سازد: تنه، سر، پنل چهره، چشم‌های نورانی، گردن، شانه‌ها، بازوهای بالا و پایین، دست‌ها، ران‌ها، ساق‌ها، زانوها و پاها.
- یک حرکت نمایشی ساده درجا اضافه شد تا مفصل‌های دست و پا قابل مشاهده باشند.
- فایل Scenes/main.tscn به‌روزرسانی شد تا اسکریپت شخصیت، دوربین و نور جهت‌دار را در صحنه اصلی قرار دهد.
- هدف این نمونه کدنویسی‌شده، جایگزین‌کردن ساخت دستی و تکراری گره‌ها و فراهم‌کردن پایه‌ای برای ریگ و طراحی نهایی است.

**محدودیت‌ها و وضعیت آزمایش**
- فایل‌ها در GitHub ثبت شده‌اند، اما هنوز در Godot گوشی کاربر وارد و اجرا نشده‌اند.
- حرکت فعلی فقط نمایش ساده راه‌رفتن درجا است؛ حرکت جابه‌جایی در محیط و سامانه انیمیشن نهایی هنوز پیاده‌سازی نشده‌اند.
- ممکن است گره‌هایی که کاربر دستی در ویرایشگر ساخته، فقط در نسخه محلی باشند؛ برای به‌روزرسانی بعدی، صحنه موجود در مخزن نسخه مرجع خواهد بود.

**قدم بعدی**
- پروژه از مخزن به‌روزرسانی و صحنه اصلی اجرا شود؛ سپس خطاهای احتمالی یا ایرادهای ظاهری گزارش شوند تا پیش از توسعه بیشتر اصلاح شوند.


---

## 2026-12-10 — Autonomy script parser compatibility adjustment | ۱۰ دسامبر ۲۰۲۶ — اصلاح ترتیب تعریف enum در اسکریپت رفتار مستقل

### English
**Change made**
- Reordered the Intent enum so it is declared before the intent_selected signal that references it in Godot_Project/Scripts/Autonomy/autonomous_brain.gd.
- No behavior-selection weights or intent logic were intentionally changed.

**Verification status**
- The updated source was committed to GitHub.
- The screenshot from the Android editor showed a parser error and an unsaved local script marker (*). The updated repository file has not yet been re-imported or run in the device editor, so this adjustment is not yet confirmed as a fix.

**Next step**
- Refresh the local project from the latest repository version and run it again. If the parser error remains, capture the updated error panel and inspect the exact local file contents.

### فارسی
**تغییر انجام‌شده**
- تعریف enum با نام Intent در فایل Godot_Project/Scripts/Autonomy/autonomous_brain.gd به قبل از سیگنال intent_selected منتقل شد تا نوع مورد استفاده پیش از ارجاع تعریف شده باشد.
- وزن‌های انتخاب رفتار و منطق انتخاب قصدها عمداً تغییر نکردند.

**وضعیت تأیید**
- نسخه اصلاح‌شده در GitHub ثبت شد.
- تصویر ویرایشگر اندروید خطای Parser و علامت تغییرات ذخیره‌نشده (*) را نشان می‌داد. فایل جدید مخزن هنوز دوباره وارد یا در ویرایشگر گوشی اجرا نشده است؛ بنابراین این اصلاح هنوز به‌عنوان راه‌حل قطعی تأیید نشده است.

**قدم بعدی**
- پروژه محلی با آخرین نسخه مخزن به‌روزرسانی و دوباره اجرا شود. اگر خطا باقی ماند، از پنل خطای جدید عکس گرفته شود و محتوای دقیق فایل محلی بررسی شود.


---

## 2026-12-10 — Playable character and autonomy integration pass | ۱۰ دسامبر ۲۰۲۶ — مرحله یکپارچه‌سازی شخصیت و رفتارهای اولیه

### English
**Implementation committed**
- Reworked `Godot_Project/Scripts/Character/sis_character.gd` into a procedural robot character with separate torso, head, shoulder, elbow, hip, and knee pivots.
- Added local animation states for idle, wandering-in-place, looking around, playful arm gesture, and a basic sit pose.
- Reworked `Godot_Project/Scripts/Autonomy/autonomous_brain.gd` to emit StringName intents, avoiding a custom enum type in the signal signature.
- Added `Godot_Project/Scripts/Autonomy/sis_controller.gd` to connect autonomy decisions to character animation.
- Updated `Godot_Project/Scenes/main.tscn` with the character, controller, camera, light, and a simple floor stage.
- Removed an unresolved environment resource reference from the scene before committing the corrected scene.

**Verification and limitations**
- Changes are committed to the GitHub repository.
- No Godot runtime is available in this development environment, so parser validation, visual inspection, frame-rate testing, and Android device testing have not been performed.
- The current character remains a procedural blockout made from primitive meshes. The motion is local animation; wandering does not yet translate the character through the world.
- This is an implementation milestone, not a complete SIS product. Online AI, persistent memory, speech, Android-native overlay/service, permission flows, and APK packaging remain future work.

**Next steps**
- Import the latest repository snapshot into Godot and run the main scene.
- Fix any engine-version or parser issues reported by Godot before adding more systems.
- Continue toward authored 3D art, true locomotion/navigation, voice interaction, online AI, memory, and Android integration.

### فارسی
**پیاده‌سازی ثبت‌شده**
- فایل `Godot_Project/Scripts/Character/sis_character.gd` بازنویسی شد تا شخصیت رباتی رویه‌ای با محورهای جداگانه تنه، سر، شانه، آرنج، لگن و زانو بسازد.
- حالت‌های انیمیشن محلی برای حالت عادی، قدم‌زدن نمایشی درجا، نگاه‌کردن به اطراف، حرکت نمایشی دست و حالت ساده نشستن اضافه شدند.
- فایل `Godot_Project/Scripts/Autonomy/autonomous_brain.gd` بازنویسی شد تا قصدهای رفتاری را با نوع StringName ارسال کند و از ارجاع به نوع enum سفارشی در امضای سیگنال پرهیز شود.
- فایل `Godot_Project/Scripts/Autonomy/sis_controller.gd` اضافه شد تا تصمیم‌های موتور رفتار را به انیمیشن شخصیت متصل کند.
- فایل `Godot_Project/Scenes/main.tscn` با شخصیت، کنترل‌کننده، دوربین، نور و کف ساده صحنه به‌روزرسانی شد.
- ارجاع به منبع محیطی تعریف‌نشده از صحنه حذف شد تا فایل صحنه به منبع ناموجود وابسته نباشد.

**وضعیت آزمایش و محدودیت‌ها**
- تغییرات در مخزن GitHub ثبت شده‌اند.
- در محیط توسعه فعلی موتور Godot در دسترس نیست؛ بنابراین اعتبارسنجی Parser، بررسی بصری، آزمایش نرخ فریم و آزمایش روی گوشی انجام نشده‌اند.
- شخصیت فعلی همچنان یک بلوک‌بندی رویه‌ای با مش‌های هندسی ساده است. حرکت‌ها انیمیشن محلی‌اند و حالت قدم‌زدن هنوز شخصیت را در محیط جابه‌جا نمی‌کند.
- این یک مرحله پیاده‌سازی است، نه محصول کامل SIS. هوش مصنوعی آنلاین، حافظه پایدار، گفتار، سرویس و پنجره شناور بومی اندروید، جریان مجوزها و بسته‌بندی APK هنوز باقی مانده‌اند.

**قدم‌های بعدی**
- آخرین نسخه مخزن در Godot وارد و صحنه اصلی اجرا شود.
- هر خطای Parser یا ناسازگاری نسخه موتور پیش از افزودن سامانه‌های بعدی برطرف شود.
- توسعه به سمت طراحی هنری سه‌بعدی، حرکت واقعی و مسیریابی، تعامل صوتی، هوش مصنوعی آنلاین، حافظه و یکپارچه‌سازی اندروید ادامه یابد.


### Follow-up | تکمیل اتصال پروفایل شخصیت

**English**
- Connected the autonomy selector's curiosity and playfulness weights to the existing SISPersonalityProfile resource. If no profile is assigned in the editor, the selector creates the baseline profile at runtime.
- This source change is committed but remains untested in Godot.

**فارسی**
- وزن‌های کنجکاوی و بازیگوشی در انتخاب‌گر رفتار به منبع SISPersonalityProfile متصل شدند. اگر در ویرایشگر پروفایلی تعیین نشده باشد، انتخاب‌گر هنگام اجرا پروفایل پایه را می‌سازد.
- این تغییر در مخزن ثبت شده، اما هنوز در Godot آزمایش نشده است.


---

## 2026-12-10 — Physics-based autonomous wandering | ۱۰ دسامبر ۲۰۲۶ — حرکت مستقل مبتنی بر فیزیک

### English
**Implementation committed**
- Added a physics-step movement loop to `sis_character.gd`.
- When the autonomy intent is WANDER, the character now chooses changing horizontal directions, turns toward its travel direction, and moves at a restrained speed.
- Added soft bounds around the small stage so autonomous wandering turns back rather than walking indefinitely away.
- Added a capsule collision shape to the character and a static box collision shape under the visual floor so CharacterBody3D has a physical stage to walk on.

**Verification status**
- Changes are committed to GitHub.
- Godot parser/runtime execution and device testing have not been run in this environment. Collision alignment, movement feel, and performance remain to be verified in the Android editor.

**Next**
- Run the scene on device and correct any parser, collision, camera framing, or animation issues found.
- Then continue with interaction, memory persistence, voice, and online AI layers.

### فارسی
**پیاده‌سازی ثبت‌شده**
- حلقه حرکت در گام فیزیک به فایل `sis_character.gd` اضافه شد.
- وقتی قصد رفتاری WANDER فعال باشد، شخصیت جهت افقی خود را به‌صورت متغیر انتخاب می‌کند، به سمت مسیر حرکت می‌چرخد و با سرعت کنترل‌شده جابه‌جا می‌شود.
- برای صحنه کوچک، محدوده حرکتی نرم اضافه شد تا شخصیت به‌جای دورشدن نامحدود، مسیرش را برگرداند.
- برای شخصیت یک کپسول برخورد و زیر کف نمایشی یک برخورد جعبه‌ای ثابت اضافه شد تا CharacterBody3D سطح فیزیکی مناسبی برای حرکت داشته باشد.

**وضعیت آزمایش**
- تغییرات در GitHub ثبت شده‌اند.
- اجرای Parser و Runtime در Godot و آزمایش روی گوشی در این محیط انجام نشده است. هم‌ترازی برخوردها، حس حرکت و کارایی باید در ویرایشگر اندروید بررسی شوند.

**قدم بعدی**
- صحنه روی گوشی اجرا شود و هر ایراد Parser، برخورد، قاب‌بندی دوربین یا انیمیشن اصلاح شود.
- سپس لایه‌های تعامل، ذخیره‌سازی حافظه، صدا و هوش مصنوعی آنلاین توسعه یابند.


---

## 2026-12-10 — Local memory foundation | ۱۰ دسامبر ۲۰۲۶ — زیرساخت حافظه محلی

### English
**Implementation committed**
- Added `Godot_Project/Scripts/Memory/sis_memory_store.gd`, a local JSON-backed memory service stored at `user://sis_memory.json`.
- Added bounded recent-event storage (up to 40 entries) and a small preference dictionary (up to 50 keys).
- Added read, write, reload, and clear-memory methods.
- Added basic input validation and blocked sensitive-looking key names/categories (including credentials, health, financial, political, religious, and sexual categories).
- Connected the memory service to `sis_controller.gd`; it is created when the controller enters the scene tree.
- The service does not automatically record conversations or upload data. Other systems must deliberately call its write methods.

**Verification and limitations**
- Source files were committed to GitHub.
- No Godot parser/runtime or Android device test was available during this implementation. GDScript syntax, JSON persistence across app restarts, and file-access behavior still require device verification.
- This is a local storage foundation, not yet a complete conversational memory or learning system. There is no memory review UI, consent prompt, cloud sync, or AI retrieval integration yet.
- Sensitive-data blocking is a conservative key/category filter, not a guarantee that arbitrary text can never contain sensitive information. Callers must only store appropriate, user-approved content.

**Next**
- Import and run the updated project in Godot, check parser/runtime output, and verify that a test preference survives an app restart and that clear-memory removes stored entries.
- Add an explicit memory review/consent interface before connecting this store to automatic conversation summarization.

### فارسی
**پیاده‌سازی ثبت‌شده**
- فایل `Godot_Project/Scripts/Memory/sis_memory_store.gd` اضافه شد؛ این سرویس حافظه را به‌صورت JSON و در مسیر محلی `user://sis_memory.json` ذخیره می‌کند.
- ذخیره رویدادهای اخیر با سقف ۴۰ مورد و فرهنگ ترجیحات با سقف ۵۰ کلید اضافه شد.
- توابع خواندن، نوشتن، بارگذاری مجدد و پاک‌کردن حافظه اضافه شدند.
- اعتبارسنجی اولیه ورودی‌ها و مسدودسازی نام کلیدها و دسته‌بندی‌های حساس‌نما (از جمله اطلاعات ورود، سلامت، مالی، سیاسی، مذهبی و جنسی) اضافه شد.
- سرویس حافظه به `sis_controller.gd` متصل شد و هنگام ورود کنترل‌کننده به درخت صحنه ساخته می‌شود.
- سرویس به‌صورت خودکار مکالمه‌ها را ثبت یا اطلاعاتی را ارسال نمی‌کند؛ سیستم‌های دیگر باید آگاهانه توابع ذخیره‌سازی آن را فراخوانی کنند.

**وضعیت آزمایش و محدودیت‌ها**
- فایل‌های منبع در GitHub ثبت شدند.
- هنگام این پیاده‌سازی، موتور Godot برای اجرای Parser/Runtime یا آزمایش روی گوشی در دسترس نبود. صحت نحو GDScript، ماندگاری JSON پس از راه‌اندازی مجدد برنامه و رفتار دسترسی به فایل هنوز باید روی دستگاه بررسی شوند.
- این فقط زیرساخت ذخیره‌سازی محلی است، نه سامانه کامل حافظه مکالمه‌ای یا یادگیری. هنوز رابط مرور حافظه، درخواست رضایت، همگام‌سازی ابری یا اتصال بازیابی حافظه به هوش مصنوعی وجود ندارد.
- فیلتر داده حساس فقط بر اساس نام کلید و دسته‌بندی عمل می‌کند و تضمین نمی‌کند که متن دلخواه هرگز حاوی اطلاعات حساس نباشد. فراخواننده‌ها باید فقط محتوای مناسب و مورد تأیید کاربر را ذخیره کنند.

**قدم بعدی**
- نسخه به‌روزشده در Godot وارد و اجرا شود؛ خروجی Parser/Runtime بررسی شود و ماندگاری یک ترجیح آزمایشی پس از بستن و بازکردن برنامه و پاک‌شدن داده‌ها با دستور پاک‌سازی بررسی شود.
- پیش از اتصال حافظه به خلاصه‌سازی خودکار مکالمه‌ها، رابط روشن مرور حافظه و رضایت کاربر ساخته شود.


---

## 2026-12-10 — Explicit memory review panel and scene repair | ۱۰ دسامبر ۲۰۲۶ — پنل مدیریت حافظه و اصلاح صحنه

### English
**Implementation committed**
- Added `Godot_Project/Scripts/Memory/sis_memory_panel.gd`, a touch-oriented in-app memory panel.
- Added manual memory entry with selectable general, preference, project, and reminder categories.
- Added manual preference entry using a key/value pair.
- Added a visible list of stored recent memories and preferences.
- Added a two-step clear-memory action to reduce accidental deletion.
- Connected the panel to the memory store through `sis_controller.gd`. The panel is opened using the on-screen “SIS • حافظه” button.
- Rewrote `Scenes/main.tscn` with clean Godot text formatting and restored the character/floor collision nodes. This corrects malformed literal newline sequences found in the fetched scene content and restores the intended collision setup.

**Verification and limitations**
- Source changes are committed to GitHub.
- Godot parsing, mobile layout, touch input, persistence, and runtime behavior have not yet been tested. The panel layout may need tuning on the target phone.
- Memory is still manual: no conversation is automatically recorded, and no online AI can read these entries yet.
- The sensitive-content filter remains a basic safeguard, not a semantic privacy scanner.

**Next**
- Import the latest repository snapshot into Godot and run the scene.
- Verify the memory button, manual entry, app-restart persistence, and two-step clear operation.
- Fix any parser or layout issues found before connecting memory to conversation features.

### فارسی
**پیاده‌سازی ثبت‌شده**
- فایل `Godot_Project/Scripts/Memory/sis_memory_panel.gd` به‌عنوان پنل لمسی مدیریت حافظه داخل برنامه اضافه شد.
- امکان ثبت دستی خاطره با دسته‌بندی عمومی، ترجیح، پروژه و یادآوری اضافه شد.
- امکان ثبت دستی ترجیحات با جفت کلید و مقدار اضافه شد.
- فهرست قابل مشاهده خاطرات اخیر و ترجیحات ذخیره‌شده اضافه شد.
- پاک‌کردن حافظه به‌صورت دو مرحله‌ای طراحی شد تا احتمال حذف تصادفی کمتر شود.
- پنل از طریق `sis_controller.gd` به سرویس حافظه متصل شد. دکمه روی صفحه با عنوان «SIS • حافظه» پنل را باز می‌کند.
- فایل `Scenes/main.tscn` با قالب متنی سالم Godot بازنویسی شد و گره‌های برخورد شخصیت و کف دوباره در صحنه قرار گرفتند. این کار رشته‌های خط جدید خراب و لفظی موجود در محتوای دریافت‌شده صحنه را اصلاح می‌کند و تنظیم برخورد موردنظر را برمی‌گرداند.

**وضعیت آزمایش و محدودیت‌ها**
- تغییرات منبع در GitHub ثبت شده‌اند.
- Parser در Godot، چیدمان موبایل، لمس، ماندگاری اطلاعات و رفتار زمان اجرا هنوز آزمایش نشده‌اند. ممکن است چیدمان پنل روی گوشی هدف به تنظیم نیاز داشته باشد.
- حافظه هنوز دستی است: هیچ مکالمه‌ای خودکار ذخیره نمی‌شود و هوش مصنوعی آنلاین هنوز امکان خواندن این موارد را ندارد.
- فیلتر محتوای حساس همچنان یک محافظ اولیه است و اسکن معنایی کامل حریم خصوصی نیست.

**قدم بعدی**
- آخرین نسخه مخزن در Godot وارد و صحنه اجرا شود.
- دکمه حافظه، ثبت دستی، باقی‌ماندن اطلاعات پس از راه‌اندازی مجدد برنامه و پاک‌کردن دو مرحله‌ای بررسی شوند.
- پیش از اتصال حافظه به قابلیت‌های مکالمه، خطاهای احتمالی Parser یا چیدمان برطرف شوند.


---

## 2026-12-10 — SIS voice identity foundation | ۱۰ دسامبر ۲۰۲۶ — زیرساخت هویت صوتی SIS

### English
**Implementation committed**
- Added `Godot_Project/Scripts/Voice/sis_voice_output.gd`, a wrapper around Godot's native text-to-speech interface.
- Set an initial restrained hybrid voice profile: pitch 0.94, speaking rate 0.96, and volume 82. The intent is to keep speech mostly natural while slightly lowering pitch and pacing for a subtle synthetic character.
- Added language-aware voice lookup: prefer the requested Persian system voice, then try English, then use the first available installed voice.
- Added speech status signals, a stop method, and a callable interface for future dialogue/AI responses.
- Added `sis_voice_panel.gd` with a simple sample-voice button and stop control; connected both voice service and panel through the main controller.
- The voice is synthesized by the device's installed TTS engine. No recorded or cloned human voice is included.

**Verification and limitations**
- Godot's official DisplayServer documentation confirms that native TTS and pitch/rate controls are implemented on Android. See the official API documentation: https://docs.godotengine.org/en/stable/classes/class_displayserver.html
- Source code has been committed, but the project has not been run in Godot or tested on the target phone.
- Voice availability, Persian pronunciation, and how strongly the Android TTS engine applies pitch/rate adjustments depend on installed system voices and engine implementation. If Persian is unavailable, the service falls back to English or another installed voice.
- This is the first voice-output layer, not conversational AI or microphone input. No online AI, speech recognition, or continuous voice conversation is connected yet.

**Next**
- Test the sample voice on the Android device and adjust the voice profile based on the actual sound.
- Connect generated AI replies to this voice service when the conversation layer is implemented.

### فارسی
**پیاده‌سازی ثبت‌شده**
- فایل `Godot_Project/Scripts/Voice/sis_voice_output.gd` اضافه شد؛ این فایل رابط تبدیل متن به گفتار بومی Godot را مدیریت می‌کند.
- پروفایل اولیه صدای ترکیبی و ملایم تنظیم شد: زیر و بمی ۰٫۹۴، سرعت گفتار ۰٫۹۶ و بلندی صدا ۸۲. هدف این است که صدا عمدتاً طبیعی بماند، اما با کمی بم‌ترشدن و ریتم کنترل‌شده، هویت مصنوعی ظریفی داشته باشد.
- انتخاب صدا بر اساس زبان اضافه شد: ابتدا صدای فارسی در سیستم جست‌وجو می‌شود، سپس انگلیسی و در نهایت اولین صدای نصب‌شده در دسترس.
- سیگنال‌های وضعیت گفتار، امکان توقف و رابط قابل فراخوانی برای اتصال بعدی به مکالمه و پاسخ‌های هوش مصنوعی اضافه شدند.
- فایل `sis_voice_panel.gd` با دکمه نمونه صدا و کنترل توقف ساخته و هر دو سرویس صدا و پنل از طریق کنترل‌کننده اصلی متصل شدند.
- صدا توسط موتور TTS نصب‌شده روی خود دستگاه ساخته می‌شود؛ هیچ صدای ضبط‌شده یا شبیه‌سازی‌شده از یک انسان مشخص استفاده نشده است.

**وضعیت آزمایش و محدودیت‌ها**
- مستندات رسمی Godot تأیید می‌کنند که TTS بومی و کنترل زیر و بمی/سرعت در Android پیاده‌سازی شده‌اند. مرجع API رسمی: https://docs.godotengine.org/en/stable/classes/class_displayserver.html
- کدها در مخزن ثبت شده‌اند، اما پروژه هنوز در Godot اجرا یا روی گوشی هدف آزمایش نشده است.
- در دسترس بودن صدا، تلفظ فارسی و میزان اثرگذاری تنظیمات زیر و بمی و سرعت به صداهای نصب‌شده و موتور TTS اندروید بستگی دارد. اگر فارسی موجود نباشد، سرویس به انگلیسی یا صدای دیگری که نصب شده باشد برمی‌گردد.
- این فقط نخستین لایه خروجی صوتی است، نه هوش مصنوعی مکالمه‌ای یا ورودی میکروفون. هنوز هوش مصنوعی آنلاین، تشخیص گفتار یا مکالمه صوتی پیوسته متصل نشده‌اند.

**قدم بعدی**
- نمونه صدا روی گوشی آزمایش و پروفایل بر اساس صدای واقعی تنظیم شود.
- پس از ساخت لایه مکالمه، پاسخ‌های هوش مصنوعی به این سرویس صوتی متصل شوند.


### Follow-up — Enable the project-level TTS feature | تکمیل — فعال‌سازی قابلیت TTS در تنظیمات پروژه

**English**
- Enabled Godot's project-level Text to Speech setting in `project.godot`. The native TTS API is disabled by default at the project level, so enabling this setting is required before voice enumeration and speech can work.
- This is a configuration change based on the official Godot documentation; it has not yet been validated by running the project.

**فارسی**
- قابلیت Text to Speech در تنظیمات خود پروژه Godot و در فایل `project.godot` فعال شد. رابط TTS بومی Godot به‌صورت پیش‌فرض در سطح پروژه غیرفعال است؛ بنابراین برای شناسایی صداها و پخش گفتار باید این گزینه فعال باشد.
- این تغییر پیکربندی بر اساس مستندات رسمی Godot انجام شده، اما هنوز با اجرای پروژه اعتبارسنجی نشده است.


---

## 2026-12-10 — English-only SIS voice policy | ۱۰ دسامبر ۲۰۲۶ — سیاست صدای کاملاً انگلیسی SIS

### English
**Change committed**
- Changed the required TTS language to English (`en`).
- Removed every fallback to Persian or any other installed language. SIS now searches only for an English system voice.
- Restricted the language setter so it cannot switch the voice to Persian or another language.
- If no English voice is installed or available, speech remains unavailable and the app reports that condition; it will not silently use a Persian voice.

**Verification**
- Source and project log changes are committed.
- Runtime behavior and the installed English voice on the target Android phone have not yet been tested.

### فارسی
**تغییر ثبت‌شده**
- زبان اجباری موتور گفتار به انگلیسی (`en`) تغییر کرد.
- تمام مسیرهای جایگزینی با صدای فارسی یا هر زبان نصب‌شده دیگری حذف شدند. SIS فقط صدای سیستمی انگلیسی را جست‌وجو می‌کند.
- تابع تغییر زبان محدود شد تا نتواند صدا را به فارسی یا زبان دیگری تغییر دهد.
- اگر صدای انگلیسی نصب یا در دسترس نباشد، گفتار غیرفعال می‌ماند و وضعیت نبود صدا گزارش می‌شود؛ برنامه به‌صورت پنهانی از صدای فارسی استفاده نخواهد کرد.

**وضعیت آزمایش**
- تغییرات کد و گزارش پروژه در GitHub ثبت شده‌اند.
- رفتار زمان اجرا و صدای انگلیسی نصب‌شده روی گوشی اندرویدی هدف هنوز آزمایش نشده‌اند.


---

## 2026-12-10 — English voice guard and conversation foundation | ۱۰ دسامبر ۲۰۲۶ — محافظ صدای انگلیسی و زیرساخت مکالمه

### English
**Implementation committed**
- Updated `sis_voice_output.gd` to reject Arabic-script Unicode text before it reaches Android TTS. This blocks Persian/Arabic-script input instead of relying only on the selected English voice.
- Changed the voice test sentence to English and corrected the unavailable-voice status so it no longer suggests a language fallback.
- Added `Scripts/AI/sis_ai_client.gd`: a minimal HTTPS-only HTTP client that accepts a configurable backend URL and expects a JSON response with a non-empty `reply` field.
- Added `Scripts/Conversation/sis_chat_panel.gd`: a basic typed chat panel with a transcript and send control.
- Connected the chat panel and AI client in `sis_controller.gd`. AI replies are displayed and passed to the English-only voice service; non-English-script replies are rejected by the voice guard.
- The app sends only the current message to the configured backend. Chat history and local memory are not automatically uploaded. No provider API key or secret is embedded in the Android project.

**Verification and limitations**
- All source changes were committed to GitHub.
- No Godot parser/runtime test or Android device test has been performed.
- The backend URL is intentionally blank. Therefore online AI is not operational until a trusted HTTPS backend is deployed and configured.
- The backend contract currently expects a POST JSON body containing `message` and a JSON response containing `reply`. Authentication, conversation history, streaming responses, consent-based memory retrieval, and robust backend error handling remain future work.
- The conversation panel uses an initial fixed portrait layout and needs device-size/touch testing.
- The Unicode guard blocks Arabic-script ranges; it is a script filter, not a full natural-language detector.

**Next**
- Import the latest repository snapshot into Godot and run the main scene.
- Check parser errors, the chat panel layout, the English sample voice, and rejection of Persian-script TTS input.
- Then deploy/configure a private HTTPS AI backend and test a real request without placing secrets in the APK.

### فارسی
**پیاده‌سازی ثبت‌شده**
- فایل `sis_voice_output.gd` به‌روزرسانی شد تا متن دارای نویسه‌های خط عربی را پیش از رسیدن به موتور TTS اندروید رد کند. بنابراین مسدودسازی متن فارسی/عربی فقط به انتخاب صدای انگلیسی وابسته نیست.
- جمله آزمایشی صدا به انگلیسی تغییر کرد و پیام وضعیت نبود صدای انگلیسی اصلاح شد تا دیگر به استفاده از زبان جایگزین اشاره نکند.
- فایل `Scripts/AI/sis_ai_client.gd` اضافه شد: یک کلاینت HTTP اولیه با الزام HTTPS که نشانی بک‌اند را از تنظیمات می‌گیرد و پاسخ JSON دارای فیلد غیرخالی `reply` را انتظار دارد.
- فایل `Scripts/Conversation/sis_chat_panel.gd` اضافه شد: پنل اولیه گفت‌وگوی متنی با تاریخچه نمایشی و دکمه ارسال.
- پنل گفت‌وگو و کلاینت هوش مصنوعی در `sis_controller.gd` به یکدیگر متصل شدند. پاسخ هوش مصنوعی نمایش داده می‌شود و به سرویس صدای انگلیسی فرستاده می‌شود؛ پاسخ دارای نویسه‌های خط عربی توسط محافظ صدا رد خواهد شد.
- برنامه فقط پیام فعلی را به بک‌اند تنظیم‌شده می‌فرستد. تاریخچه گفت‌وگو و حافظه محلی به‌صورت خودکار بارگذاری نمی‌شوند. هیچ کلید API یا راز ارائه‌دهنده‌ای داخل پروژه اندروید قرار نگرفته است.

**وضعیت آزمایش و محدودیت‌ها**
- تمام تغییرات منبع در GitHub ثبت شدند.
- هنوز آزمایش Parser/Runtime در Godot یا آزمایش روی گوشی انجام نشده است.
- نشانی بک‌اند عمداً خالی است؛ بنابراین هوش مصنوعی آنلاین تا زمان استقرار و تنظیم یک بک‌اند معتبر HTTPS فعال نخواهد بود.
- قرارداد فعلی بک‌اند، درخواست POST با بدنه JSON شامل `message` و پاسخ JSON شامل `reply` را انتظار دارد. احراز هویت، تاریخچه مکالمه، پاسخ جریانی، بازیابی حافظه با رضایت کاربر و مدیریت کامل خطاهای بک‌اند برای مراحل بعد باقی مانده‌اند.
- پنل گفت‌وگو از چیدمان ثابت اولیه برای حالت عمودی استفاده می‌کند و باید از نظر اندازه صفحه و لمس روی گوشی آزمایش شود.
- محافظ Unicode محدوده‌های نویسه‌ای خط عربی را مسدود می‌کند؛ این یک فیلتر خط نوشتاری است، نه تشخیص‌دهنده کامل زبان طبیعی.

**قدم بعدی**
- آخرین نسخه مخزن در Godot وارد و صحنه اصلی اجرا شود.
- خطاهای Parser، چیدمان پنل گفت‌وگو، نمونه صدای انگلیسی و ردشدن ورودی فارسی در TTS بررسی شوند.
- سپس یک بک‌اند خصوصی HTTPS برای هوش مصنوعی مستقر و تنظیم شود و درخواست واقعی بدون قراردادن کلیدهای محرمانه در APK آزمایش شود.


### Configuration note | نکته پیکربندی

**English**
- Exposed `ai_backend_url` on the scene's `SISController` node so the HTTPS endpoint can be entered in the Godot Inspector. It remains blank by default; no endpoint or credential is fabricated.

**فارسی**
- گزینه `ai_backend_url` به گره `SISController` در صحنه اضافه شد تا نشانی HTTPS از طریق Inspector در Godot وارد شود. مقدار آن به‌صورت پیش‌فرض خالی است و هیچ نشانی یا اطلاعات محرمانه‌ای حدس زده نشده است.


---

## 2026-12-11 — Fix memory panel GDScript type inference error | ۱۱ دسامبر ۲۰۲۶ — رفع خطای استنتاج نوع در پنل حافظه

### English
**Issue observed on the user's Android Godot editor**
- The Output panel reported a parse error in `Scripts/Memory/sis_memory_panel.gd` at line 133: Godot could not infer the type of the local `category` variable from an untyped array lookup.
- This dependency parse failure caused `sis_controller.gd` to fail compilation as well; the controller error was downstream, not necessarily a defect in the controller itself.

**Fix committed**
- Declared the category names as a typed `Array[String]` and declared the selected `category` variable explicitly as `String`.
- No memory categories or intended behavior were changed.

**Verification status / next step**
- The fix is committed to GitHub, but has not yet been imported or parsed by the user's Godot editor. Re-import the updated repository snapshot and check the Output panel for any remaining errors.

### فارسی
**خطای مشاهده‌شده در Godot اندروید کاربر**
- پنل Output در خط ۱۳۳ فایل `Scripts/Memory/sis_memory_panel.gd` خطای Parse گزارش کرد: Godot نتوانست نوع متغیر محلی `category` را از خروجی یک آرایه بدون نوع مشخص تشخیص دهد.
- به همین دلیل کامپایل وابسته `sis_controller.gd` نیز شکست خورد؛ خطای کنترل‌کننده پیامد خطای فایل حافظه بود و لزوماً ایراد مستقلی در خود کنترل‌کننده نیست.

**اصلاح ثبت‌شده**
- نوع آرایه نام دسته‌بندی‌ها به‌صورت `Array[String]` و نوع متغیر انتخاب‌شده `category` به‌صورت صریح `String` تعریف شد.
- دسته‌بندی‌های حافظه و رفتار موردنظر تغییر نکردند.

**وضعیت تأیید / قدم بعدی**
- اصلاح در GitHub ثبت شده، اما هنوز در ویرایشگر Godot کاربر دوباره وارد یا Parse نشده است. نسخه به‌روزشده مخزن را وارد کن و پنل Output را برای خطاهای باقی‌مانده بررسی کن.


---

## 2026-12-11 — First successful Android-editor run after parser fix | ۱۱ دسامبر ۲۰۲۶ — نخستین اجرای موفق پس از رفع خطای Parser

### English
**User-reported result**
- The user imported the corrected repository snapshot into the Android Godot editor.
- The user reported that the project ran successfully after pressing the Play button.
- This confirms a successful launch as reported by the user; character appearance, UI interaction, voice output, AI connectivity, and device performance have not yet been verified.

**Next**
- Inspect the running scene visually and check whether the character and on-screen controls appear as expected.
- Then test individual features in a controlled order.

### فارسی
**نتیجه گزارش‌شده توسط کاربر**
- کاربر نسخه اصلاح‌شده مخزن را در ویرایشگر اندرویدی Godot وارد کرد.
- کاربر گزارش داد که پس از زدن دکمه Play، پروژه با موفقیت اجرا شد.
- این موضوع اجرای موفق برنامه را طبق گزارش کاربر تأیید می‌کند؛ اما ظاهر شخصیت، تعامل با رابط کاربری، خروجی صدا، اتصال هوش مصنوعی و عملکرد دستگاه هنوز بررسی نشده‌اند.

**قدم بعدی**
- صحنه در حال اجرا از نظر ظاهری بررسی شود و حضور شخصیت و کنترل‌های روی صفحه تأیید شود.
- سپس قابلیت‌ها به‌ترتیب و جداگانه آزمایش شوند.


---

## 2026-12-11 — Character visible in first successful run | ۱۱ دسامبر ۲۰۲۶ — مشاهده شخصیت در نخستین اجرای موفق

### English
**User-reported result**
- After the parser fix and re-import, the user launched the project and confirmed that the 3D SIS robot character was visible in the running scene.

**Verification limits**
- This confirms that the character appeared during a successful launch. It does not yet verify animation quality, movement, touch controls, voice, AI backend connectivity, or sustained performance.

**Next**
- Capture a screenshot of the running scene and inspect the character framing and visible UI before proceeding to interaction tests.

### فارسی
**نتیجه گزارش‌شده توسط کاربر**
- پس از اصلاح خطای Parser و واردکردن نسخه جدید، کاربر پروژه را اجرا کرد و تأیید کرد که ربات سه‌بعدی SIS در صحنه در حال اجرا دیده می‌شود.

**محدودیت تأیید**
- این نتیجه فقط دیده‌شدن شخصیت هنگام اجرای موفق را تأیید می‌کند؛ کیفیت انیمیشن، حرکت، کنترل‌های لمسی، صدا، اتصال بک‌اند هوش مصنوعی و عملکرد در اجرای طولانی هنوز آزمایش نشده‌اند.

**قدم بعدی**
- از صحنه در حال اجرا اسکرین‌شات گرفته شود و قاب‌بندی شخصیت و رابط قابل مشاهده پیش از آزمایش تعامل‌ها بررسی شود.


---

## 2026-12-11 — First visual review of running SIS scene | ۱۱ دسامبر ۲۰۲۶ — نخستین بررسی تصویری صحنه در حال اجرای SIS

### English
**Observed in the user's screenshot**
- The procedural 3D robot is visible near the center of the scene, standing on the floor.
- The voice test panel is visible near the upper-left of the game viewport; its text and controls appear very small at this editor viewport size and some labels appear crowded.
- The conversation panel is visible along the bottom and reports that SIS is ready for a message, while also correctly indicating that an HTTPS AI backend has not yet been configured.
- The screenshot confirms visibility of the robot and both UI panels, but does not establish that voice playback, touch interaction, or AI requests work.

**Next**
- Test the English voice sample using the voice panel's test button. Record whether audible English speech plays; do not infer success from the panel being visible.

### فارسی
**موارد مشاهده‌شده در اسکرین‌شات کاربر**
- ربات سه‌بعدی رویه‌ای نزدیک مرکز صحنه و روی زمین دیده می‌شود.
- پنل آزمایش صدا در بخش بالای سمت چپ نمای بازی دیده می‌شود؛ متن و کنترل‌های آن در این اندازه از نمای ویرایشگر کوچک هستند و بعضی برچسب‌ها فشرده به نظر می‌رسند.
- پنل مکالمه در پایین صفحه دیده می‌شود و اعلام می‌کند SIS آماده دریافت پیام است؛ هم‌زمان به‌درستی نشان می‌دهد که هنوز بک‌اند هوش مصنوعی HTTPS پیکربندی نشده است.
- تصویر دیده‌شدن ربات و هر دو پنل را تأیید می‌کند، اما عملکرد واقعی پخش صدا، لمس کنترل‌ها یا ارسال درخواست هوش مصنوعی را ثابت نمی‌کند.

**قدم بعدی**
- نمونه صدای انگلیسی با دکمه آزمایش پنل صدا امتحان شود. شنیده‌شدن گفتار انگلیسی گزارش شود؛ صرف دیده‌شدن پنل به‌معنای موفقیت پخش صدا نیست.


---

## 2026-12-11 — Fix UI touch interception between SIS panels | ۱۱ دسامبر ۲۰۲۶ — رفع تداخل دریافت لمس بین پنل‌های SIS

### English
**Root cause identified**
- The full-screen root Control nodes in the voice, conversation, and memory CanvasLayer panels used the default mouse filter. A transparent full-screen Control can still intercept pointer/touch input before it reaches controls visually underneath it.
- The conversation panel is created after the voice panel, and the memory panel uses a higher CanvasLayer. This layering could make the visible voice test button appear unresponsive.

**Fix committed**
- Set the full-screen root Control in all three panels to `Control.MOUSE_FILTER_IGNORE`. Child buttons, text fields, and other controls remain interactive, while the transparent root no longer blocks input.
- Files changed: `sis_voice_panel.gd`, `sis_chat_panel.gd`, and `sis_memory_panel.gd`.

**Verification status / next step**
- The changes are committed to GitHub but have not yet been imported or tested in the Android Godot editor. Re-import the latest repository snapshot and test the voice button and chat input.

### فارسی
**علت اصلی شناسایی‌شده**
- گره‌های ریشه Control تمام‌صفحه در پنل‌های صدا، مکالمه و حافظه از فیلتر پیش‌فرض ماوس استفاده می‌کردند. یک Control تمام‌صفحه و شفاف هم می‌تواند لمس یا ورودی اشاره‌گر را پیش از رسیدن به کنترل‌های زیرین دریافت و متوقف کند.
- پنل مکالمه بعد از پنل صدا ساخته می‌شود و پنل حافظه در CanvasLayer بالاتری قرار دارد. این ترتیب لایه‌ها می‌توانست باعث شود دکمه آزمایش صدا دیده شود اما واکنشی نداشته باشد.

**اصلاح ثبت‌شده**
- فیلتر ماوس ریشه تمام‌صفحه هر سه پنل روی `Control.MOUSE_FILTER_IGNORE` قرار گرفت. دکمه‌ها، فیلدهای متنی و کنترل‌های فرزند همچنان تعاملی می‌مانند و ریشه شفاف دیگر ورودی را مسدود نمی‌کند.
- فایل‌های تغییرکرده: `sis_voice_panel.gd`، `sis_chat_panel.gd` و `sis_memory_panel.gd`.

**وضعیت تأیید / قدم بعدی**
- تغییرات در GitHub ثبت شده‌اند، اما هنوز در Godot اندروید وارد یا آزمایش نشده‌اند. آخرین نسخه مخزن را دوباره وارد کن و دکمه صدا و ورودی مکالمه را آزمایش کن.


---

## 2026-12-11 — Correct camera angle to show SIS front | ۱۱ دسامبر ۲۰۲۶ — اصلاح زاویه دوربین برای نمایش جلوی SIS

### English
**Issue**
- User reported that SIS faces away from the camera when the project runs.
- Character face geometry is built on its local negative Z side, while the original camera was positioned on positive Z, so the camera viewed the robot's back.

**Fix committed**
- Moved the main camera to negative Z and rotated it 180 degrees around Y, preserving the intended framing distance and approximate height while looking toward the character's front.
- Only the camera transform in `Scenes/main.tscn` was changed; character movement and orientation logic were left unchanged.

**Verification status / next step**
- The scene change is committed but not yet tested in the user's Godot editor. Import the newest repository snapshot and confirm the robot's face is visible.

### فارسی
**مشکل**
- کاربر گزارش داد هنگام اجرای پروژه، SIS پشت به دوربین می‌ایستد.
- اجزای صورت ربات در سمت منفی محور Z محلی ساخته شده‌اند، اما دوربین اولیه در سمت مثبت Z قرار داشت؛ بنابراین پشت ربات دیده می‌شد.

**اصلاح ثبت‌شده**
- دوربین اصلی به سمت منفی Z منتقل و حول محور Y به‌اندازه ۱۸۰ درجه چرخانده شد. فاصله و ارتفاع تقریبی قاب حفظ شده و دوربین اکنون رو به جلوی شخصیت است.
- فقط تبدیل دوربین در فایل `Scenes/main.tscn` تغییر کرد؛ منطق حرکت و جهت‌گیری شخصیت دست‌نخورده ماند.

**وضعیت تأیید / قدم بعدی**
- تغییر صحنه ثبت شده اما هنوز در Godot کاربر آزمایش نشده است. جدیدترین نسخه مخزن را وارد کن و تأیید کن صورت ربات دیده می‌شود.


---

## 2026-12-11 — English voice test successful | ۱۱ دسامبر ۲۰۲۶ — موفقیت آزمایش صدای انگلیسی

### English
**User-reported result**
- After the UI touch-input fix was imported, the user confirmed that voice playback works.
- This confirms the English voice test is audible on the user's device. It does not yet verify AI-generated replies being spoken, interruption behavior, or voice behavior across app restarts.

**Next**
- Verify the updated camera angle shows SIS's face, then continue with chat/backend setup.

### فارسی
**نتیجه گزارش‌شده توسط کاربر**
- پس از واردکردن اصلاح دریافت لمس رابط کاربری، کاربر تأیید کرد که پخش صدا کار می‌کند.
- این نتیجه شنیده‌شدن صدای آزمایشی انگلیسی روی دستگاه کاربر را تأیید می‌کند؛ اما هنوز خواندن پاسخ‌های تولیدشده توسط هوش مصنوعی، رفتار توقف/جایگزینی گفتار یا عملکرد صدا پس از راه‌اندازی مجدد برنامه آزمایش نشده است.

**قدم بعدی**
- ابتدا بررسی شود زاویه دوربین اصلاح‌شده صورت SIS را نشان می‌دهد؛ سپس راه‌اندازی بک‌اند و مکالمه ادامه پیدا کند.


---

## 2026-12-11 — Camera framing confirmed; shadow deferred to art pass | ۱۱ دسامبر ۲۰۲۶ — تأیید قاب‌بندی دوربین و موکول‌شدن سایه به مرحله طراحی

### English
**User-reported result**
- The user confirmed that the updated camera angle now shows the robot correctly from the front.
- The user noticed a dark/black shadow on the robot. They chose to defer this visual issue until the dedicated character-art pass, when the robot's appearance, materials, and lighting will be refined together.

**Decision / next steps**
- Keep the current camera framing as the accepted prototype baseline.
- Do not make a separate shadow adjustment now; revisit it during the visual polish pass.
- Continue development on the core SIS functionality. The current procedural character remains a placeholder, not final art.

**Verification limits**
- Camera framing is confirmed by the user's device report. The cause of the dark shadow has not been diagnosed, and no lighting/material fix has been attempted.

### فارسی
**نتیجه گزارش‌شده توسط کاربر**
- کاربر تأیید کرد که زاویه جدید دوربین درست شده و ربات از روبه‌رو دیده می‌شود.
- کاربر یک سایه تیره/سیاه روی ربات مشاهده کرد، اما تصمیم گرفت اصلاح آن را به مرحله اختصاصی طراحی ظاهری موکول کند تا ظاهر شخصیت، متریال‌ها و نورپردازی با هم بهبود پیدا کنند.

**تصمیم و قدم‌های بعدی**
- قاب‌بندی فعلی دوربین به‌عنوان مبنای پذیرفته‌شده نمونه اولیه حفظ شود.
- فعلاً اصلاح جداگانه‌ای برای سایه انجام نشود؛ در مرحله پرداخت نهایی ظاهر دوباره بررسی شود.
- توسعه قابلیت‌های اصلی SIS ادامه پیدا کند. شخصیت رویه‌ای فعلی هنوز نمونه موقت است و طراحی هنری نهایی محسوب نمی‌شود.

**محدودیت تأیید**
- درست‌شدن قاب‌بندی دوربین طبق گزارش کاربر تأیید شده است. علت سایه سیاه هنوز تشخیص داده نشده و هیچ اصلاحی در نور یا متریال انجام نشده است.


---

## 2026-12-11 — SIS online AI backend scaffold | ۱۱ دسامبر ۲۰۲۶ — ساخت اسکلت بک‌اند هوش مصنوعی آنلاین SIS

### English
**Implementation committed**
- Added a FastAPI backend under `backend/` with `GET /health` and authenticated `POST /v1/chat`.
- The backend accepts the existing Godot client payload shape and returns the existing `{"reply":"..."}` response shape.
- Added configurable OpenAI-compatible HTTPS provider endpoint, model, and API key settings. Provider credentials are read only from server environment variables.
- Added bearer-token authentication, input length validation, basic per-process IP rate limiting, upstream timeout/error handling, and a no-message-persistence design.
- Updated the Godot AI client and controller with a separate backend bearer-token export field.
- Set the backend system prompt to request English-only replies to match the current English-only spoken voice policy.
- Added backend setup and security notes in `backend/README.md` and `backend/.env.example`.

**Files changed**
- Added: `backend/main.py`, `backend/requirements.txt`, `backend/.env.example`, `backend/README.md`.
- Updated: `Godot_Project/Scripts/AI/sis_ai_client.gd`, `Godot_Project/Scripts/Autonomy/sis_controller.gd`, `README.md`, `docs/ROADMAP.md`.

**Verification and limitations**
- Source changes were committed to GitHub. No Python deployment, provider request, Godot parse, or Android device test has been performed yet.
- Deployment still requires a compatible provider's HTTPS endpoint, model identifier, API key, and a separate SIS bearer token.
- The bearer token stored in a prototype APK can be extracted; this is not a production authentication design. Public release needs per-install authentication and stronger abuse controls.
- The in-memory rate limiter is prototype-only and resets on restart.

**Next**
- Deploy the backend service, configure its secrets in the hosting dashboard, check `/health`, then configure the Godot controller URL/token and test a real English reply on the phone.

### فارسی
**پیاده‌سازی ثبت‌شده**
- بک‌اند FastAPI در پوشه `backend/` با مسیر `GET /health` و مسیر احراز هویت‌شده `POST /v1/chat` اضافه شد.
- بک‌اند همان قالب پیام ارسالی کلاینت Godot را می‌پذیرد و همان قالب پاسخ `{"reply":"..."}` را برمی‌گرداند.
- نشانی HTTPS سازگار با APIهای سبک OpenAI، شناسه مدل و کلید API به‌صورت تنظیمات قابل‌تغییر تعریف شدند. اطلاعات محرمانه سرویس هوش مصنوعی فقط از متغیرهای محیطی سرور خوانده می‌شوند.
- احراز هویت Bearer، محدودیت طول پیام، محدودسازی ساده تعداد درخواست بر اساس IP، مدیریت خطا و زمان‌پایان سرویس بالادستی و عدم ذخیره‌سازی پیام‌ها اضافه شدند.
- کلاینت هوش مصنوعی Godot و کنترل‌کننده برای دریافت توکن جداگانه دسترسی به بک‌اند به‌روزرسانی شدند.
- دستورالعمل شخصیت سرور طوری تنظیم شد که پاسخ‌ها فقط انگلیسی باشند تا با سیاست صدای انگلیسی SIS هماهنگ بمانند.
- راهنمای راه‌اندازی و نکات امنیتی در `backend/README.md` و `backend/.env.example` اضافه شدند.

**فایل‌های تغییرکرده**
- فایل‌های جدید: `backend/main.py`، `backend/requirements.txt`، `backend/.env.example` و `backend/README.md`.
- فایل‌های به‌روزشده: `Godot_Project/Scripts/AI/sis_ai_client.gd`، `Godot_Project/Scripts/Autonomy/sis_controller.gd`، `README.md` و `docs/ROADMAP.md`.

**وضعیت آزمایش و محدودیت‌ها**
- تغییرات منبع در GitHub ثبت شده‌اند. هنوز استقرار پایتون، ارسال درخواست واقعی به سرویس هوش مصنوعی، Parse در Godot یا آزمایش روی گوشی انجام نشده است.
- استقرار به نشانی HTTPS سرویس سازگار، شناسه مدل، کلید API و یک توکن جداگانه SIS نیاز دارد.
- توکنی که داخل APK آزمایشی قرار بگیرد قابل استخراج است؛ این روش برای نسخه عمومی و تولیدی کافی نیست. انتشار عمومی به احراز هویت اختصاصی هر نصب و کنترل سوءاستفاده قوی‌تر نیاز دارد.
- محدودکننده درخواست فعلی فقط نمونه اولیه است و با راه‌اندازی مجدد سرور پاک می‌شود.

**قدم بعدی**
- بک‌اند مستقر شود، مقادیر محرمانه در تنظیمات میزبانی وارد شوند، مسیر `/health` بررسی شود و سپس نشانی و توکن در کنترل‌کننده Godot تنظیم و یک پاسخ واقعی انگلیسی روی گوشی آزمایش شود.


---

## 2026-12-11 — OpenAI provider selected and Render configured | ۱۱ دسامبر ۲۰۲۶ — انتخاب سرویس OpenAI و تنظیم اولیه Render

### English
**Decisions and configuration**
- Selected the official OpenAI API as the initial provider.
- Selected `gpt-6-luna` as the cost-conscious starting model for everyday companion conversation; model selection can be revised after real-device quality and cost testing.
- Configured Render environment variable names and non-secret values: `AI_BASE_URL=https://api.openai.com/v1/chat/completions` and `AI_MODEL=gpt-6-luna`.
- Removed the hard-coded temperature parameter from the provider request so the backend uses model defaults.
- The Render service `sis-ai-backend` was created and its first deployment reached the `live` state.

**Still required**
- The user must create an OpenAI API key and add it to Render as `AI_API_KEY`; it must not be sent in chat or placed in Godot.
- `SIS_API_TOKEN` still needs to be set as a Render secret and entered into the private prototype's Godot controller export field. The token must be treated as prototype-only because a value embedded in an APK can be extracted.
- A successful `/health` HTTP check and a real AI request have not yet been independently verified after the latest code commit.

### فارسی
**تصمیم‌ها و تنظیمات**
- سرویس رسمی OpenAI API به‌عنوان ارائه‌دهنده اولیه انتخاب شد.
- مدل `gpt-6-luna` به‌عنوان گزینه شروع کم‌هزینه برای مکالمه روزمره همراه دیجیتال انتخاب شد؛ پس از آزمایش کیفیت و هزینه روی گوشی می‌توان مدل را تغییر داد.
- نام متغیرها و مقادیر غیرمحرمانه در Render تنظیم شدند: `AI_BASE_URL=https://api.openai.com/v1/chat/completions` و `AI_MODEL=gpt-6-luna`.
- پارامتر دمای ثابت از درخواست سرویس حذف شد تا تنظیمات پیش‌فرض خود مدل استفاده شوند.
- سرویس `sis-ai-backend` در Render ساخته شد و نخستین استقرار آن به وضعیت `live` رسید.

**موارد باقی‌مانده**
- کاربر باید یک کلید OpenAI API بسازد و آن را با نام `AI_API_KEY` در Render ذخیره کند؛ این کلید نباید در چت ارسال یا در Godot قرار داده شود.
- مقدار محرمانه `SIS_API_TOKEN` نیز باید در Render تنظیم و در فیلد Export کنترل‌کننده Godot برای نمونه خصوصی وارد شود. این توکن فقط برای نمونه آزمایشی است، چون هر مقداری که داخل APK قرار بگیرد قابل استخراج است.
- بررسی مستقل موفقیت درخواست HTTP به مسیر `/health` و ارسال درخواست واقعی هوش مصنوعی پس از آخرین تغییر کد هنوز انجام نشده است.


---

## 2026-12-11 — First free offline conversation mind | ۱۱ دسامبر ۲۰۲۶ — نخستین مغز مکالمه آفلاین و رایگان

### English
**Implemented**
- Added `Godot_Project/Scripts/AI/sis_local_mind.gd`, a lightweight rule-based conversation engine that runs locally without internet, API credentials, or usage charges.
- Added starter recognition for greetings, SIS identity, memory questions, thanks, jokes, wellbeing, offline capability, preferences, and help requests. It accepts selected Persian/English text patterns but returns English replies only.
- Connected the controller to use local mode whenever the online backend URL/token is not configured, and to fall back to local mode when an online request fails.
- Local replies are sent through the existing English-only TTS service.
- The local mind can inspect deliberately saved notes/preferences. It does not save chat messages automatically.
- Updated the chat introduction and architecture documentation to explain the offline mode and its limits.

**Important limitation**
- This is a small deterministic/rule-based conversation engine, not an on-device LLM. It has limited pattern recognition and cannot provide broad, open-ended reasoning. It is a free foundation that can be expanded gradually.

**Verification**
- GitHub source updates are committed. No Godot parser/runtime, Android import, or device test was available in this work session. The user must import the latest project snapshot and test it on the phone.

**Next**
- Test a greeting, “Who are you?”, a joke, and a memory question in offline mode. Then expand the local mind based on real test results without adding paid services.

### فارسی
**پیاده‌سازی‌شده**
- فایل `Godot_Project/Scripts/AI/sis_local_mind.gd` اضافه شد؛ یک موتور مکالمه قانون‌محور و سبک که بدون اینترنت، کلید API یا هزینه مصرف اجرا می‌شود.
- تشخیص اولیه برای سلام، هویت SIS، پرسش درباره حافظه، تشکر، شوخی، احوال‌پرسی، قابلیت آفلاین، ترجیحات و درخواست کمک اضافه شد. موتور بعضی عبارت‌های فارسی و انگلیسی را تشخیص می‌دهد، اما پاسخ‌هایش فقط انگلیسی هستند.
- کنترل‌کننده طوری تغییر کرد که اگر نشانی یا توکن بک‌اند آنلاین تنظیم نشده باشد، مستقیماً از حالت محلی استفاده کند؛ اگر درخواست آنلاین هم شکست بخورد، به حالت محلی برگردد.
- پاسخ‌های محلی از سرویس تبدیل متن به گفتار انگلیسی فعلی پخش می‌شوند.
- مغز محلی می‌تواند یادداشت‌ها و ترجیحات ذخیره‌شده با اقدام آگاهانه کاربر را بررسی کند؛ پیام‌های چت را خودکار ذخیره نمی‌کند.
- متن معرفی پنل مکالمه و مستندات معماری برای توضیح حالت آفلاین و محدودیت‌های آن به‌روزرسانی شدند.

**محدودیت مهم**
- این نسخه یک موتور مکالمه کوچک و قانون‌محور است، نه یک مدل زبانی بزرگ روی گوشی. تشخیص الگوهای آن محدود است و استدلال آزاد و گسترده انجام نمی‌دهد. این یک پایه رایگان است که می‌توانیم مرحله‌به‌مرحله گسترشش دهیم.

**وضعیت آزمایش**
- تغییرات منبع در GitHub ثبت شده‌اند. در این مرحله امکان اجرای Parser/Runtime گودوت، واردکردن روی اندروید یا آزمایش روی گوشی وجود نداشت. لازم است کاربر آخرین نسخه پروژه را وارد و روی گوشی آزمایش کند.

**قدم بعدی**
- در حالت آفلاین یک سلام، پرسش «تو کی هستی؟»، درخواست جوک و پرسش درباره حافظه آزمایش شوند. سپس بر اساس نتیجه واقعی آزمایش، مغز محلی را بدون افزودن سرویس پولی گسترش می‌دهیم.


---

## 2026-12-11 — GitHub Actions Godot validation | ۱۱ دسامبر ۲۰۲۶ — اعتبارسنجی Godot با GitHub Actions

### English
- Added `.github/workflows/godot-validation.yml`.
- Runs on pushes and pull requests that change `Godot_Project/**`, and can also be started manually.
- Uses a temporary Ubuntu runner, downloads Godot 4.3, imports project resources, and runs the editor's headless `--check-only` validation.
- No APK export is performed. Failure logs are uploaded for three days.
- Workflow permissions are read-only for repository contents; concurrency cancels superseded runs.
- GitHub Actions usage is subject to the account's included minutes and storage quota. No billing settings were changed and no paid usage was enabled by this commit.
- Verification: workflow file committed; execution result has not yet been inspected. A green run is required before treating automated validation as operational.

### فارسی
- فایل `.github/workflows/godot-validation.yml` اضافه شد.
- با تغییر فایل‌های `Godot_Project/**` در Push و Pull Request اجرا می‌شود و اجرای دستی هم دارد.
- روی Runner موقت Ubuntu، نسخه Godot 4.3 را دریافت می‌کند، منابع پروژه را Import می‌کند و اعتبارسنجی Headless با گزینه `--check-only` را اجرا می‌کند.
- خروجی APK ساخته نمی‌شود. گزارش خطا در صورت شکست به مدت سه روز نگهداری می‌شود.
- دسترسی Workflow به محتوای مخزن فقط خواندنی است و اجرای قدیمی‌تر در صورت شروع اجرای جدید لغو می‌شود.
- مصرف Actions تابع سهمیه دقیقه و فضای ذخیره‌سازی حساب GitHub است. با این Commit هیچ تنظیم پرداختی تغییر نکرده و مصرف پولی فعال نشده است.
- وضعیت: فایل Workflow ثبت شده، اما نتیجه اجرای واقعی هنوز بررسی نشده است. قبل از اتکا به اعتبارسنجی خودکار باید یک اجرای موفق سبز ببینیم.


---

## 2026-12-11 — Mood-aware local personality and autonomy | ۱۱ دسامبر ۲۰۲۶ — شخصیت محلی با حالت خلقی و خودمختاری وابسته به تعامل

### English
**Implemented**
- Added temporary interaction-driven moods: CALM, CURIOUS, PLAYFUL, WARM, and THOUGHTFUL.
- Mood expires back to CALM after a short configurable interval; it does not overwrite the stable personality resource.
- Autonomous local animation intent weights now respond to the current mood, while remaining limited to safe in-app presentation (idle, look around, playful gesture, wander).
- The controller informs the brain only when the user submits a message. The offline mind receives the current mood and can vary its response accordingly.
- Expanded offline responses for respectful disagreement and project/build discussions. Existing English-only replies and TTS path remain unchanged.
- No conversation is automatically saved, uploaded, or used to modify stable personality traits.

**Files changed**
- Updated: `Godot_Project/Scripts/Autonomy/autonomous_brain.gd`, `Godot_Project/Scripts/Autonomy/sis_controller.gd`, `Godot_Project/Scripts/AI/sis_local_mind.gd`, and `docs/ARCHITECTURE.md`.

**Verification and limitations**
- Changes are committed to GitHub. They have not yet been run in Godot or tested on the Android device in this work session.
- The offline mind remains rule-based and limited; mood is a lightweight simulated state, not consciousness or a claim of real feelings.
- Autonomy remains presentation-only. SIS does not send messages, access sensors, or perform external/device actions autonomously.

### فارسی
**پیاده‌سازی‌شده**
- حالت‌های خلقی موقت و وابسته به تعامل اضافه شدند: آرام، کنجکاو، شوخ، صمیمی و متفکر.
- هر حالت پس از یک بازه قابل تنظیم به حالت آرام برمی‌گردد و ویژگی‌های پایدار منبع شخصیت را تغییر نمی‌دهد.
- وزن انتخاب انیمیشن‌های مستقل محلی بر اساس حالت خلقی تغییر می‌کند؛ رفتارها همچنان فقط به نمایش امن داخل برنامه محدود هستند: بی‌حرکت، نگاه‌کردن، حرکت شوخ‌طبعانه و قدم‌زدن.
- کنترل‌کننده فقط هنگام ارسال پیام توسط کاربر، مغز را از تعامل آگاه می‌کند. مغز آفلاین نیز حالت خلقی فعلی را برای تنوع پاسخ دریافت می‌کند.
- پاسخ‌های آفلاین برای مخالفت محترمانه و گفت‌وگو درباره ساخت و توسعه پروژه گسترش یافتند. پاسخ‌ها و سرویس صوتی همچنان فقط انگلیسی هستند.
- هیچ گفت‌وگویی خودکار ذخیره یا بارگذاری نمی‌شود و ویژگی‌های پایدار شخصیت نیز با پیام‌ها تغییر نمی‌کنند.

**فایل‌های تغییرکرده**
- به‌روزرسانی: `Godot_Project/Scripts/Autonomy/autonomous_brain.gd`، `Godot_Project/Scripts/Autonomy/sis_controller.gd`، `Godot_Project/Scripts/AI/sis_local_mind.gd` و `docs/ARCHITECTURE.md`.

**وضعیت آزمایش و محدودیت‌ها**
- تغییرات در GitHub ثبت شده‌اند، اما در این نشست هنوز در Godot اجرا یا روی گوشی آزمایش نشده‌اند.
- مغز آفلاین همچنان قانون‌محور و محدود است؛ حالت خلقی یک وضعیت شبیه‌سازی‌شده سبک است و به معنی آگاهی یا احساس واقعی نیست.
- خودمختاری همچنان فقط به نمایش رفتارهای داخل برنامه محدود است. SIS به‌صورت مستقل پیام ارسال نمی‌کند، به حسگرها دسترسی نمی‌گیرد و اقدام خارجی یا سیستمی انجام نمی‌دهد.
