import 'package:flutter/material.dart';

enum TemplateFieldType {
  textfield,
  textarea,
  dropdown,
  imagePicker,
  colorPicker,
  number,
}

class TemplateField {
  final String id;
  final String label;
  final TemplateFieldType type;
  final String? defaultValue;
  final List<String>? options; // For dropdown

  TemplateField({
    required this.id,
    required this.label,
    required this.type,
    this.defaultValue,
    this.options,
  });
}

class TemplateDefinition {
  final String id;
  final String name;
  final List<TemplateField> fields;

  TemplateDefinition({
    required this.id,
    required this.name,
    required this.fields,
  });
}

class TemplateProvider with ChangeNotifier {
  final List<TemplateDefinition> _templates = [
    TemplateDefinition(
      id: 'lower_third_simple',
      name: 'Lower Third - Simple',
      fields: [
        TemplateField(id: 'f0', label: 'Main Text', type: TemplateFieldType.textfield, defaultValue: 'Hello World!'),
        TemplateField(id: 'f1', label: 'Sub Text', type: TemplateFieldType.textfield, defaultValue: 'From Flutter'),
        TemplateField(id: 'bgColor', label: 'Background Color', type: TemplateFieldType.colorPicker, defaultValue: '#FF0000'),
      ],
    ),
    TemplateDefinition(
      id: 'full_screen_graphic',
      name: 'Full Screen Graphic',
      fields: [
        TemplateField(id: 'title', label: 'Title', type: TemplateFieldType.textfield),
        TemplateField(id: 'description', label: 'Description', type: TemplateFieldType.textarea),
        TemplateField(id: 'image', label: 'Image', type: TemplateFieldType.imagePicker),
        TemplateField(
          id: 'align',
          label: 'Alignment',
          type: TemplateFieldType.dropdown,
          options: ['Left', 'Center', 'Right'],
          defaultValue: 'Center',
        ),
      ],
    ),
  ];

  List<TemplateDefinition> get templates => _templates;

  TemplateDefinition? getTemplateById(String id) {
    return _templates.firstWhere((template) => template.id == id);
  }
}
