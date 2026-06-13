// employee_provider.dart
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'employee_model.dart';

class EmployeeProvider with ChangeNotifier {
  Employee? _employee;
  bool _isLoading = false;
  String _error = '';

  Employee? get employee => _employee;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchEmployeeDetails(String employeeId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://api.vblp-outsourcing.com/getEmployeeDetails'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          '_id': employeeId,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        _employee = Employee.fromJson(data);
        _error = '';
      } else {
        _error = 'Failed to load employee details: ${response.statusCode}';
        _employee = null;
      }
    } catch (e) {
      _error = 'Error fetching employee details: $e';
      _employee = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}