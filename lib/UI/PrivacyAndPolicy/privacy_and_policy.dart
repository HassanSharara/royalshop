
import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality( // Ensures Right-to-Left layout
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('سياسة الخصوصية'),
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'سياسة الخصوصية لتطبيق مجمع اورجنال',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'خصوصيتك مهمة جدًا بالنسبة لنا في تطبيق مجمع اورجنال. توضح هذه السياسة كيف نقوم بجمع واستخدام وحماية معلوماتك الشخصية عند استخدام تطبيق التسوق الخاص بنا.',
              ),
              SizedBox(height: 16),
              Text(
                '١. المعلومات التي نقوم بجمعها',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '• معلومات شخصية: الاسم، البريد الإلكتروني، رقم الهاتف، العنوان، معلومات الدفع.\n'
                    '• معلومات الجهاز: نوع الجهاز، نظام التشغيل، عنوان الـ IP.\n'
                    '• بيانات الاستخدام: تفاعلاتك مع التطبيق، الطلبات، قائمة الرغبات.',
              ),
              SizedBox(height: 16),
              Text(
                '٢. كيف نستخدم معلوماتك',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '• معالجة الطلبات والتوصيل\n'
                    '• دعم العملاء\n'
                    '• إرسال الإشعارات\n'
                    '• تحسين تجربة المستخدم\n'
                    '• الالتزام بالقوانين ومنع الاحتيال',
              ),
              SizedBox(height: 16),
              Text(
                '٣. مشاركة المعلومات',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'نحن لا نبيع معلوماتك. قد نشاركها مع شركات التوصيل أو مزودي الدفع أو الجهات القانونية عند الضرورة.',
              ),
              SizedBox(height: 16),
              Text(
                '٤. أمان البيانات',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'نستخدم إجراءات أمان لحماية معلوماتك من الوصول غير المصرح به.',
              ),
              SizedBox(height: 16),
              Text(
                '٥. حقوقك',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'يمكنك عرض أو تعديل أو حذف معلوماتك من إعدادات الحساب في التطبيق. كما يمكنك إلغاء الاشتراك في الرسائل التسويقية في أي وقت.',
              ),
              SizedBox(height: 16),
              Text(
                '٦. خصوصية الأطفال',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'التطبيق غير مخصص للأطفال تحت سن 13. نحن لا نجمع معلومات من الأطفال عمدًا.',
              ),
              SizedBox(height: 16),
              Text(
                '٧. تحديثات سياسة الخصوصية',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'قد نقوم بتحديث هذه السياسة من وقت لآخر، وسنخطرك بالتغييرات عبر التطبيق أو البريد الإلكتروني.',
              ),
              SizedBox(height: 16),
              Text(
                '٨. التواصل معنا',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'إذا كان لديك أي أسئلة أو استفسارات، يرجى التواصل معنا عبر البريد الإلكتروني:\n'
                    'support@royalboard.org',
              ),
              SizedBox(height: 24),
              Text(
                'آخر تحديث: 23 يونيو 2025',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
