/*import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/core/external_lip/model_progress_hud.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/custom_text_fiked.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/view_model/user_cuobit/user_cubit.dart';
import 'package:arafat/core/view_model/user_cuobit/user_state.dart';
import 'package:arafat/helper/costant/constant.dart';
import 'package:arafat/helper/costant/reactive_form_const.dart';

class LoginScreen extends StatefulWidget {
  static const route = "LoginScreen";

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailCont = TextEditingController();

  final loginForm = FormGroup(
    {
      ReactiveConst.email:
          FormControl<String>(validators: [Validators.required]),
      ReactiveConst.password: FormControl<String>(validators: [
        Validators.required,
      ],
      ),
    },
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocConsumer<UserCubit, UserState>(
        listener: (context, state) {},
        builder: (context, state) {
          return ShowCenterCircle(
            condition: state is UserLoading,
            child: Scaffold(
              body: SingleChildScrollView(
                child: Container(
                  height: size.height,
                  child: ReactiveFormBuilder(
                    form: () => loginForm,
                    builder: (BuildContext context, FormGroup formGroup,
                            Widget? child) =>
                        Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            width: size.width / 2,
                            child: Image.asset(
                              'assets/image/logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                          Card(
                            child: Padding(
                              padding: addSymmetricPaddingSpace(
                                  vertical: 20, horizontal: 20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Text(
                                      "Sign into your account",
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headline3!,
                                    ),
                                  ),
                                  CustomTextForm(
                                      label: "Enter your Email",
                                      formControlName: ReactiveConst.email),
                                  CustomTextForm(
                                    label: "Enter Your Password",
                                    formControlName: ReactiveConst.password,
                                    obscureText: true,
                                  ),
                                  addHorizontalSpace(w: 10),
                                  customElevatedButtonWithIcon(
                                    context,
                                    function: () {
                                      if (formGroup.valid) {
                                        print(formGroup.value);
                                        BlocProvider.of<UserCubit>(
                                          context,
                                          listen: false,
                                        ).userLogin(
                                          context,
                                          email: formGroup
                                              .value[ReactiveConst.email],
                                          password: formGroup
                                              .value[ReactiveConst.password],
                                        );
                                        AppNavigator.navigateToName(
                                            context, HomeScreen.route);
                                      } else {
                                        formGroup.markAllAsTouched();
                                      }
                                      // showCustomToaster("Pleas check The data");
                                      // navigateToName(context, SpeakScreen.route);
                                    },
                                    title: 'Sign In',
                                  ),
                                  customTextOrIconButton(
                                    function: () {
                                      BlocProvider.of<UserCubit>(
                                        context,
                                        listen: false,
                                      ).userData();

                                    },
                                    label: Text(
                                      "Forget Password ?",
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .subtitle1!
                                          .copyWith(
                                              // color: AppColor.primaryColor,
                                              ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }
}
*/