import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/app_colors.dart';

class AdminCompanyAddPage extends StatefulWidget {
  final DocumentSnapshot? doc;
  const AdminCompanyAddPage({super.key, this.doc});

  @override
  State<AdminCompanyAddPage> createState() => _AdminCompanyAddPageState();
}

class _AdminCompanyAddPageState extends State<AdminCompanyAddPage> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final industryCtrl = TextEditingController();
  final websiteCtrl = TextEditingController();
  final locationCtrl = TextEditingController();
  final eligibilityCtrl = TextEditingController();
  final salaryCtrl = TextEditingController();
  final aboutCtrl = TextEditingController();
  final hiringCtrl = TextEditingController();
  final resumeTipsCtrl = TextEditingController();
  final interviewTipsCtrl = TextEditingController();

  bool _isSaving = false;

  final CollectionReference companiesRef =
      FirebaseFirestore.instance.collection('companies');

  @override
  void initState() {
    super.initState();
    final data = widget.doc?.data() as Map<String, dynamic>? ?? {};
    nameCtrl.text = data['name']?.toString() ?? '';
    industryCtrl.text = data['industry']?.toString() ?? '';
    websiteCtrl.text = data['website']?.toString() ?? '';
    locationCtrl.text = data['location']?.toString() ?? '';
    eligibilityCtrl.text = data['eligibility']?.toString() ?? '';
    salaryCtrl.text = data['salary']?.toString() ?? '';
    aboutCtrl.text = data['about']?.toString() ?? '';
    hiringCtrl.text = data['hiringProcess']?.toString() ?? '';
    resumeTipsCtrl.text = data['resumeTips']?.toString() ?? '';
    interviewTipsCtrl.text = data['interviewTips']?.toString() ?? '';
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    industryCtrl.dispose();
    websiteCtrl.dispose();
    locationCtrl.dispose();
    eligibilityCtrl.dispose();
    salaryCtrl.dispose();
    aboutCtrl.dispose();
    hiringCtrl.dispose();
    resumeTipsCtrl.dispose();
    interviewTipsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSaving = true;
    });
    try {
      final payload = {
        'name': nameCtrl.text.trim(),
        'industry': industryCtrl.text.trim(),
        'website': websiteCtrl.text.trim(),
        'location': locationCtrl.text.trim(),
        'eligibility': eligibilityCtrl.text.trim(),
        'salary': salaryCtrl.text.trim(),
        'about': aboutCtrl.text.trim(),
        'hiringProcess': hiringCtrl.text.trim(),
        'resumeTips': resumeTipsCtrl.text.trim(),
        'interviewTips': interviewTipsCtrl.text.trim(),
      };

      if (widget.doc == null) {
        await companiesRef.add(payload);
      } else {
        await companiesRef.doc(widget.doc!.id).set(payload, SetOptions(merge: true));
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.darkBlue),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(Icons.business, size: 28, color: AppColors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.doc == null ? 'Add Company' : 'Edit Company',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Form Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryPurple.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: nameCtrl,
                            decoration: InputDecoration(
                              labelText: 'Name',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Please enter company name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: industryCtrl,
                            decoration: InputDecoration(
                              labelText: 'Industry',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: websiteCtrl,
                            decoration: InputDecoration(
                              labelText: 'Website URL',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            keyboardType: TextInputType.url,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: locationCtrl,
                            decoration: InputDecoration(
                              labelText: 'Location',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: eligibilityCtrl,
                            decoration: InputDecoration(
                              labelText: 'Eligibility criteria',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: salaryCtrl,
                            decoration: InputDecoration(
                              labelText: 'Salary range (e.g. 3–5 LPA)',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: hiringCtrl,
                            decoration: InputDecoration(
                              labelText: 'Hiring process',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            maxLines: 3,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: aboutCtrl,
                            decoration: InputDecoration(
                              labelText: 'About',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            maxLines: 4,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: resumeTipsCtrl,
                            decoration: InputDecoration(
                              labelText: 'Resume tips',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            maxLines: 4,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: interviewTipsCtrl,
                            decoration: InputDecoration(
                              labelText: 'Interview tips',
                              labelStyle: TextStyle(color: AppColors.darkBlue),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
                              ),
                            ),
                            maxLines: 4,
                          ),
                          const SizedBox(height: 24),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryPurple.withOpacity(0.4),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ElevatedButton.icon(
                              onPressed: _isSaving ? null : _save,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              icon: _isSaving
                                  ? SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                                      ),
                                    )
                                  : const Icon(Icons.save, color: AppColors.white),
                              label: Text(
                                _isSaving ? 'Saving...' : 'Save',
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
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
    );
  }
}
