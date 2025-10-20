# Rich Text Expander - API Documentation

## Overview

This document describes the expected JSON format for HTML content that will be used with the Rich Text Expander POC. The application can parse and display HTML content from API responses with expandable/collapsible functionality.

---

## JSON Response Format

### Single Item Response

```json
{
  "status": "success",
  "data": {
    "id": "item_001",
    "title": "Golden Fried Chicken Rice",
    "description": "<p>A refreshing blend of <b>chicken</b> and soft grain rice with egg that are deep fried into <b>golden perfection</b>. This delicious meal combines the savory taste of tender chicken with the subtle sweetness of egg-fried rice, creating a perfect harmony of flavors that will tantalize your taste buds.</p><br/><p>Each bite offers a <i>crispy texture</i> on the outside while maintaining a <b>juicy and tender</b> interior. Perfect for lunch or dinner, this dish is a <strong>crowd favorite</strong> that never disappoints.</p>",
    "language": "en",
    "created_at": "2025-01-15T10:30:00Z"
  }
}
```

### Multiple Items Response (List)

```json
{
  "status": "success",
  "data": [
    {
      "id": "item_001",
      "title": "Golden Fried Chicken Rice",
      "description": "<p>A refreshing blend of <b>chicken</b> and soft grain rice with egg that are deep fried into <b>golden perfection</b>. This delicious meal combines the savory taste of tender chicken with the subtle sweetness of egg-fried rice, creating a perfect harmony of flavors that will tantalize your taste buds.</p><br/><p>Each bite offers a <i>crispy texture</i> on the outside while maintaining a <b>juicy and tender</b> interior. Perfect for lunch or dinner, this dish is a <strong>crowd favorite</strong> that never disappoints.</p>",
      "language": "en"
    },
    {
      "id": "item_002",
      "title": "鸡肉炒饭",
      "description": "<p>这是一道令人耳目一新的<b>鸡肉</b>和软糯米饭配鸡蛋的完美组合，经过油炸达到<b>金黄酥脆</b>的完美状态。这道美味的菜肴将嫩滑的鸡肉与蛋炒饭的微妙甜味相结合，创造出完美的<i>风味和谐</i>，让您的味蕾得到极大的满足。</p><br/><p>每一口都能感受到外层的<b>酥脆口感</b>，同时保持内部的<strong>多汁嫩滑</strong>。无论是午餐还是晚餐，这道菜都是一道<b>永不让人失望</b>的受欢迎美食。</p>",
      "language": "zh"
    },
    {
      "id": "item_003",
      "title": "ข้าวผัดไก่ทอด",
      "description": "<p>การผสมผสานที่สดชื่นของ<b>ไก่</b>และข้าวเมล็ดนุ่มกับไข่ที่ทอดจนได้<b>ความสมบูรณ์แบบสีทอง</b> อาหารแสนอร่อยนี้ผสมผสานรสชาติเข้มข้นของไก่นุ่มกับความหวานละมุนของข้าวผัดไข่ สร้างความ<i>กลมกล่อมของรสชาติ</i>ที่จะทำให้ลิ้นของคุณตื่นเต้น</p><br/><p>ทุกคำมี<b>เนื้อสัมผัสที่กรอบ</b>ด้านนอกในขณะที่รักษา<strong>ความนุ่มและชุ่มฉ่ำ</strong>ภายใน เหมาะสำหรับอาหารกลางวันหรืออาหารเย็น จานนี้เป็น<b>เมนูยอดนิยม</b>ที่ไม่เคยทำให้ผิดหวัง</p>",
      "language": "th"
    }
  ]
}
```

---

## Supported HTML Tags

The application supports the following HTML tags:

| Tag | Description | Example |
|-----|-------------|---------|
| `<b>`, `<strong>` | Bold text | `<b>bold text</b>` |
| `<i>`, `<em>` | Italic text | `<i>italic text</i>` |
| `<u>` | Underlined text | `<u>underlined text</u>` |
| `<p>` | Paragraph | `<p>paragraph text</p>` |
| `<br/>` | Line break | `First line<br/>Second line` |

---

## Language Support

The application supports multiple languages with proper character rendering:

