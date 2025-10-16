import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:kifiya_dynamic_form_render_engine/kifiya_dynamic_form_render_engine.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock JSON (can also be fetched from an API)
    const jsonString = '''
{
  "title": "Employee Onboarding Form",
  "fields": [
    {
      "id": "fullName",
      "type": "text",
      "label": "Full Name",
      "required": true
    },
    {
      "id": "department",
      "type": "dropdown",
      "label": "Department",
      "required": true,
      "options": ["Engineering", "Marketing", "Sales", "HR"]
    },
    {
      "id": "employmentType",
      "type": "radio",
      "label": "Employment Type",
      "required": true,
      "options": ["Full-Time", "Part-Time", "Contract"]
    },
    {
      "id": "supervisorName",
      "type": "text",
      "label": "Supervisor's Name",
      "required": true,
      "dependsOn": "employmentType",
      "visibleWhenEquals": "Full-Time"
    },
    {
      "id": "hasPreviousExperience",
      "type": "radio",
      "label": "Previous Work Experience",
      "required": true,
      "options": ["Yes", "No"]
    },
    {
      "id": "previousCompany",
      "type": "text",
      "label": "Previous Company Name",
      "required": false,
      "dependsOn": "hasPreviousExperience",
      "visibleWhenEquals": "Yes"
    },
    {
      "id": "officeLocation",
      "type": "dropdown",
      "label": "Office Location",
      "required": false,
      "options": ["New York", "London", "San Francisco", "Remote"],
      "dependsOn": "employmentType",
      "visibleWhenEquals": "Full-Time"
    },
    {
      "id": "startDate",
      "type": "text",
      "label": "Start Date",
      "required": true
    }
  ]
}
    ''';

    final formSchema = FormSchema.fromJson(jsonDecode(jsonString));

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Employee Onboarding Form")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: DynamicForm(
              schema: formSchema,
              onSubmit: (values) {
                debugPrint("Form Values: $values");
              },
            ),
          ),
        ),
      ),
    );
  }
}