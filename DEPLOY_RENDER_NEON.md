# نشر EduChat على Render + Neon (مجانًا)

دليل تنفيذي خطوة بخطوة. الملفات المطلوبة كلها موجودة في المستودع:

| الملف | وظيفته |
|---|---|
| `render.yaml` | وصف الخدمة على Render (Blueprint) |
| `edu_chat_server/Dockerfile` | بناء صورة السيرفر وتشغيلها |
| `edu_chat_server/config/production.yaml` | إعدادات الإنتاج، وكل قيمة فيها قابلة للتجاوز بمتغير بيئة |
| `.dockerignore` | تصغير سياق البناء |

الخادم يقرأ كل شيء من متغيرات البيئة، ولا يوجد أي سر مكتوب داخل الكود أو داخل الصورة.

---

## 0. المطلوب منك (حسابات لا أستطيع إنشاءها نيابةً عنك)

- حساب GitHub لرفع الكود.
- حساب Render (render.com) — يمكن التسجيل بحساب GitHub.
- حساب Neon (neon.com) — يمكن التسجيل بحساب GitHub.
- Flutter مثبّت على جهازك لبناء تطبيق الأندرويد (موجود عندك بالفعل).

---

## 1. إنشاء قاعدة البيانات على Neon

1. ادخل إلى [neon.com](https://neon.com) ثم **New Project**.
2. الاسم: `edu-chat`.
3. **Region**: اختر `AWS eu-central-1 (Frankfurt)` لتكون قريبة من خدمة Render في فرانكفورت.
4. بعد الإنشاء اضغط **Connect** وأطفئ مفتاح **Connection pooling** (نحتاج الاتصال المباشر، لأن Serverpod ينفّذ الترحيلات ويحتفظ بجلسات طويلة، ومجمّع PgBouncer في وضع transaction قد يقطع الجلسات).
5. سجّل القيم التالية من نص الاتصال:

```text
postgresql://neondb_owner:PASSWORD@ep-xxxx-xxxx.eu-central-1.aws.neon.tech/neondb?sslmode=require
                  ^user          ^password  ^host (بدون -pooler)                    ^db name
```

| القيمة | المتغير على Render |
|---|---|
| `ep-xxxx.eu-central-1.aws.neon.tech` | `SERVERPOD_DATABASE_HOST` |
| `neondb` | `SERVERPOD_DATABASE_NAME` (القيمة الافتراضية في `render.yaml`) |
| `neondb_owner` | `SERVERPOD_DATABASE_USER` (القيمة الافتراضية) |
| كلمة المرور | `SERVERPOD_PASSWORD_database` |

> الخطة المجانية في Neon توقف الحوسبة عند عدم الاستخدام، فتشعر بأول استعلام بعد سكون بتأخير بسيط. الحدود الحالية على [neon.com/pricing](https://neon.com/pricing).

---

## 2. رفع الكود إلى GitHub

المستودع موجود محليًا ولم يُربط بأي Remote بعد:

```powershell
cd D:\scr\edu\edu_chat
git add -A
git commit -m "EduChat: server, mobile app and deployment files"
git branch -M main
```

أنشئ مستودعًا فارغًا باسم `edu-chat` على GitHub (بدون README)، ثم:

```powershell
git remote add origin https://github.com/<USERNAME>/edu-chat.git
git push -u origin main
```

> تنبيه أمني: `edu_chat_server/config/passwords.yaml` مستثنى في `.gitignore`، فلا ترفعه ولا تحذفه من الاستثناء. كل الأسرار تأتي من متغيرات البيئة.

---

## 3. النشر على Render

1. ادخل إلى [dashboard.render.com](https://dashboard.render.com) ثم **New → Blueprint**.
2. اربط حساب GitHub واختر مستودع `edu-chat`.
3. سيقرأ Render ملف `render.yaml` ويعرض خدمة واحدة اسمها `edu-chat-api` بخطة Free.
4. سيسألك عن القيم المعلّمة `sync: false`:
   - `SERVERPOD_DATABASE_HOST` → مضيف Neon.
   - `SERVERPOD_PASSWORD_database` → كلمة مرور Neon.
   - بقية الأسرار يولّدها Render تلقائيًا (`generateValue: true`) ولا تُعرض لك بعد ذلك.
5. اضغط **Apply**. أول بناء يستغرق عادة 6–12 دقيقة (تنزيل تبعيات Dart ثم ترجمة السيرفر إلى ملف تنفيذي).
6. بعد انتهاء النشر افتح **Logs**. العلامات التي تعني نجاحًا:

```text
Applying migrations...
Serverpod version: 4.1.2
Serverpod API server started on port <PORT>
```

7. رابط الخدمة سيكون بالشكل:

```text
https://edu-chat-api.onrender.com
```

### ما يفعله الحاوية عند كل إقلاع

| الخطوة | التفصيل |
|---|---|
| ضبط المنفذ | ينسخ `$PORT` الذي يوفّره Render إلى `SERVERPOD_API_SERVER_PORT` |
| اسم المضيف | يأخذ `RENDER_EXTERNAL_HOSTNAME` ويضعه في `SERVERPOD_API_SERVER_PUBLIC_HOST` |
| الترحيلات | يشغّل `--apply-migrations` قبل بدء الخدمة، فتُنشأ الجداول تلقائيًا في قاعدة بيانات فارغة |
| الدور | `--role=monolith` (نسخة واحدة تخدم API + Insights + Web داخليًا) |

منفذان 8081 و8082 (Insights وWeb) يعملان داخل الحاوية فقط ولا يُنشران، لأن خطة Render المجانية تنشر منفذًا واحدًا.

---

## 4. توصيل تطبيق الموبايل بالخادم

بدون أي تعديل في الكود، فقط مرّر عنوان الخادم عند التشغيل أو البناء:

```powershell
cd D:\scr\edu\edu_chat\edu_chat_flutter

# تجربة سريعة على جهاز موصول
flutter run --dart-define=SERVER_URL=https://edu-chat-api.onrender.com/

# ملف APK للإصدار
flutter build apk --release --dart-define=SERVER_URL=https://edu-chat-api.onrender.com/
```

المسار الناتج:

```text
build\app\outputs\flutter-apk\app-release.apk
```

للتشغيل على الويب لاحقًا:

```powershell
flutter build web --release --dart-define=SERVER_URL=https://edu-chat-api.onrender.com/
```

لو استضفت نسخة الويب على نطاق مختلف (Cloudflare Pages مثلًا)، فعّل في `config/production.yaml`:

```yaml
allowedOrigins:
  - https://<your-web-app>.pages.dev
```

---

## 5. أول تشغيل داخل المدرسة

1. **أول حساب يسجّل يصبح مديرًا تلقائيًا** (السيرفر يمنح الدور `admin` عندما لا يوجد مدير في قاعدة البيانات)، ولا يُطلب منه اختيار صف لأن الصفوف لم تُنشأ بعد. باقي الحسابات تُسجَّل كطلاب وتختار صفها من القائمة.
   - إن احتجت ترقية حساب لاحقًا، `account.claimAdmin` موجود في السيرفر كمسار إنقاذ ويعمل فقط عندما لا يوجد مدير؛ لا يوجد له زر في التطبيق.
2. المدير ينشئ غرف الصفوف (`admin.createRoom`) ويعيّن المعلمين بموادهم والمشرفين.
4. الطلاب يسجّلون بأنفسهم ويختارون صفهم من قائمة الصفوف العامة (`catalog.load` + `room.joinByClass`).
5. غرفة الإعلانات يراها الجميع، ويكتب فيها المشرف والمدير فقط — والمنع على السيرفر لا في الواجهة.

---

## 6. قيود الخطة المجانية — اقرأها قبل أول يوم دراسي

| القيود | الأثر العملي | التخفيف |
|---|---|---|
| Render يوقف الخدمة بعد ~15 دقيقة بلا زيارات | أول دخول في الصباح قد يتأخر ~50 ثانية (إقلاع بارد) | افتح التطبيق قبل بداية الحصة، أو رقّي الخطة لاحقًا |
| جلسات WebSocket تُقطع عند الإيقاف | التطبيق يعيد الاتصال تلقائيًا ويحمّل الفرق | الواجهة تحمّل آخر 50 رسالة عند العودة |
| نسخة واحدة فقط من السيرفر | لا يمكن التوسع الأفقي قبل تفعيل Redis للبثّ | نسخة واحدة تكفي لمدرسة واحدة (حتى ~500 حساب) |
| Neon يوقف الحوسبة عند السكون | تأخير بسيط في أول استعلام | مقبول مع طبيعة الاستخدام المدرسي |
| لا نسخ احتياطي تلقائي في الخطة المجانية | فقدان البيانات لا يمكن التراجع عنه | شغّل `pg_dump` دوريًا (بالأسفل) |
| الحذف الجماعي لا يفرّغ القرص فورًا | PostgreSQL لا يعيد المساحة بعد `DELETE` | `VACUUM (FULL, ANALYZE)` خارج أوقات الاستخدام عند الحاجة |

### نسخة احتياطية يدوية (مرة أسبوعيًا)

```powershell
$env:PGPASSWORD = "<neon-password>"
pg_dump "postgresql://neondb_owner@ep-xxxx.eu-central-1.aws.neon.tech/neondb?sslmode=require" `
  -Fc -f "edu_chat_$(Get-Date -Format yyyy-MM-dd).dump"
```

---

## 7. تحديث الخادم بعد أي تعديل

كل `git push` إلى `main` يُعيد النشر تلقائيًا. الترحيلات الجديدة تُطبَّق وحدها عند الإقلاع (`--apply-migrations`).

عند تغيير أي موديل في `edu_chat_server/lib/src/models`:

```powershell
cd D:\scr\edu\edu_chat
dart run serverpod_cli generate          # يحدّث الكود المولّد في السيرفر والعميل
cd edu_chat_server
dart run serverpod_cli create-migration  # ينشئ ملف ترحيل جديد
git add -A; git commit -m "migration: ..."; git push
```

---

## 8. قائمة تحقق سريعة

- [ ] مشروع Neon أُنشئ، والاتصال المباشر (بدون `-pooler`) مسجّل.
- [ ] الكود مدفوع إلى GitHub و`passwords.yaml` غير مرفوع.
- [ ] Render Blueprint أُنشئ وقرأ `render.yaml`.
- [ ] اللوج يحتوي `Applying migrations` ثم `Serverpod API server started`.
- [ ] `curl https://edu-chat-api.onrender.com` يُرجع ردًّا من السيرفر (لا مهلة).
- [ ] التطبيق بُني بـ `--dart-define=SERVER_URL=https://...onrender.com/`.
- [ ] تسجيل حساب + تعيين مدير + إنشاء صف + إرسال رسالة من طالب وموافقة المعلم عليها.