| Language Code | Language Name | Example Text |
|---------------|---------------|--------------|
| `en` | English | A refreshing blend of chicken... |
| `zh` | Chinese (中文) | 这是一道令人耳目一新的鸡肉... |
| `th` | Thai (ไทย) | การผสมผสานที่สดชื่นของไก่... |
| `ar` | Arabic (العربية) | مزيج منعش من الدجاج... |
| `ta` | Tamil (தமிழ்) | கோழி மற்றும் முட்டையுடன்... |

---

## Sample JSON Responses by Language

### English

```json
{
  "status": "success",
  "data": {
    "description": "<p>A refreshing blend of <b>chicken</b> and soft grain rice with egg that are deep fried into <b>golden perfection</b>. This delicious meal combines the savory taste of tender chicken with the subtle sweetness of egg-fried rice, creating a perfect harmony of flavors that will tantalize your taste buds.</p><br/><p>Each bite offers a <i>crispy texture</i> on the outside while maintaining a <b>juicy and tender</b> interior. Perfect for lunch or dinner, this dish is a <strong>crowd favorite</strong> that never disappoints.</p>",
    "language": "en"
  }
}
```

### Chinese (中文)

```json
{
  "status": "success",
  "data": {
    "description": "<p>这是一道令人耳目一新的<b>鸡肉</b>和软糯米饭配鸡蛋的完美组合，经过油炸达到<b>金黄酥脆</b>的完美状态。这道美味的菜肴将嫩滑的鸡肉与蛋炒饭的微妙甜味相结合，创造出完美的<i>风味和谐</i>，让您的味蕾得到极大的满足。</p><br/><p>每一口都能感受到外层的<b>酥脆口感</b>，同时保持内部的<strong>多汁嫩滑</strong>。无论是午餐还是晚餐，这道菜都是一道<b>永不让人失望</b>的受欢迎美食。</p>",
    "language": "zh"
  }
}
```

### Thai (ไทย)

```json
{
  "status": "success",
  "data": {
    "description": "<p>การผสมผสานที่สดชื่นของ<b>ไก่</b>และข้าวเมล็ดนุ่มกับไข่ที่ทอดจนได้<b>ความสมบูรณ์แบบสีทอง</b> อาหารแสนอร่อยนี้ผสมผสานรสชาติเข้มข้นของไก่นุ่มกับความหวานละมุนของข้าวผัดไข่ สร้างความ<i>กลมกล่อมของรสชาติ</i>ที่จะทำให้ลิ้นของคุณตื่นเต้น</p><br/><p>ทุกคำมี<b>เนื้อสัมผัสที่กรอบ</b>ด้านนอกในขณะที่รักษา<strong>ความนุ่มและชุ่มฉ่ำ</strong>ภายใน เหมาะสำหรับอาหารกลางวันหรืออาหารเย็น จานนี้เป็น<b>เมนูยอดนิยม</b>ที่ไม่เคยทำให้ผิดหวัง</p>",
    "language": "th"
  }
}
```

### Arabic (العربية)

```json
{
  "status": "success",
  "data": {
    "description": "<p>مزيج منعش من <b>الدجاج</b> والأرز الحبوب الناعمة مع البيض المقلي إلى <b>الكمال الذهبي</b>. تجمع هذه الوجبة اللذيذة بين المذاق اللذيذ للدجاج الطري والحلاوة الخفية للأرز المقلي بالبيض، مما يخلق <i>تناغماً مثالياً من النكهات</i> التي ستثير براعم التذوق لديك.</p><br/><p>كل قضمة تقدم <b>نسيجاً مقرمشاً</b> من الخارج مع الحفاظ على داخل <strong>عصير وطري</strong>. مثالية للغداء أو العشاء، هذا الطبق هو <b>المفضل</b> الذي لا يخيب الآمال أبداً.</p>",
    "language": "ar"
  }
}
```

### Tamil (தமிழ்)

