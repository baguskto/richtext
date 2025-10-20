import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/rich_text_controller.dart';
import '../widgets/expandable_html_text.dart';

class RichTextScreen extends StatelessWidget {
  const RichTextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RichTextController controller = Get.put(RichTextController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rich Text with HTML'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Loading content from API...'),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Rich Text Expander POC',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Inline "Read more" with multi-language support',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),

              // Language Selector
              Card(
                elevation: 2,
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.language, color: Colors.blue.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Select Language',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildLanguageChip(
                            context,
                            'English',
                            'english',
                            controller,
                          ),
                          _buildLanguageChip(
                            context,
                            '中文 (Chinese)',
                            'chinese',
                            controller,
                          ),
                          _buildLanguageChip(
                            context,
                            'ไทย (Thai)',
                            'thai',
                            controller,
                          ),
                          _buildLanguageChip(
                            context,
                            'العربية (Arabic)',
                            'arabic',
                            controller,
                          ),
                          _buildLanguageChip(
                            context,
                            'தமிழ் (Tamil)',
                            'tamil',
                            controller,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Main Content Card with Expandable Text
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.restaurant_menu,
                            color: Colors.orange.shade700,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Food Description',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.orange.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Obx(() {
                        return ExpandableHtmlText(
                          htmlContent: controller.htmlContent.value,
                          isExpanded: controller.isExpanded.value,
                          onToggle: controller.toggleExpansion,
                          maxLines: controller.maxLines,
                          defaultStyle: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            height: 1.5,
                          ),
                          linkColor: Colors.purple,
                        );
                      }),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Features Card
              Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Features',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureItem('✓ Inline "Read more" after ellipsis'),
                      _buildFeatureItem('✓ Multi-language support (English, Chinese, Thai, Arabic, Tamil)'),
                      _buildFeatureItem('✓ HTML parsing with bold, italic, underline'),
                      _buildFeatureItem('✓ Smooth expand/collapse animation'),
                      _buildFeatureItem('✓ GetX reactive state management'),
                      _buildFeatureItem('✓ Custom text truncation logic'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Raw HTML Input
              Card(
                color: Colors.grey.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.edit_note, color: Colors.grey.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Edit Raw HTML Content',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Paste or edit HTML content below and click "Apply" to preview',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Obx(() {
                        final textController = TextEditingController(
                          text: controller.htmlContent.value,
                        );

                        return Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: TextField(
                                controller: textController,
                                maxLines: 8,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'monospace',
                                  color: Colors.grey.shade800,
                                ),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Enter HTML content here...',
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  controller.updateHtmlContent(textController.text);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('HTML content updated!'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.check_circle),
                                label: const Text('Apply HTML'),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildLanguageChip(
    BuildContext context,
    String label,
    String langCode,
    RichTextController controller,
  ) {
    return Obx(() {
      final isSelected = controller.htmlContent.value ==
          controller.sampleData[langCode];

      return FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            controller.changeLanguage(langCode);
          }
        },
        selectedColor: Colors.blue.shade200,
        checkmarkColor: Colors.blue.shade700,
        labelStyle: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.blue.shade700 : Colors.black87,
        ),
      );
    });
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
