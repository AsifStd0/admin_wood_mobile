import 'package:flutter/material.dart';
import 'package:wood_service_admin/core/theme/app_color.dart';
import 'package:wood_service_admin/Responsive/responsive_constants.dart';
import 'package:wood_service_admin/Responsive/responsive_utils.dart';
import 'package:wood_service_admin/view/widgets/custom_button.dart';
import 'package:wood_service_admin/view/widgets/custom_textfield.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: Colors.grey[700],
            size: AppResponsive.iconSize(context, AppIconSize.medium),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: AppResponsive.containerMaxWidth(context),
              ),
              child: Padding(
                padding: AppResponsive.paddingCustom(
                  context,
                  all: 24,
                  tablet: 32,
                  desktop: 40,
                ),
                child: Column(
                  children: [
                    // Header Section
                    _buildHeader(context),
                    SizedBox(
                      height: AppResponsive.spacing(
                        context,
                        AppSpacing.extraLarge,
                      ),
                    ),

                    if (!_emailSent) ...[
                      // Reset Form
                      CustomTextFormField(
                        textInputType: TextInputType.emailAddress,
                        onChanged: (_) {},
                        hintText: 'Email Address',
                        prefixIcon: Icon(
                          Icons.email,
                          size: AppResponsive.iconSize(
                            context,
                            AppIconSize.medium,
                          ),
                        ),
                      ),

                      SizedBox(
                        height: AppResponsive.spacing(
                          context,
                          AppSpacing.extraLarge,
                        ),
                      ),

                      // Send Button
                      CustomButtonUtils.login(
                        width: double.infinity,
                        backgroundColor: AppColors.bluePrimary,
                        onPressed: () {
                          _handleResetPassword();
                        },
                        title: 'Send Reset Link',
                      ),
                    ] else ...[
                      // Success Message
                      _buildSuccessMessage(context),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        // Icon
        Container(
          width: ResponsiveUtils.responsiveValue(
            context,
            mobile: 80.0,
            tablet: 90.0,
            desktop: 100.0,
          ),
          height: ResponsiveUtils.responsiveValue(
            context,
            mobile: 80.0,
            tablet: 90.0,
            desktop: 100.0,
          ),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.lock_reset_rounded,
            size: AppResponsive.iconSize(context, AppIconSize.extraLarge),
            color: Colors.orange,
          ),
        ),
        SizedBox(
          height: AppResponsive.spacing(context, AppSpacing.large),
        ),
        Text(
          'Forgot Password?',
          style: TextStyle(
            fontSize: AppResponsive.fontSize(context, AppFontSize.h1),
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(
          height: AppResponsive.spacing(context, AppSpacing.medium),
        ),
        Text(
          _emailSent
              ? 'Check your email for reset instructions'
              : 'Enter your email and we\'ll send you reset instructions',
          style: TextStyle(
            fontSize: AppResponsive.fontSize(context, AppFontSize.bodyLarge),
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSuccessMessage(BuildContext context) {
    return Container(
      padding: AppResponsive.paddingCustom(
        context,
        all: 24,
        tablet: 28,
        desktop: 32,
      ),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(
          AppResponsive.radius(context, AppRadius.large),
        ),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: AppResponsive.iconSize(context, AppIconSize.extraLarge),
            color: Colors.green,
          ),
          SizedBox(
            height: AppResponsive.spacing(context, AppSpacing.medium),
          ),
          Text(
            'Reset Link Sent!',
            style: TextStyle(
              fontSize: AppResponsive.fontSize(context, AppFontSize.h4),
              fontWeight: FontWeight.bold,
              color: Colors.green[800],
            ),
          ),
          SizedBox(
            height: AppResponsive.spacing(context, AppSpacing.small),
          ),
          Text(
            'We\'ve sent a password reset link to your email address. Please check your inbox.',
            style: TextStyle(
              fontSize: AppResponsive.fontSize(context, AppFontSize.bodyMedium),
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: AppResponsive.spacing(context, AppSpacing.medium),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.green,
                side: const BorderSide(color: Colors.green),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppResponsive.radius(context, AppRadius.medium),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: AppResponsive.spacing(
                    context,
                    AppSpacing.medium,
                  ),
                ),
              ),
              child: Text(
                'Back to Login',
                style: TextStyle(
                  fontSize: AppResponsive.fontSize(
                    context,
                    AppFontSize.button,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
        _emailSent = true;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