```json
{
  "status": "success",
  "data": {
    "description": "<p><b>கோழி</b> மற்றும் முட்டையுடன் கூடிய மென்மையான தானிய அரிசியின் புத்துணர்ச்சியூட்டும் கலவை <b>தங்க நிறத்தில்</b> வறுக்கப்பட்டுள்ளது. இந்த சுவையான உணவு மென்மையான கோழியின் சுவையை முட்டை வறுத்த சாதத்தின் மெல்லிய இனிப்புடன் இணைத்து, உங்கள் சுவை மொட்டுகளை <i>கவர்ந்திழுக்கும்</i> சரியான இணக்கத்தை உருவாக்குகிறது.</p><br/><p>ஒவ்வொரு கடியும் வெளிப்புறத்தில் <b>மொறுமொறுப்பான அமைப்பை</b> வழங்குகிறது, அதே நேரத்தில் உள்ளே <strong>சாறுள்ள மற்றும் மென்மையான</strong> தன்மையை பராமரிக்கிறது. மதிய உணவு அல்லது இரவு உணவிற்கு ஏற்றது, இந்த உணவு ஒருபோதும் <b>ஏமாற்றமளிக்காத பிரபலமானது</b>.</p>",
    "language": "ta"
  }
}
```

---

## Complex Example with Mixed HTML

```json
{
  "status": "success",
  "data": {
    "title": "Special Menu Item",
    "description": "<p>This is a <b>special dish</b> that features <i>multiple ingredients</i> carefully selected for <u>maximum flavor</u>.</p><br/><p>The preparation involves <strong>three key steps</strong>:</p><br/><p>1. <b>Marinating</b> the chicken with <i>secret spices</i></p><p>2. <b>Cooking</b> at the <u>perfect temperature</u></p><p>3. <b>Serving</b> with <i>fresh garnishes</i></p><br/><p>The result is a dish that is <strong>absolutely delicious</strong> and <em>memorable</em>!</p>",
    "price": 12.99,
    "currency": "USD",
    "language": "en"
  }
}
```

---

## Error Response Format

```json
{
  "status": "error",
  "message": "Content not found",
  "code": 404
}
```

---

## Usage in Flutter Application

### Parsing JSON Response

```dart
import 'dart:convert';

// Parse single item
Map<String, dynamic> jsonResponse = jsonDecode(responseBody);
String htmlContent = jsonResponse['data']['description'];

// Use with controller
controller.updateHtmlContent(htmlContent);

// Parse list of items
List<dynamic> items = jsonResponse['data'];
for (var item in items) {
  String description = item['description'];
  String language = item['language'];
  // Process each item
}
```

### Example API Integration

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<void> fetchContentFromAPI() async {
  try {
    final response = await http.get(
      Uri.parse('https://api.example.com/content/item_001'),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final htmlContent = jsonData['data']['description'];

      // Update controller
      controller.updateHtmlContent(htmlContent);
    } else {
      throw Exception('Failed to load content');
    }
  } catch (e) {
    print('Error fetching content: $e');
  }
}
```

---

## Best Practices

1. **Always encode HTML properly** - Ensure special characters are properly encoded in JSON
2. **Keep HTML simple** - Stick to supported tags for consistent rendering
3. **Test with different languages** - Verify content displays correctly across all character sets
4. **Provide fallback content** - Always have default content in case API fails
5. **Use UTF-8 encoding** - Ensure proper character encoding for international languages
6. **Validate HTML structure** - Ensure all tags are properly closed
7. **Keep descriptions concise** - Expandable text works best with 2-5 paragraphs

---

## Testing with cURL

### Test English Content
```bash
curl -X GET "https://api.example.com/content/item_001" \
  -H "Content-Type: application/json"
```

### Test Chinese Content
```bash
curl -X GET "https://api.example.com/content/item_002" \
  -H "Content-Type: application/json"
```

---

## Notes

- All HTML content should be properly escaped in JSON
- Use UTF-8 encoding for all responses
- The `description` field is required and should contain valid HTML
- Line breaks should use `<br/>` (self-closing) for XHTML compatibility
- Nested tags are supported (e.g., `<p><b>Bold</b> and <i>Italic</i></p>`)
- Text without any tags will be displayed in default style

---

## Contact & Support

For questions or issues with the API format, please refer to the main documentation or contact the development team.
