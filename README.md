# Rich Text Expander POC

A Flutter POC (Proof of Concept) demonstrating expandable HTML-formatted text with inline "Read more" functionality and multi-language support.

## Features

- ✅ **Inline "Read more"** - Shows "... Read more" directly after truncated text (like social media posts)
- ✅ **Multi-language Support** - English, Chinese (中文), Thai (ไทย), Arabic (العربية), Tamil (தமிழ்)
- ✅ **HTML Parsing** - Supports `<b>`, `<strong>`, `<i>`, `<em>`, `<u>`, `<p>`, `<br/>` tags
- ✅ **GetX State Management** - Reactive UI updates with minimal boilerplate
- ✅ **Editable HTML Input** - Test custom HTML content directly in the app
- ✅ **Smooth Animations** - Expand/collapse with smooth transitions

## Getting Started

### Prerequisites

- Flutter SDK (^3.7.2)
- Dart SDK

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd richtext

# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Usage

1. **Language Switching** - Tap language filter chips to switch between different languages
2. **Expand/Collapse** - Click "Read more" to expand full text, "Read less" to collapse
3. **Custom HTML** - Scroll down to "Edit Raw HTML Content" section to test your own HTML

## API Integration

This POC includes sample JSON responses for API integration. See documentation:

- **[API_DOCUMENTATION.md](./API_DOCUMENTATION.md)** - Complete API format specification
- **[SAMPLE_API_RESPONSES.json](./SAMPLE_API_RESPONSES.json)** - Ready-to-use JSON examples

### Example API Response

```json
{
  "status": "success",
  "data": {
    "description": "<p>A refreshing blend of <b>chicken</b> and soft grain rice...</p>"
  }
}
```

## Project Structure

```
lib/
├── main.dart                           # App entry point
├── controllers/
│   └── rich_text_controller.dart       # GetX controller
├── screens/
│   └── rich_text_screen.dart           # Main screen
└── widgets/
    └── expandable_html_text.dart       # Custom expandable widget
```

## Dependencies

- `get: ^4.6.6` - State management
- `flutter_html: ^3.0.0` - HTML rendering
- `html: ^0.15.6` - HTML parsing

## Documentation

- **[CLAUDE.md](./CLAUDE.md)** - Development guide for AI assistants
- **[API_DOCUMENTATION.md](./API_DOCUMENTATION.md)** - API integration guide
- **[SAMPLE_API_RESPONSES.json](./SAMPLE_API_RESPONSES.json)** - JSON examples

## License

This project is a POC and is provided as-is for demonstration purposes.
