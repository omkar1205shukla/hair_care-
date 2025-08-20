import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

class HairProfileScreen extends StatefulWidget {
  const HairProfileScreen({super.key});

  @override
  State<HairProfileScreen> createState() => _HairProfileScreenState();
}

class _HairProfileScreenState extends State<HairProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // Read-only profile fields
  String name = 'Omkar Shukla';
  String age = '28';
  String gender = 'Male';

  // Form fields
  String? nationalityCountry;
  String? nationalityState;
  String? locationCountry;
  String? locationState;
  String? workEnvironment;
  List<String> familyHistory = [];
  String? foodHabit;

  final List<String> workOptions = ['Indoor', 'Outdoor', 'Field Work'];
  final List<String> familyOptions = [
    'Early Baldness',
    'Early White Hair',
    'Hair Loss',
  ];
  final List<String> foodOptions = [
    'Vegetarian',
    'Non-Vegetarian',
    'Junk Intake',
    'Protein-Rich Diet'
  ];

  final Map<String, List<String>> countryStateMap = {
    'India': ['Maharashtra', 'Delhi', 'Karnataka'],
    'USA': ['California', 'Texas', 'New York'],
    'UK': ['England', 'Scotland', 'Wales'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hair Profile Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _readOnlyField('Name', name),
              const SizedBox(height: 12),
              _readOnlyField('Age', age),
              const SizedBox(height: 12),
              _readOnlyField('Gender', gender),
              const SizedBox(height: 20),

              // NATIONALITY SECTION
              const Text('Nationality',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownSearch<String>(
                items: countryStateMap.keys.toList(),
                selectedItem: nationalityCountry,
                dropdownDecoratorProps: const DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select Country",
                    border: OutlineInputBorder(),
                  ),
                ),
                popupProps: const PopupProps.menu(showSearchBox: true),
                onChanged: (val) {
                  setState(() {
                    nationalityCountry = val;
                    nationalityState = null;
                  });
                },
                validator: (val) =>
                    val == null ? 'Please select country' : null,
              ),
              const SizedBox(height: 10),
              DropdownSearch<String>(
                items: nationalityCountry != null
                    ? countryStateMap[nationalityCountry!] ?? []
                    : [],
                selectedItem: nationalityState,
                dropdownDecoratorProps: const DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select State",
                    border: OutlineInputBorder(),
                  ),
                ),
                popupProps: const PopupProps.menu(showSearchBox: true),
                onChanged: (val) {
                  setState(() {
                    nationalityState = val;
                  });
                },
                validator: (val) => val == null ? 'Please select state' : null,
              ),

              const SizedBox(height: 20),

              // LOCATION SECTION
              const Text('Location',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownSearch<String>(
                items: countryStateMap.keys.toList(),
                selectedItem: locationCountry,
                dropdownDecoratorProps: const DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select Country",
                    border: OutlineInputBorder(),
                  ),
                ),
                popupProps: const PopupProps.menu(showSearchBox: true),
                onChanged: (val) {
                  setState(() {
                    locationCountry = val;
                    locationState = null;
                  });
                },
                validator: (val) =>
                    val == null ? 'Please select country' : null,
              ),
              const SizedBox(height: 10),
              DropdownSearch<String>(
                items: locationCountry != null
                    ? countryStateMap[locationCountry!] ?? []
                    : [],
                selectedItem: locationState,
                dropdownDecoratorProps: const DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select State",
                    border: OutlineInputBorder(),
                  ),
                ),
                popupProps: const PopupProps.menu(showSearchBox: true),
                onChanged: (val) {
                  setState(() {
                    locationState = val;
                  });
                },
                validator: (val) => val == null ? 'Please select state' : null,
              ),

              const SizedBox(height: 20),

              _dropdownField(
                label: 'Work Environment',
                value: workEnvironment,
                items: workOptions,
                onChanged: (val) => setState(() => workEnvironment = val),
              ),
              const SizedBox(height: 12),

              _multiSelectField('Family History', familyOptions, familyHistory),
              const SizedBox(height: 12),

              _dropdownField(
                label: 'Food Habit',
                value: foodHabit,
                items: foodOptions,
                onChanged: (val) => setState(() => foodHabit = val),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F54),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _dropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items:
          items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
      validator: (val) => val == null ? 'Please select $label' : null,
    );
  }

  Widget _multiSelectField(
      String label, List<String> options, List<String> selected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ...options.map((opt) {
          return CheckboxListTile(
            title: Text(opt),
            value: selected.contains(opt),
            onChanged: (val) {
              setState(() {
                val! ? selected.add(opt) : selected.remove(opt);
              });
            },
          );
        }),
      ],
    );
  }

  Widget _readOnlyField(String label, String value) {
    return TextFormField(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      readOnly: true,
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() &&
        nationalityCountry != null &&
        nationalityState != null &&
        locationCountry != null &&
        locationState != null &&
        workEnvironment != null &&
        foodHabit != null &&
        familyHistory.isNotEmpty) {
      Navigator.pushNamed(context, '/quiz');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all the fields')),
      );
    }
  }
}
