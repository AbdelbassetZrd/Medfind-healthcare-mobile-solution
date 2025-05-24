import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import 'package:medifind/presentation/widgets/Editprofilewidget.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/services/Authservice.dart';
import 'package:medifind/static/color.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    Key? key,
  }) : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  final ApiService apiService = ApiService();
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final token = await AuthService2().getToken();
      if (token == null) {
        throw Exception('No token found');
      }

      final responseData = await apiService.getUserProfile(token);
      final userData = responseData['data']['data'];

      setState(() {
        _firstNameController.text = userData['Firstname'] ?? '';
        _lastNameController.text = userData['Lastname'] ?? '';
        _emailController.text = userData['email'] ?? '';
        _isLoading = false;
      });
    } catch (e) {
      print("Failed to load profile: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load user profile")),
      );

      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color1,
      appBar: AppBar(
        iconTheme: IconThemeData(size: 30, color: Colors.white),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.menu))],
        leading: IconButton(
          onPressed: () async {
            bool? shouldLogout = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Confirm Logout'),
                content: Text('Are you sure you want to log out?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text('Cancel',
                        style: TextStyle(color: AppColor.color6)),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text('Logout',
                        style: TextStyle(color: AppColor.color1)),
                  ),
                ],
              ),
            );
            if (shouldLogout == true) {
              final authService = AuthService2();
              await authService.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Signin()),
                (Route<dynamic> route) => false,
              );
            }
          },
          icon: Icon(Icons.login_outlined),
        ),
        backgroundColor: AppColor.color6,
        elevation: 0,
        title: Text('Profile',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: const Color(0xFFD4E2F9),
                          child: Text(
                            (_firstNameController.text.isNotEmpty
                                        ? _firstNameController.text[0]
                                        : '')
                                    .toUpperCase() +
                                (_lastNameController.text.isNotEmpty
                                        ? _lastNameController.text[0]
                                        : '')
                                    .toUpperCase(),
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3B82F6),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildCard(
                        "Personal Information",
                        Column(
                          children: [
                            CustomTextField(
                                controller: _firstNameController,
                                label: "First Name",
                                icon: Icons.person_outline),
                            const SizedBox(height: 16),
                            CustomTextField(
                                controller: _lastNameController,
                                label: "Last Name",
                                icon: Icons.person_outline),
                            const SizedBox(height: 16),
                            CustomTextField(
                                controller: _emailController,
                                label: "Email",
                                icon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress),
                            const SizedBox(height: 16),
                            CustomTextField(
                                controller: _phoneController,
                                label: "Phone Number",
                                icon: Icons.phone_outlined,
                                keyboardType: TextInputType.phone),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildCard(
                        "Change Password",
                        Column(
                          children: [
                            PasswordField(
                                controller: _currentPasswordController,
                                label: "Current Password",
                                obscureText: _obscureCurrentPassword,
                                onToggle: () => setState(() =>
                                    _obscureCurrentPassword =
                                        !_obscureCurrentPassword)),
                            const SizedBox(height: 16),
                            PasswordField(
                                controller: _newPasswordController,
                                label: "New Password",
                                obscureText: _obscureNewPassword,
                                onToggle: () => setState(() =>
                                    _obscureNewPassword =
                                        !_obscureNewPassword)),
                            const SizedBox(height: 16),
                            PasswordField(
                                controller: _confirmPasswordController,
                                label: "Confirm Password",
                                obscureText: _obscureConfirmPassword,
                                onToggle: () => setState(() =>
                                    _obscureConfirmPassword =
                                        !_obscureConfirmPassword)),
                            Tbotton(
                                color: AppColor.color6,
                                text: "forgot passwrod!",
                                navigation: () {}),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Profile updated successfully')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.color6,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Save Changes',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildCard(String title, Widget content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Color(0xFF1A365D),
                  fontSize: 18,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }
}
