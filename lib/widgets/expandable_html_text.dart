import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as dom;

class ExpandableHtmlText extends StatelessWidget {
  final String htmlContent;
  final bool isExpanded;
  final VoidCallback onToggle;
  final int maxLines;
  final TextStyle? defaultStyle;
  final Color linkColor;

  const ExpandableHtmlText({
    super.key,
    required this.htmlContent,
    required this.isExpanded,
    required this.onToggle,
    this.maxLines = 3,
    this.defaultStyle,
    this.linkColor = Colors.purple,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = defaultStyle ??
        const TextStyle(
          fontSize: 14,
          color: Colors.black87,
        );

    // Parse HTML and convert to plain text with formatting info
    final plainText = _parseHtmlToText(htmlContent);
    final textSpans = _buildTextSpans(plainText, textStyle);

    if (isExpanded) {
      // Show full text with "Read less" at the end
      return RichText(
        text: TextSpan(
          children: [
            ...textSpans,
            TextSpan(text: ' '),
            TextSpan(
              text: 'Read less',
              style: textStyle.copyWith(
                color: linkColor,
                fontWeight: FontWeight.bold,
              ),
              recognizer: TapGestureRecognizer()..onTap = onToggle,
            ),
          ],
        ),
      );
    } else {
      // Show truncated text with "... Read more" inline
      return LayoutBuilder(
        builder: (context, constraints) {
          final textPainter = TextPainter(
            text: TextSpan(children: textSpans),
            maxLines: maxLines,
            textDirection: TextDirection.ltr,
          )..layout(maxWidth: constraints.maxWidth);

          if (!textPainter.didExceedMaxLines) {
            // Text fits within maxLines, no need for "Read more"
            return RichText(text: TextSpan(children: textSpans));
          }

          // Calculate position for ellipsis and "Read more"
          final ellipsisText = '... ';
          final readMoreText = 'Read more';

          final readMoreTextPainter = TextPainter(
            text: TextSpan(
              children: [
                TextSpan(text: ellipsisText, style: textStyle),
                TextSpan(
                  text: readMoreText,
                  style: textStyle.copyWith(
                    color: linkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            textDirection: TextDirection.ltr,
          )..layout();

          final endPosition = textPainter.getPositionForOffset(
            Offset(
              constraints.maxWidth - readMoreTextPainter.width,
              textPainter.height,
            ),
          );

          final endOffset = textPainter.getOffsetBefore(endPosition.offset) ??
              endPosition.offset;

          // Build truncated text
          final truncatedSpans = _truncateTextSpans(
            textSpans,
            endOffset,
            textStyle,
          );

          return RichText(
            text: TextSpan(
              children: [
                ...truncatedSpans,
                TextSpan(
                  text: ellipsisText,
                  style: textStyle,
                ),
                TextSpan(
                  text: readMoreText,
                  style: textStyle.copyWith(
                    color: linkColor,
                    fontWeight: FontWeight.bold,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = onToggle,
                ),
              ],
            ),
          );
        },
      );
    }
  }

  List<TextSpan> _buildTextSpans(String text, TextStyle baseStyle) {
    final spans = <TextSpan>[];
    final doc = html_parser.parse(htmlContent);
    _processNode(doc.body!, spans, baseStyle);
    return spans;
  }

  void _processNode(
    dom.Node node,
    List<TextSpan> spans,
    TextStyle baseStyle,
  ) {
    if (node.nodeType == dom.Node.TEXT_NODE) {
      final text = node.text ?? '';
      if (text.trim().isNotEmpty) {
        spans.add(TextSpan(text: text, style: baseStyle));
      }
    } else if (node.nodeType == dom.Node.ELEMENT_NODE) {
      final element = node as dom.Element;
      final tagName = element.localName?.toLowerCase();

      TextStyle nodeStyle = baseStyle;

      switch (tagName) {
        case 'b':
        case 'strong':
          nodeStyle = baseStyle.copyWith(fontWeight: FontWeight.bold);
          break;
        case 'i':
        case 'em':
          nodeStyle = baseStyle.copyWith(fontStyle: FontStyle.italic);
          break;
        case 'u':
          nodeStyle = baseStyle.copyWith(decoration: TextDecoration.underline);
          break;
        case 'br':
          spans.add(TextSpan(text: '\n', style: baseStyle));
          return;
        case 'p':
          if (spans.isNotEmpty) {
            spans.add(TextSpan(text: ' ', style: baseStyle));
          }
          break;
      }

      for (var child in element.nodes) {
        _processNode(child, spans, nodeStyle);
      }
    }
  }

  String _parseHtmlToText(String html) {
    final doc = html_parser.parse(html);
    return doc.body?.text ?? '';
  }

  List<TextSpan> _truncateTextSpans(
    List<TextSpan> spans,
    int maxOffset,
    TextStyle baseStyle,
  ) {
    final truncated = <TextSpan>[];
    var currentOffset = 0;

    for (var span in spans) {
      final text = span.text ?? '';
      final endOffset = currentOffset + text.length;

      if (endOffset <= maxOffset) {
        truncated.add(span);
        currentOffset = endOffset;
      } else {
        final remainingLength = maxOffset - currentOffset;
        if (remainingLength > 0) {
          truncated.add(
            TextSpan(
              text: text.substring(0, remainingLength),
              style: span.style,
            ),
          );
        }
        break;
      }
    }

    return truncated;
  }
}
