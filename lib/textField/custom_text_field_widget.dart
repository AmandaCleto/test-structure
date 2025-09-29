// import 'package:dok_app/shared/tracking/firebase_analytics.dart';
// import 'package:dok_app/shared/utils/enuns.dart';
// import 'package:dok_app/shared/tracking/smart_look_config.dart';
// import 'package:flutter_smartlook/wireframe/helper_widget.dart';
// import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
// import 'package:dok_app/shared/components/inputs/textField/custom_text_field_controller.dart';
// import 'package:dok_app/shared/components/inputs/style.dart';
// import 'package:dok_app/shared/utils/transform_text.dart';
// import 'package:dok_app/app/routes/constants.dart';
// import 'package:dok_app/shared/theme/dok_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:flutter/services.dart';

// enum InputTypesEnum { cep, none }

// class CustomTextField extends StatefulWidget {
//   final String initialValue;
//   final String label;
//   final TextStyle? labelStyle;
//   final TextEditingController? textController;
//   final bool readOnly;
//   final EdgeInsets? scrollPadding;
//   final String? errorText;
//   final bool shouldDispose;

//   /// #### ATTENTION:
//   /// Will execute validationFn when the input has focus
//   final FocusNode? focusNode;

//   /// #### ATTENTION:
//   /// Will show bottomInfo every time user type a digit
//   final bool? shouldToggleBottomInfoWhenTyping;

//   /// #### ATTENTION:
//   /// Only will be shown if shouldToggleBottomInfoWhenTyping be true.
//   /// Will be shown every time user type
//   final String? bottomInfo;

//   /// #### ATTENTION:
//   /// You can have access to the input's value masked or unmasked. You can also pass more functionality to onchange function
//   final Function(MaskTextInputFormatter)? onChangedCallback;

//   /// #### ATTENTION:
//   /// You can pass the validation function to it, so the input will be validated every time onchange function be displayed and every time input has focus
//   final Function? validationFn;

//   /// #### ATTENTION:
//   /// Takes the value `keyboardType` that is a `TextInputType`.
//   /// You can call one of these:
//   ///
//   /// ``` dart
//   /// - datetime: 'keyboard of numbers, but it also has / :';
//   /// - emailAddress: 'keyboard of text, but it also has the @';
//   /// - multiline: 'keyboard of text, but it also has the ,';
//   /// - name: 'keyboard of text';
//   /// - none: 'no keyboard';
//   /// - number: 'keyboard of numbers';
//   /// - phone: 'keyboard of numbers, but it also has the * #';
//   /// - streetAddress: 'keyboard of text, but it also has the ,';
//   /// - url: 'keyboard of text, but it also has the /';
//   /// - visiblePassword: 'keyboard of only text';
//   /// - values: 'accepts more than one keyboard';
//   /// - text: 'default';
//   /// ```
//   ///
//   /// `Example: TextInputType.number`
//   final TextInputType keyboardType;

//   /// #### ATTENTION:
//   /// Takes the value `inputType` that is a `InputTypesEnum`.
//   /// You can call one of these:
//   ///
//   /// ``` dart
//   /// - cep: 'has a button link that navigates into the search cep site';
//   /// - none: 'default';
//   /// ```
//   ///
//   /// `Example: InputTypesEnum.cep`
//   final InputTypesEnum inputType;

//   /// #### ATTENTION:
//   /// This attribute is for inputType = InputTypesEnum.cep, pass true to show a loading icon
//   final bool? cepIsLoading;

//   /// #### ATTENTION:
//   /// Takes the value `maskType` that is a `MaskTypesEnum`.
//   /// You can call one of these:
//   ///
//   /// ``` dart
//   /// - cep: 'format: 00.000-000'
//   /// - uf: 'format: XX';
//   /// - cpfCnpj: 'mask for both cpf and cnpj'
//   /// - cpf: 'mask cpf only'
//   /// - cellphone: 'format: (00)0000-0000';
//   /// - date: 'format: --/--/----';
//   /// - real: 'format: R$0,00'
//   /// - cardNumber: 'format: 0000 0000 0000 0000'
//   /// - cardDate: 'format: --/--';
//   /// - name: only letters and spaces;
//   /// - securityCode: 'format: 0000';
//   /// - licensePlateRenavam: 'mask for both license plate and renavam'
//   /// - state: 'mask for states'
//   /// - none: 'default';
//   /// ```
//   ///
//   /// `Example: MaskTypesEnum.cellphone`
//   final MaskTypesEnum maskType;
//   final Widget? suffixIcon;
//   final Widget? prefixIcon;
//   final Function? onComplete;
//   final bool isConsultInput;
//   final String? hintText;
//   final List<TextInputFormatter>? inputFormatters;
//   final bool isSensitive;

