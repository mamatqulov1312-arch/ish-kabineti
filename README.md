# Mening ish kabinetim

## 1. Namoyish
ZIP faylni oching va index.html faylini brauzerda oching. Namoyish rejimida barcha bo'limlar, fon almashtirish, rang rejimi, ma'lumot qo'shish va yuklab olishni tekshirish mumkin. Sahifa qayta ochilganda namoyish ma'lumotlari yo'qoladi. Haqiqiy hujjatlarni namoyishda ishlatmang.

## 2. GitHub
1. github.com/new sahifasida ish-kabineti nomli repository yarating.
2. GitHub Free orqali Pages ishlatish uchun kod repozitoriysini Public qilish kerak. KOD VA FON RASMLARIGINA ochiq bo'ladi; rasmlarni ochiq e'lon qilish huquqingiz borligini tekshiring.
3. ZIP ichidagi fayllar va assets papkasini repository asosiy (root) papkasiga yuklang. ZIPning o'zini yuklamang.
4. Settings → Pages → Deploy from a branch → main → /(root) → Save.
5. Pages ko'rsatgan saytingiz manzilini saqlang.
Rasmiy qo'llanma: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

## 3. Supabase
1. https://supabase.com/dashboard da hisob oching va yangi loyiha yarating (bepul tarifdan boshlash mumkin).
2. SQL Editor → New query: setup.sql faylining butun matnini joylashtiring va Run bosing.
3. Loyihangizdagi Project URL va publishable key (yoki legacy anon key) ni toping.
4. GitHub'dagi config.js faylini tahrirlang:
   window.KABINET_CONFIG = { url: "https://SIZNING-LOYIHANGIZ.supabase.co", key: "SIZNING-PUBLISHABLE-KEY" };
   HECH QACHON service_role yoki secret key ni frontendga joylashtirmang.
5. Supabase Authentication → URL Configuration bo'limida Site URL va Redirect URL uchun GitHub Pages manzilingizni kiriting.
6. Saytni oching, "Ro'yxatdan o'tish" orqali emailingiz va mustahkam, noyob parol bilan hisob yarating va emailni tasdiqlang. Faqat o'zingiz foydalanadigan bo'lsangiz, hisob yaratilgach Supabase Auth'da yangi ro'yxatdan o'tishni yopish mumkin.
7. Boshqa qurilmada o'sha sayt URL'ini va hisobni ishlating.

## 4. Maxfiylik va tekshiruv
- GitHub public repository'ga ish hujjatlari, parollar, API secret key yoki shaxsiy ma'lumotlarni yuklamang.
- SQL qoidalari har bir auth foydalanuvchisiga faqat o'z yozuvlari va o'z papkasidagi fayllarga kirish beradi. Bucket private. Ishlatishdan oldin ikkita sinov hisobi bilan access isolation, upload / download, delete, cross-device sync va login jarayonini tekshiring.
- Soliq siri, shaxsga doir ma'lumotlar va xizmatga oid cheklangan hujjatlarni tashkilotingiz ruxsatisiz tashqi bulutga joylamang.
- Kirish internetga, Supabase kvotalariga va loyiha holatiga bog'liq. Kalendar ichidagi sanalar eslatiladi, lekin push bildirishnomalari hali yo'q.
- Word/Excel/PDF fayllar saqlanadi, yuklab olinadi va nomi/papkasi tahrirlanadi. Ularning ichki mazmunini brauzerda tahrirlash hozircha yo'q.
