import 'package:flutter/material.dart';
import 'package:gpa_calculator/widgets/highest_gpa/gpa_container.dart';

class CaluclationInfo extends StatefulWidget {
  const CaluclationInfo({super.key});
  @override
  State<CaluclationInfo> createState() => _CaluclationInfoState();
}

class _CaluclationInfoState extends State<CaluclationInfo> {
  final _formKey = GlobalKey<FormState>();
  final _planCreditsController = TextEditingController();
  final _passedCreditsController = TextEditingController();
  final _currentGpaController = TextEditingController();
  late double _planCredits, _passedCredits, _gpa, _result, _remindedHours;
  bool _isShowResult = false;
  void _calculate() {
    bool isValid = _formKey.currentState!.validate();
    if (isValid) {
      _formKey.currentState!.save();
      setState(() {
        _remindedHours = _planCredits - _passedCredits;
        _result =
            ((_gpa * _passedCredits) + (_remindedHours * 4)) / _planCredits;
        _isShowResult = true;
      });
    }
  }

  @override
  void dispose() {
    _planCreditsController.dispose();
    _passedCreditsController.dispose();
    _currentGpaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(label: Text('Plan Credits')),
                controller: _planCreditsController,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: false,
                ),
                validator: (value) {
                  if (value == '') {
                    return 'Please enter Plan Credits!';
                  }
                  return null;
                },
                onSaved: (newValue) => _planCredits = double.parse(newValue!),
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  label: Text('Passed Credits'),
                ),
                controller: _passedCreditsController,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: false,
                ),
                validator: (value) {
                  if (value == '') {
                    return 'Please enter Passed Credits!';
                  }
                  if (_planCreditsController.text != '') {
                    double planCredits = double.parse(
                      _planCreditsController.text,
                    );
                    double passedCredits = double.parse(
                      _passedCreditsController.text,
                    );
                    if (passedCredits > planCredits) {
                      return 'The Plan Credits must be greater than Passed Credits!';
                    }
                  }
                  return null;
                },
                onSaved: (newValue) => _passedCredits = double.parse(newValue!),
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(label: Text('Current GPA')),
                controller: _currentGpaController,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: false,
                ),
                validator: (value) {
                  if (value == '') {
                    return 'Please enter Passed Current GPA!';
                  }
                  double gpa = double.parse(_currentGpaController.text);
                  if (gpa > 4) {
                    return 'Enter valid GPA!';
                  }
                  return null;
                },
                onSaved: (newValue) => _gpa = double.parse(newValue!),
              ),
              const SizedBox(height: 20),
              if (_isShowResult)
                GpaContainer(gpa: _result, remindedHours: _remindedHours),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Back'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _calculate,
                    child: const Text('Calculate'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