//   const CustomTextField({
//     Key? key,
//     this.scrollPadding,
//     this.textController,
//     this.isConsultInput = false,
//     this.validationFn,
//     this.focusNode,
//     this.shouldToggleBottomInfoWhenTyping = false,
//     this.bottomInfo,
//     this.errorText,
//     this.onChangedCallback,
//     this.label = '',
//     this.labelStyle,
//     this.readOnly = false,
//     this.initialValue = '',
//     this.cepIsLoading = false,
//     this.keyboardType = TextInputType.text,
//     this.inputType = InputTypesEnum.none,
//     this.maskType = MaskTypesEnum.none,
//     this.shouldDispose = true,
//     this.suffixIcon,
//     this.prefixIcon,
//     this.hintText,
//     this.onComplete,
//     this.inputFormatters,
//     this.isSensitive = true,
//   }) : super(key: key);

//   @override
//   State<CustomTextField> createState() => _CustomTextFieldState();
// }

// class _CustomTextFieldState extends State<CustomTextField> {
//   CustomTextFieldController inputController = CustomTextFieldController();

//   Mask mask = Mask();

//   @override
//   void initState() {
//     if (widget.focusNode != null) {
//       widget.focusNode!.addListener(() {});
//     }

//     mask.maskType = widget.maskType;
//     mask.controllerText = widget.initialValue;

//     if (widget.textController != null) {
//       widget.textController!.text = mask.formatter.getMaskedText();
//     }

//     super.initState();
//   }

//   @override
//   void dispose() {
//     if (widget.focusNode != null) {
//       widget.focusNode!.removeListener(() {});
//     }

//     if (widget.textController != null && widget.shouldDispose) {
//       widget.textController!.dispose();
//     }

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final _theme = context.read<DokTheme>();

//     mask.maskType = widget.maskType;

//     if (widget.isConsultInput) {
//       mask.controllerText = widget.initialValue;
//     }

//     return Observer(
//       builder: (context) {
//         return Focus(
//           onFocusChange: (hasFocus) {
//             if (widget.focusNode != null && widget.validationFn != null) {
//               if (widget.focusNode!.hasFocus) {
//                 inputController.shouldClearErrorText(true);
//               } else {
//                 widget.validationFn!();
//                 inputController.shouldClearErrorText(false);
//               }
//             }

//             if (hasFocus) {
//               String? currentRoute = ModalRoute.of(context)?.settings.name;

//               SmartLookTrack.click(
//                 SLCClickEventElementTypeProps.field,
//                 widget.label,
//                 routeName: currentRoute ?? 'unknown',
//               );
//             }
//           },
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 8.0),
//                 child: Text(
//                   widget.label,
//                   style: widget.labelStyle ?? _theme.typography.largeTextBold.copyWith(color: _theme.colors.textPure),
//                 ),
//               ),
//               SmartlookTrackingWidget(
//                 isSensitive: widget.isSensitive,
//                 child: TextFormField(
//                   controller: widget.textController,
//                   scrollPadding: widget.scrollPadding ?? const EdgeInsets.all(20.0),
//                   focusNode: widget.focusNode,
//                   readOnly: widget.readOnly,
//                   keyboardType: widget.keyboardType,
//                   onEditingComplete: () {
//                     if (widget.onComplete != null) {
//                       widget.onComplete!();
//                     }
//                   },
//                   onChanged: (value) {
//                     mask.controllerText = value;

//                     if (widget.onChangedCallback != null) {
//                       widget.onChangedCallback!(mask.formatter);
//                     }

