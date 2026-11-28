# تحديث القتال والتحكم — WAR FRONT EGYPT 1942

هذا تحديث **للنموذج الأولي** ثلاثي الأبعاد في Godot 4، وليس لعبة مكتملة بمستوى PUBG.

## المضاف
- مخزن 30 طلقة، ذخيرة احتياطية 150، وإعادة تلقيم 1.8 ثانية.
- زر RELOAD وزر AIM على شاشة اللمس.
- التصويب يغير مجال الرؤية ويقرب السلاح.
- وميض إطلاق النار وعلامة إصابة الهدف.
- عرض الذخيرة والحالة ومعدل الإطارات على الشاشة.
- على الكمبيوتر: R للتلقيم، والزر الأيمن للتصويب.

## ما لم يكتمل
نماذج جنود احترافية، تحريك الهيكل العظمي، أصوات واقعية، ذكاء اصطناعي، اللعب الجماعي، وخامات 4K. لم يُختبر هذا التحديث على جهاز فعلي ولم يُبن APK بعد.

## الاستخدام
افتح مجلد المشروع الذي يحتوي `project.godot` في Godot 4.3 ثم شغّل المشهد. يمكن استخدام ملف `.github/workflows/android-apk.yml` لبناء APK على GitHub Actions بعد رفع **محتويات المشروع** إلى جذر مستودع جديد.

## Changelog v0.7.1
- زرار البداية الكبير بيبدأ ماتش فردي فورًا. اللعب الجماعي اتنقل لزرار ثانوي («لعب جماعي على الواي فاي»). `Net` بيتبني عند فتح اللوبي بس (`_ensure_net()`)، فالفردي مش بيفتح سوكتات.
- شاشة كاملة على أندرويد: `display/window/size/mode=fullscreen`، `handheld/orientation=sensor_landscape`، `screen/immersive_mode=true` في الـpreset الاتنين، والـstretch `canvas_items` / `expand`. الـHUD والقائمة بيتظبطوا جوه الـsafe area (`layout_hud` / `_layout_menu_safe`).
- `version/code` = 8، `config/version` = 0.7.1.

## Changelog v0.7.0
- جنود بهيكل عظمي (`scripts/soldier_rig.gd`): 18 عضمة، Mesh متسلّخ واحد لكل مظهر، AnimationTree (مشي/جري/تصويب/ضرب/تلقيم/إصابة/موت)، IK للأيدي، LOD للأنيميشن. الجنود ما بقوش يحتاجوا `_legs`؛ الحاجات اللي بتعتمد على `_gun_holder` والفلاش لسه شغالة (الفلاش متعلّق بعظمة السلاح).
- صوت مسجّل CC0 للأسلحة والانفجار والخطوات والرياح والموج (`tools/import_recordings.py`، المصادر في CREDITS.md). `gen_audio.py` مابقاش بيمسحهم إلا بـ`--synthetic`.
- AAB: preset «Android AAB» (Gradle) وJob منفصل في CI.
- لعب جماعي LAN: `scripts/net.gd` (اتصال، اكتشاف، لقطات، مدخلات، طلقات، صناديق)، `scripts/net_avatar.gd` (جسم اللاعب البعيد عند المستضيف). `game.gd`: `is_playing()` بقى معناها «الماتش شغال» (المستضيف بيكمل بعد موته) و`player_active()` معناها اللاعب المحلي عايش. الجنود بيستهدفوا اللاعبين البعيدين كمان.
- الأذونات: INTERNET وACCESS_NETWORK_STATE وACCESS_WIFI_STATE وCHANGE_WIFI_MULTICAST_STATE (للـ LAN فقط، من غير سيرفر خارجي).
- `version/code` = 7، `config/version` = 0.7.0.

## Changelog v0.6.0
- اكتظاظ الدايرة الأخيرة: مواقع على حلقتين + حجز خانات الملاحة + ابتعاد أقوى (`scripts/nav.gd`, `scripts/enemy.gd`).
- بحث عن غطا وتلصّص: `scripts/cover.gd` + حالة COVER (اختباء / تلقيم / طلّة وضرب).
- عدو ضد عدو (الكل ضد الكل) + سجل قتل أعلى الشاشة + عداد أحياء صحيح (`scripts/game.gd`).
- الأعداء بيلتقطوا أسلحة أحسن وإسعاف من الصناديق القريبة (السلاح القديم بيتساب في الصندوق).
- موسيقى قائمة وقتال متولّدة بالكود (CC0) + باص موسيقى/مؤثرات منفصلين + تخفيض الموسيقى مع الضرب + طلقات وانفجارات بطبقات وصدى أطول (`scripts/audio.gd`, `tools/gen_audio.py`, `assets/audio/CREDITS.md`).
- توقيع إطلاق اختياري من أسرار GitHub (APK التجريبي زي ما هو) + دليل عربي: [RELEASE_SIGNING_AR.md](RELEASE_SIGNING_AR.md).
- Tests: `tools/tests/test_v6.gd` (55 فحص جديد؛ الـ122 القديمة لسه عدّية) + soak ومقارنته بـ v0.5.0.

## Changelog v0.5.0
- AI: شبكة ملاحة A* + حالة هجوم + كشف تعليق وتعافي (`scripts/nav.gd`, `scripts/enemy.gd`).
- Audio: 20 مؤثر Ogg متولّد بالكود + شريط صوت وكتم في القائمة (`scripts/audio.gd`, `tools/gen_audio.py`).
- Models: دبابات وأسلحة بتفاصيل أعلى كـ Mesh واحد (`scripts/meshkit.gd`).
- HUD: لمس متعدد الأصابع وتخطيط متجاوب للموبايل.
- Tests: `tools/tests/` (122 فحص + soak).
