import 'package:flutter/material.dart';
// سؤال في مكانه تماماً! لكي تكتمل الصورة في ذهنك (وفي ذهن طلابك)، دعنا نرى ما حدث خلف الكواليس بالـ "التصوير البطيء" وكيف تصرفت كل شجرة في هذه اللحظة:

// عندما قمت بالضغط على زر **"تغيير لون قميص الموظف"** الموجود في شاشة المدير، حدثت مسرحية من 4 فصول بين الأشجار الثلاثة:

// ### 1. شجرة الويدجت (المخطط الجديد) 📄
// * دالة `setState` في `ManagerScreen` أخبرت فلاتر أن هناك تغييراً.
// * قام فلاتر بتنفيذ دالة `build` الخاصة بالمدير من جديد.
// * تم تدمير كائن الـ `EmployeeWidget` (الأزرق) القديم بالكامل من الذاكرة، وتم إنشاء كائن `EmployeeWidget` (أحمر) جديد كلياً.
// * **النتيجة هنا:** المخطط الورقي تغير بالكامل.

// ### 2. شجرة العناصر (المدير الذكي) 🧠
// هنا يحدث السحر الحقيقي! الـ `Element Tree` تمسك المخطط الجديد (الأحمر) وتقارنه بالمخطط القديم (الأزرق) وتسأل نفسها سؤالاً واحداً عبر دالة `canUpdate()`:
// * **هل هذا المخطط الجديد من نفس النوع؟** نعم، كلاهما `EmployeeWidget`.
// * **هل لهما نفس الـ Key؟** نعم (لا يوجد Key من الأساس).

// بما أن الإجابة "نعم"، يتخذ الـ Element القرار الذهبي: **"لن أقوم بتدمير نفسي، ولن أقوم بتدمير الـ State (الذاكرة التي تحفظ رقم 3)، بل سأقوم فقط بتحديث ارتباطي لأشير إلى الويدجت الأحمر الجديد!"**
// * **النتيجة هنا:** بقاء الـ `Element` وبقاء الـ `State` (عدد الزبائن) كما هو دون تصفير.

// ### 3. دورة حياة الـ State (تحديث البيانات) 🔄
// بما أن الـ Element قرر البقاء، فإنه يقوم باستدعاء دالة موجودة داخل الـ State اسمها `didUpdateWidget`.
// * هذه الدالة تقول للـ State: "مرحباً، أنتِ لم تموتي، لكن المخطط الخارجي الخاص بكِ قد تغير لونه للتو".

// ### 4. شجرة الرندرة (عامل البناء) 👷‍♂️
// أخيراً، الـ Element يُخبر الـ `RenderObject` (عامل البناء):
// * "يا عامل البناء، لا تهدم المربع ولا تغير حجمه (لا تقم بعمل Layout من جديد)، فقط أمسك فرشاة الطلاء وقم بتلوينه بالأحمر بدلاً من الأزرق (قم بعمل Paint فقط)".

// ---

// ### 💡 الخلاصة الذهبية لتشرحها لطلابك:
// > "في فلاتر، الـ `Widget` هو مجرد **وصف مؤقت** يُرمى في سلة المهملات طوال الوقت. بينما الـ `Element` والـ `State` هما **الكيان الدائم** الذي يراقب هذه الأوصاف. طالما أن الوصف الجديد من نفس النوع وفي نفس المكان في الشجرة، فلاتر سيحتفظ بالذاكرة (State) ويغير الشكل الخارجي فقط."

// هذا الفهم العميق هو ما سيجعل طلابك يكتبون أكواداً معقدة وهم واثقون تماماً من متى سيتم تدمير بياناتهم ومتى ستبقى!

class FlutterTreeScreen extends StatefulWidget {
  const FlutterTreeScreen({super.key});

  @override
  State<FlutterTreeScreen> createState() => _FlutterTreeScreenState();
}

// 1. شاشة المدير (التي ستُعيد بناء المخطط)
class ManagerScreen extends StatefulWidget {
  const ManagerScreen({super.key});

  @override
  State<ManagerScreen> createState() => _ManagerScreenState();
}

class _FlutterTreeScreenState extends State<FlutterTreeScreen> {
  @override
  Widget build(BuildContext context) {
    return const ManagerScreen();
  }
}

class _ManagerScreenState extends State<ManagerScreen> {
  bool isBlueShirt = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الدرس 1 - إثبات بقاء الـ State'),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF0F9FF), Color(0xFFFFFFFF)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'اضغط لتغيير اللون وتابع العداد كيف يظل محفوظ',
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      isBlueShirt = !isBlueShirt;
                    });
                  },
                  icon: const Icon(Icons.palette_outlined),
                  label: const Text('تغيير لون قميص الموظف'),
                ),
                const SizedBox(height: 26),
                EmployeeWidget(
                  shirtColor: isBlueShirt
                      ? const Color(0xFF1D4ED8)
                      : const Color(0xFFDC2626),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------

// 2. الموظف (الذي سيحتفظ بذاكرته)
class EmployeeWidget extends StatefulWidget {
  final Color shirtColor; // هذه القيمة تتغير من الخارج

  const EmployeeWidget({super.key, required this.shirtColor});

  @override
  State<EmployeeWidget> createState() => _EmployeeWidgetState();
}

class _EmployeeWidgetState extends State<EmployeeWidget> {
  int customerCount = 0; // 🧠 هذه هي الذاكرة (State)

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.shirtColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'أنا الموظف',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Colors.white),
            onPressed: () {
              setState(() {
                customerCount++;
              });
            },
            icon: const Icon(Icons.people_outline, color: Color(0xFF111827)),
            label: Text(
              'عدد الزبائن: $customerCount',
              style: const TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
