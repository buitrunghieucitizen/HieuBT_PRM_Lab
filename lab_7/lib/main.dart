import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 7 - Signup Form',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SignupScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  // Biến lưu trữ dữ liệu
  String _name = '';
  String _email = '';
  String _password = '';
  String _confirmPassword = '';

  // Biến trạng thái loading cho async
  bool _isCheckingEmail = false;

  // Quản lý focus
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  // Hàm validate bắt buộc nhập
  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Hàm validate email
  String? _validateEmail(String? value) {
    final requiredCheck = _validateRequired(value, 'Email');
    if (requiredCheck != null) return requiredCheck;

    if (!value!.contains('@') || !value.contains('.')) {
      return 'Enter a valid email';
    }
    return null;
  }

  // Hàm validate password
  String? _validatePassword(String? value) {
    final requiredCheck = _validateRequired(value, 'Password');
    if (requiredCheck != null) return requiredCheck;

    if (value!.length < 8) {
      return 'Minimum 8 characters';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Must contain at least 1 digit';
    }
    return null;
  }

  // Hàm validate xác nhận password
  String? _validateConfirmPassword(String? value) {
    final requiredCheck = _validateRequired(value, 'Confirm Password');
    if (requiredCheck != null) return requiredCheck;

    if (value != _password) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Hàm xử lý submit form
  Future<void> _submit() async {
    // 1. Chạy validation đồng bộ trước
    if (!_formKey.currentState!.validate()) {
      return;
    }

    _formKey.currentState!.save();

    // 2. Bắt đầu async validation (Lab 7.4)
    setState(() {
      _isCheckingEmail = true;
    });

    // Giả lập gọi API mất 2 giây
    await Future.delayed(const Duration(seconds: 2));

    // Dù kết quả thế nào thì cũng cập nhật lại trạng thái
    setState(() {
      _isCheckingEmail = false;
    });

    // Luật giả định: Nếu email bắt đầu bằng "taken"
    if (_email.trim().toLowerCase().startsWith('taken')) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This email is already taken'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // 3. Xử lý thành công
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Signup successful!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Ẩn bàn phím khi bấm ra ngoài
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Signup'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Full Name
                  TextFormField(
                    focusNode: _nameFocusNode,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_emailFocusNode);
                    },
                    validator: (value) => _validateRequired(value, 'Full Name'),
                    onSaved: (value) => _name = value ?? '',
                  ),
                  const SizedBox(height: 16),

                  // Email
                  TextFormField(
                    focusNode: _emailFocusNode,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_passwordFocusNode);
                    },
                    validator: _validateEmail,
                    onSaved: (value) => _email = value ?? '',
                  ),
                  const SizedBox(height: 16),

                  // Password
                  TextFormField(
                    focusNode: _passwordFocusNode,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    onChanged: (value) {
                      // Lưu lại giá trị password khi gõ để hàm confirm so sánh đúng theo thời gian thực
                      _password = value;
                    },
                    onFieldSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(_confirmPasswordFocusNode);
                    },
                    validator: _validatePassword,
                    onSaved: (value) => _password = value ?? '',
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password
                  TextFormField(
                    focusNode: _confirmPasswordFocusNode,
                    decoration: const InputDecoration(
                      labelText: 'Confirm Password',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      _submit(); // Gọi submit khi nhấn done ở trường cuối
                    },
                    validator: _validateConfirmPassword,
                    onSaved: (value) => _confirmPassword = value ?? '',
                  ),
                  const SizedBox(height: 24),

                  // Submit Button
                  ElevatedButton(
                    onPressed: _isCheckingEmail ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _isCheckingEmail
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Submit', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
