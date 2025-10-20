import 'package:get/get.dart';

class RichTextController extends GetxController {
  // Observable to track expansion state
  final RxBool isExpanded = false.obs;

  // Observable for loading state
  final RxBool isLoading = true.obs;

  // Maximum lines to show when collapsed
  final int maxLines = 3;

  // HTML content from API (simulated)
  final RxString htmlContent = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchContentFromAPI();
  }

  /// Simulate fetching HTML content from API
  Future<void> fetchContentFromAPI() async {
    isLoading.value = true;

    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Load English content by default
    htmlContent.value = sampleData['english']!;

    isLoading.value = false;
  }

  // Sample data for different languages
  final Map<String, String> sampleData = {
    'english': '''
      <p>A refreshing blend of <b>chicken</b> and soft grain rice with egg that are deep fried into <b>golden perfection</b>. This delicious meal combines the savory taste of tender chicken with the subtle sweetness of egg-fried rice, creating a perfect harmony of flavors that will tantalize your taste buds.</p>
      <br/>
      <p>Each bite offers a <i>crispy texture</i> on the outside while maintaining a <b>juicy and tender</b> interior. Perfect for lunch or dinner, this dish is a <strong>crowd favorite</strong> that never disappoints.</p>
    ''',
    'chinese': '''
      <p>这是一道令人耳目一新的<b>鸡肉</b>和软糯米饭配鸡蛋的完美组合，经过油炸达到<b>金黄酥脆</b>的完美状态。这道美味的菜肴将嫩滑的鸡肉与蛋炒饭的微妙甜味相结合，创造出完美的<i>风味和谐</i>，让您的味蕾得到极大的满足。</p>
      <br/>
      <p>每一口都能感受到外层的<b>酥脆口感</b>，同时保持内部的<strong>多汁嫩滑</strong>。无论是午餐还是晚餐，这道菜都是一道<b>永不让人失望</b>的受欢迎美食。</p>
    ''',
    'thai': '''
      <p>การผสมผสานที่สดชื่นของ<b>ไก่</b>และข้าวเมล็ดนุ่มกับไข่ที่ทอดจนได้<b>ความสมบูรณ์แบบสีทอง</b> อาหารแสนอร่อยนี้ผสมผสานรสชาติเข้มข้นของไก่นุ่มกับความหวานละมุนของข้าวผัดไข่ สร้างความ<i>กลมกล่อมของรสชาติ</i>ที่จะทำให้ลิ้นของคุณตื่นเต้น</p>
      <br/>
      <p>ทุกคำมี<b>เนื้อสัมผัสที่กรอบ</b>ด้านนอกในขณะที่รักษา<strong>ความนุ่มและชุ่มฉ่ำ</strong>ภายใน เหมาะสำหรับอาหารกลางวันหรืออาหารเย็น จานนี้เป็น<b>เมนูยอดนิยม</b>ที่ไม่เคยทำให้ผิดหวัง</p>
    ''',
    'arabic': '''
      <p>مزيج منعش من <b>الدجاج</b> والأرز الحبوب الناعمة مع البيض المقلي إلى <b>الكمال الذهبي</b>. تجمع هذه الوجبة اللذيذة بين المذاق اللذيذ للدجاج الطري والحلاوة الخفية للأرز المقلي بالبيض، مما يخلق <i>تناغماً مثالياً من النكهات</i> التي ستثير براعم التذوق لديك.</p>
      <br/>
      <p>كل قضمة تقدم <b>نسيجاً مقرمشاً</b> من الخارج مع الحفاظ على داخل <strong>عصير وطري</strong>. مثالية للغداء أو العشاء، هذا الطبق هو <b>المفضل</b> الذي لا يخيب الآمال أبداً.</p>
    ''',
    'tamil': '''
      <p><b>கோழி</b> மற்றும் முட்டையுடன் கூடிய மென்மையான தானிய அரிசியின் புத்துணர்ச்சியூட்டும் கலவை <b>தங்க நிறத்தில்</b> வறுக்கப்பட்டுள்ளது. இந்த சுவையான உணவு மென்மையான கோழியின் சுவையை முட்டை வறுத்த சாதத்தின் மெல்லிய இனிப்புடன் இணைத்து, உங்கள் சுவை மொட்டுகளை <i>கவர்ந்திழுக்கும்</i> சரியான இணக்கத்தை உருவாக்குகிறது.</p>
      <br/>
      <p>ஒவ்வொரு கடியும் வெளிப்புறத்தில் <b>மொறுமொறுப்பான அமைப்பை</b> வழங்குகிறது, அதே நேரத்தில் உள்ளே <strong>சாறுள்ள மற்றும் மென்மையான</strong> தன்மையை பராமரிக்கிறது. மதிய உணவு அல்லது இரவு உணவிற்கு ஏற்றது, இந்த உணவு ஒருபோதும் <b>ஏமாற்றமளிக்காத பிரபலமானது</b>.</p>
    ''',
  };

  /// Change language
  void changeLanguage(String lang) {
    if (sampleData.containsKey(lang)) {
      htmlContent.value = sampleData[lang]!;
      isExpanded.value = false; // Reset expansion when changing language
    }
  }

  /// Update HTML content from custom input
  void updateHtmlContent(String newHtml) {
    if (newHtml.trim().isNotEmpty) {
      htmlContent.value = newHtml;
      isExpanded.value = false; // Reset expansion when updating content
    }
  }

  /// Toggle the expansion state
  void toggleExpansion() {
    isExpanded.value = !isExpanded.value;
  }
}
