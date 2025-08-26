import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/change_email/controller/chnage_email_controller.dart';
import 'package:map_club_new/utiles/validator.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';

class ChangeEmailScreen extends StatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {
  ChangeEmailController controller = Get.put(ChangeEmailController());
  GlobalKey<FormState> formKey =GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).changeEmailAddress),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller.emailController,
                  isLabel: true,
                  validator: (value)=>AppValidators.emailValidator(controller.emailController.text),
                  hintText: "Tonald@gmail.com",
                  labelText: L10Helper.of(context).enterYourNewEmailAdd,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                ),
                SizedBox(height: 24,),
                CustomButton(text: L10Helper.of(context).saveChanges, onPressed: (){
                  if(formKey.currentState!.validate()){

                  }
                },width: 290,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
