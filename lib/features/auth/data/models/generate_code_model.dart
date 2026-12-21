/// نتيجة إرسال كود التحقق للمندوب.
///
/// بعد تشغيل الـ OTP الحقيقي على السيرفر، `GenerateCode` مبقى يرجّع الكود
/// جوه الرد (الكود بيروح للموبايل/واتساب)، وبيرجّع نص زي "OTP sent"
/// أو `{ "success": true, "data": null, "message": "OTP sent successfully." }`.
/// الكلاس ده بقى يقبل الحالتين (نص أو Map) عشان التطبيق ميكسرش.
class GenerateCodeModel {
  String? code;
  String? message;
  bool isSuccess;

  GenerateCodeModel({this.code, this.message, this.isSuccess = true});

  factory GenerateCodeModel.fromJson(dynamic json) {
    if (json is Map) {
      final map = Map<String, dynamic>.from(json as Map);
      return GenerateCodeModel(
        code: map['code']?.toString() ?? map['Code']?.toString(),
        message: map['message']?.toString() ?? map['Message']?.toString(),
        isSuccess: map['success'] is bool ? map['success'] as bool : true,
      );
    }

    final text = json?.toString().trim() ?? '';
    // في بيئات التطوير ممكن يرجّع الكود نفسه كنص أرقام.
    final isNumericCode = RegExp(r'^\d{3,8}$').hasMatch(text);
    return GenerateCodeModel(
      code: isNumericCode ? text : null,
      message: text.isEmpty ? null : text,
      isSuccess: true,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['message'] = this.message;
    data['success'] = this.isSuccess;
    return data;
  }
}