//                     if (widget.validationFn != null) {
//                       widget.validationFn!();
//                     }
//                   },
//                   validatr: (value) {
//                     return widget.errorText;
//                   },
//                   inputFormatters: widget.inputFormatters ?? [mask.formatter],
//                   cursorColor: _theme.colors.textLight,
//                   cursorErrorColor: _theme.colors.systemError,
//                   style: _theme.typography.largeTextRegular.copyWith(
//                     color: widget.readOnly ? _theme.colors.gray700 : _theme.colors.textPure,
//                   ),
//                   decoration: InputDecoration(
//                     hintText: widget.hintText,
//                     contentPadding: const EdgeInsets.only(top: 16.0, bottom: 16.0, left: 24.0, right: 12.0),
//                     errorText:
//                         ((widget.errorText != null && inputController.isErrorTextClear == null) ||
//                                 (widget.errorText != null && inputController.isErrorTextClear == false))
//                             ? ''
//                             : null,
//                     errorStyle: const TextStyle(height: 0, fontSize: 0),
//                     suffixIconConstraints: widget.cepIsLoading == true ? const BoxConstraints(maxHeight: 20.0) : null,
//                     suffixIcon:
//                         widget.inputType == InputTypesEnum.cep
//                             ? widget.cepIsLoading == true
//                                 ? Container(
//                                   width: 12.0,
//                                   height: 12.0,
//                                   margin: const EdgeInsets.only(right: 20),
//                                   alignment: Alignment.centerRight,
//                                   child: CircularProgressIndicator(strokeWidth: 2.0, color: _theme.colors.primaryPure),
//                                 )
//                                 : GestureDetector(
//                                   onTap: () {
//                                     CustomFirebaseAnalytics().registerEvent(
//                                       FCategory.appCheckoutProfile,
//                                       FAction.clicked,
//                                       extra: 'search_cep',
//                                     );

//                                     Navigator.of(context).pushNamed(postOfficeWebViewRoute);
//                                   },
//                                   child: Container(
//                                     margin: const EdgeInsets.only(right: 20),
//                                     width: 150,
//                                     alignment: Alignment.centerRight,
//                                     child: Text(
//                                       'Não sei meu CEP',
//                                       style: _theme.typography.smallTextRegular.copyWith(
//                                         color: _theme.colors.primaryPure,
//                                         decoration: TextDecoration.underline,
//                                         decorationColor: _theme.colors.primaryPure,
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                             : widget.suffixIcon,
//                     enabledBorder: EnabledDecoration().outlineInputBorderEnabled(),
//                     focusedBorder: FocusDecoration(readonly: widget.readOnly).outlineInputBorderFocus(),
//                     errorBorder: ErrorDecoration().outlineInputBorderError(),
//                     focusedErrorBorder: ErrorDecoration().outlineInputBorderError(),
//                   ),
//                 ),
//               ),
//               if ((widget.errorText != null && inputController.isErrorTextClear == null) ||
//                   (widget.errorText != null && inputController.isErrorTextClear == false))
//                 Padding(
//                   padding: const EdgeInsets.only(top: 6.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Icon(Icons.error_outline_rounded, color: AlertColorEnum.error.color(context), size: 16.0),
//                       const SizedBox(width: 8.0),
//                       Expanded(
//                         child: Text(
//                           widget.errorText!,
//                           style: _theme.typography.smallTextRegular.copyWith(
//                             color: _theme.colors.systemError,
//                             leadingDistribution: TextLeadingDistribution.even,
//                             height: 1,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               if (widget.shouldToggleBottomInfoWhenTyping == true &&
//                   widget.bottomInfo != null &&
//                   inputController.isErrorTextClear == true)
//                 Observer(
//                   builder: (context) {
//                     return AnimatedOpacity(
//                       opacity: widget.bottomInfo != '' ? 1 : 0,
//                       duration: const Duration(milliseconds: 200),
//                       curve: Curves.easeIn,
//                       child:
//                           widget.bottomInfo != ''
//                               ? Container(
//                                 margin: const EdgeInsets.only(top: 8),
//                                 child: Text(
//                                   inputController.isErrorTextClear == true ? widget.bottomInfo.toString() : '',
//                                   style: _theme.typography.smallTextRegular.copyWith(color: _theme.colors.gray700),
//                                 ),
//                               )
//                               : const SizedBox.shrink(),
//                     );
//                   },
//                 ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
