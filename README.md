# SIS — Social Intelligent Sidekick

SIS is an Android-based, embodied digital companion designed to develop a persistent and distinctive personality through long-term interaction with its user.

SIS is not intended to be a permanently obedient command interface. It should express preferences, disagree respectfully, initiate harmless interactions, remember relevant experiences, and gradually adapt while preserving a stable core identity.

## Project principles
- **Persistent identity:** core traits remain recognizable over time.
- **Gradual development:** preferences and habits evolve through experience.
- **Autonomous initiative:** SIS may choose safe idle activities and initiate appropriate interactions.
- **Embodied presence:** a 3D character with real locomotion and expressive animation from the first playable prototype.
- **User agency and safety:** sensitive actions require explicit permission.
- **Honest intelligence:** distinguish verified knowledge, inference, uncertainty, and remembered experiences.

## Initial technology direction
- Godot 4 + GDScript: 3D character, animation, locomotion, and autonomy prototype.
- Android native Kotlin: lifecycle, permissions, foreground service, and floating overlay.
- Online AI backend: conversation, reasoning, and future planning.
- User-controlled memory: review, correction, pause, and deletion.

## Repository status
The initial foundation establishes product principles, architecture notes, and a small Godot autonomy scaffold. It is **not yet a complete Android APK**. Next: verify the Godot project on-device, then build the 3D character and real locomotion before Android overlay integration.

The initial online-AI backend scaffold is in `backend/`. It exposes `GET /health` and authenticated `POST /v1/chat`; provider credentials remain server-side. See `backend/README.md` for configuration and prototype security limits.

See [Product vision](docs/PRODUCT_VISION.md), [Architecture](docs/ARCHITECTURE.md), and [Roadmap](docs/ROADMAP.md).


---

# فارسی

**SIS** یک همراه دیجیتال سه‌بعدی برای اندروید است که قرار است شخصیت پایدار، حافظه قابل‌کنترل، ابتکار عمل و توانایی رشد تدریجی از تعامل با کاربر داشته باشد. SIS صرفاً یک دستیار فرمان‌بردار نیست؛ می‌تواند نظر و ترجیح خودش را بیان کند، محترمانه مخالفت کند، شوخی کند و تعامل‌های بی‌خطر را آغاز کند.

## اصول پروژه
- هویت و شخصیت پایدار در طول زمان
- رشد تدریجی بر اساس تعامل‌ها و خاطرات مورد تأیید کاربر
- ابتکار عمل در رفتارهای بی‌خطر
- حضور سه‌بعدی با راه رفتن واقعی از اولین نمونه قابل اجرا
- کنترل شفاف کاربر بر حافظه، حریم خصوصی و مجوزها
- تفکیک اطلاعات تأییدشده، استنباط، عدم قطعیت و خاطرات

## مسیر فنی اولیه
- Godot 4 و GDScript برای شخصیت سه‌بعدی، انیمیشن و حرکت
- Kotlin برای یکپارچه‌سازی بومی اندروید و قابلیت شناور
- بک‌اند آنلاین برای هوش مصنوعی و استدلال پیشرفته
- کنترل‌های حافظه برای مشاهده، اصلاح، توقف و حذف

## ثبت فعالیت‌ها
تمام تصمیم‌ها، تغییرات فایل‌ها، آزمایش‌ها و قدم‌های بعدی باید به دو زبان فارسی و انگلیسی در [گزارش پروژه](docs/PROJECT_LOG.md) ثبت شوند.

برای جزئیات بیشتر: [چشم‌انداز محصول](docs/PRODUCT_VISION.md)، [معماری](docs/ARCHITECTURE.md) و [نقشه راه](docs/ROADMAP.md).
