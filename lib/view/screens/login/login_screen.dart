import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wood_service_admin/Responsive/responsive_constants.dart';
import 'package:wood_service_admin/Responsive/responsive_utils.dart';
import 'package:wood_service_admin/core/constants/app_strings.dart';
import 'package:wood_service_admin/core/theme/app_color.dart';
import 'package:wood_service_admin/view/screens/login/login_provider.dart';
import 'package:wood_service_admin/view/widgets/custom_button.dart';
import 'package:wood_service_admin/view/widgets/custom_textfield.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  void initState() {
    super.initState();
    // Check if already logged in
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LoginProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppResponsive.paddingCustom(
                context,
                all: 20,
                tablet: 24,
                desktop: 32,
              ),
              child: Consumer<LoginProvider>(
                builder: (context, loginProvider, child) {
                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: AppResponsive.containerMaxWidth(context),
                    ),
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppResponsive.radius(context, AppRadius.large),
                        ),
                      ),
                      child: Padding(
                        padding: AppResponsive.paddingCustom(
                          context,
                          all: 24,
                          tablet: 32,
                          desktop: 40,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Logo & Title
                            _buildHeader(context, loginProvider),
                            SizedBox(
                              height: AppResponsive.spacing(
                                context,
                                AppSpacing.large,
                              ),
                            ),

                            // Login Form
                            _buildLoginForm(context, loginProvider),
                            SizedBox(
                              height: AppResponsive.spacing(
                                context,
                                AppSpacing.medium,
                              ),
                            ),

                            // Remember Me & Forgot Password
                            _buildForgotPassword(context),
                            SizedBox(
                              height: AppResponsive.spacing(
                                context,
                                AppSpacing.large,
                              ),
                            ),

                            _buildLoginButton(context, loginProvider),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, LoginProvider loginProvider) {
    return Column(
      children: [
        // Logo Circle
        Container(
          width: ResponsiveUtils.responsiveValue(
            context,
            mobile: 70.0,
            tablet: 80.0,
            desktop: 90.0,
          ),
          height: ResponsiveUtils.responsiveValue(
            context,
            mobile: 70.0,
            tablet: 80.0,
            desktop: 90.0,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.bluePrimary,
                AppColors.bluePrimary.withOpacity(0.7),
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.admin_panel_settings_rounded,
            size: AppResponsive.iconSize(context, AppIconSize.large),
            color: Colors.white,
          ),
        ),
        SizedBox(height: AppResponsive.spacing(context, AppSpacing.medium)),
        Text(
          'Welcome Back',
          style: TextStyle(
            fontSize: AppResponsive.fontSize(context, AppFontSize.h2),
            fontWeight: FontWeight.w700,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: AppResponsive.spacing(context, AppSpacing.small)),
        Text(
          'Admin Portal Access',
          style: TextStyle(
            fontSize: AppResponsive.fontSize(context, AppFontSize.bodyMedium),
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  //   return Scaffold(
  //     backgroundColor: Colors.grey[50],
  //     body: SafeArea(
  //       child: Center(
  //         child: SingleChildScrollView(
  //           child: Padding(
  //             padding: EdgeInsets.all(20.0.w),
  //             child: Card(
  //               elevation: 8,
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(16.r),
  //               ),
  //               child: Padding(
  //                 padding: EdgeInsets.all(32.0.w),
  //                 child: Consumer<LoginProvider>(
  //                   builder: (context, loginProvider, child) {
  //                     return Form(
  //                       key: loginProvider.formKey,
  //                       child: Column(
  //                         mainAxisSize: MainAxisSize.min,
  //                         children: [
  //                           // Logo & Title
  //                           _buildHeader(),
  //                           SizedBox(height: 32.h),

  //                           // Error Message
  //                           if (loginProvider.errorMessage != null)
  //                             _buildErrorMessage(loginProvider.errorMessage!),

  //                           // Login Form
  //                           _buildLoginForm(loginProvider),
  //                           SizedBox(height: 20.h),

  //                           // Forgot Password
  //                           _buildForgotPassword(),
  //                           SizedBox(height: 24.h),

  //                           // Login Button
  // _buildLoginButton(loginProvider),
  //                         ],
  //                       ),
  //                     );
  //                   },
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  //   Widget _buildHeader() {
  //     return Column(
  //       children: [
  //         // Logo Circle
  //         Container(
  //           width: 70.w,
  //           height: 70.w,
  //           decoration: BoxDecoration(
  //             gradient: LinearGradient(
  //               begin: Alignment.topLeft,
  //               end: Alignment.bottomRight,
  //               colors: [
  //                 AppColors.bluePrimary,
  //                 AppColors.bluePrimary.withOpacity(0.7),
  //               ],
  //             ),
  //             shape: BoxShape.circle,
  //           ),
  //           child: Icon(
  //             Icons.admin_panel_settings_rounded,
  //             size: 32.sp,
  //             color: Colors.white,
  //           ),
  //         ),
  //         SizedBox(height: 20.h),
  //         Text(
  //           AppStrings.welcomeBack,
  //           style: TextStyle(
  //             fontSize: 24.sp,
  //             fontWeight: FontWeight.w700,
  //             color: Colors.grey[800],
  //           ),
  //         ),
  //         SizedBox(height: 8.h),
  //         Text(
  //           AppStrings.adminLogin,
  //           style: TextStyle(
  //             fontSize: 14.sp,
  //             color: Colors.grey[600],
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   Widget _buildErrorMessage(String message) {
  //     return Container(
  //       margin: EdgeInsets.only(bottom: 16.h),
  //       padding: EdgeInsets.all(12.w),
  //       decoration: BoxDecoration(
  //         color: Colors.red.shade50,
  //         borderRadius: BorderRadius.circular(8.r),
  //         border: Border.all(color: Colors.red.shade200),
  //       ),
  //       child: Row(
  //         children: [
  //           Icon(Icons.error_outline, color: Colors.red, size: 20.sp),
  //           SizedBox(width: 8.w),
  //           Expanded(
  //             child: Text(
  //               message,
  //               style: TextStyle(
  //                 color: Colors.red.shade700,
  //                 fontSize: 14.sp,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  Widget _buildLoginForm(BuildContext context, LoginProvider loginProvider) {
    return Form(
      key: loginProvider.formKey,
      child: Column(
        children: [
          // Email Field
          CustomTextFormField(
            controller: loginProvider.emailController,
            textFieldType: TextFieldType.email,
            textInputType: TextInputType.emailAddress,
            hintText: AppStrings.emailAddress,
            prefixIcon: Icon(
              Icons.email_outlined,
              color: Colors.grey[600],
              size: AppResponsive.iconSize(context, AppIconSize.medium),
            ),
          ),
          SizedBox(height: AppResponsive.spacing(context, AppSpacing.small)),

          // Password Field
          CustomTextFormField(
            controller: loginProvider.passwordController,
            textFieldType: TextFieldType.password,
            obscureText: loginProvider.obscurePassword,
            hintText: AppStrings.password,
            prefixIcon: Icon(
              Icons.lock_outlined,
              color: Colors.grey[600],
              size: AppResponsive.iconSize(context, AppIconSize.medium),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                loginProvider.obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.grey[600],
                size: AppResponsive.iconSize(context, AppIconSize.medium),
              ),
              onPressed: loginProvider.togglePasswordVisibility,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForgotPassword(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          // Navigate to forgot password
        },
        child: Text(
          AppStrings.forgotPassword,
          style: TextStyle(
            fontSize: AppResponsive.fontSize(context, AppFontSize.bodyMedium),
            color: AppColors.bluePrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context, LoginProvider loginProvider) {
    return loginProvider.isLoading
        ? SizedBox(
            height: AppResponsive.buttonHeight(context, AppButtonHeight.medium),
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.bluePrimary,
                ),
              ),
            ),
          )
        : CustomButtonUtils.login(
            width: double.infinity,
            backgroundColor: AppColors.bluePrimary,
            onPressed: () async {
              final success = await loginProvider.login();
              if (!success && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      loginProvider.errorMessage ?? AppStrings.loginFailed,
                      style: TextStyle(
                        fontSize: AppResponsive.fontSize(
                          context,
                          AppFontSize.bodyMedium,
                        ),
                      ),
                    ),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            title: AppStrings.login,
          );
  }
}
