import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class MedicalHistoryRecord {
  final String category;
  final String doctor;
  final String facility;
  final String date;
  final String diagnosis;
  final String description;
  final String visitType; // 'Routine' or 'Emergency'
  final List<String> medications;
  final Color categoryColor;

  const MedicalHistoryRecord({
    required this.category,
    required this.doctor,
    required this.facility,
    required this.date,
    required this.diagnosis,
    required this.description,
    required this.visitType,
    required this.medications,
    required this.categoryColor,
  });
}

const medicalRecords = [
  // ── Today (1 Mar 2026) ─────────────────────────────────────────────────────
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '1 Mar 2026',
    diagnosis: 'Diabetes follow-up — HbA1c improving',
    description:
        'HbA1c dropped to 6.5%. Fasting glucose 118 mg/dL. Doctor pleased with progress. Continue current regimen.',
    visitType: 'Routine',
    medications: ['Metformin 500mg', 'Atorvastatin 20mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '1 Mar 2026',
    diagnosis: 'BP check — well controlled',
    description:
        'Blood pressure 130/82. Stable on current dose. No medication changes needed. Next review in 6 months.',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg'],
    categoryColor: AppColors.blue,
  ),

  // ── Yesterday (28 Feb 2026) ────────────────────────────────────────────────
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '28 Feb 2026',
    diagnosis: 'Pre-appointment lab work',
    description:
        'Fasting blood draw for glucose, HbA1c, lipid panel, and kidney function. Results to be reviewed tomorrow.',
    visitType: 'Routine',
    medications: ['No changes'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Dermatology',
    doctor: 'Dr. Yaw Osei',
    facility: 'Trust Hospital',
    date: '28 Feb 2026',
    diagnosis: 'Eczema flare-up — mild',
    description:
        'Small dry patch on left forearm. Prescribed moisturiser and mild topical steroid for 5 days.',
    visitType: 'Routine',
    medications: ['Hydrocortisone cream 1%', 'Emollient cream'],
    categoryColor: AppColors.accent,
  ),
  MedicalHistoryRecord(
    category: 'Emergency',
    doctor: 'Dr. Efua Boateng',
    facility: 'Ridge Hospital (A&E)',
    date: '28 Feb 2026',
    diagnosis: 'Minor allergic reaction',
    description:
        'Developed hives after trying new medication. Treated with antihistamine. Observed for 2 hours and discharged.',
    visitType: 'Emergency',
    medications: ['Cetirizine 10mg', 'Prednisolone 20mg (3 days)'],
    categoryColor: AppColors.danger,
  ),

  // ── 2026 ───────────────────────────────────────────────────────────────────
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '25 Feb 2026',
    diagnosis: 'Follow-up — improved blood sugar control',
    description:
        'Blood sugar trending downward after dietary changes. HbA1c now 6.8%. Continue current plan.',
    visitType: 'Routine',
    medications: ['Metformin 500mg', 'Atorvastatin 20mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '10 Feb 2026',
    diagnosis: 'Type 2 Diabetes (elevated HbA1c)',
    description:
        'Routine diabetes check. HbA1c slightly elevated at 7.2%. Recommended dietary adjustment.',
    visitType: 'Routine',
    medications: ['Metformin 500mg', 'Atorvastatin 20mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '15 Jan 2026',
    diagnosis: 'Essential Hypertension (controlled)',
    description:
        'BP stable at 138/88. Continue current medication. Follow-up in 3 months.',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg'],
    categoryColor: AppColors.blue,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '3 Jan 2026',
    diagnosis: 'Dizziness \u2014 likely medication-related',
    description:
        'Reported dizziness and lightheadedness. Chest X-ray ordered and results were normal. Likely related to\u2026',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg (reduced from 10mg)'],
    categoryColor: AppColors.green,
  ),

  // ── 2025 ───────────────────────────────────────────────────────────────────
  MedicalHistoryRecord(
    category: 'Emergency',
    doctor: 'Dr. Efua Boateng',
    facility: 'Ridge Hospital (A&E)',
    date: '10 Dec 2025',
    diagnosis: 'Severe Hypoglycemia',
    description:
        'Hypoglycemia episode. Glucose was 52 mg/dL. Treated with IV dextrose. Patient stabilised within 30 minutes.',
    visitType: 'Emergency',
    medications: ['Glucose tablets', 'Adjusted Metformin schedule'],
    categoryColor: AppColors.danger,
  ),
  MedicalHistoryRecord(
    category: 'Dermatology',
    doctor: 'Dr. Yaw Osei',
    facility: 'Trust Hospital',
    date: '20 Nov 2025',
    diagnosis: 'Contact Dermatitis',
    description:
        'Presented with recurring skin rash on forearms. Diagnosed as contact dermatitis.',
    visitType: 'Routine',
    medications: ['Hydrocortisone cream 1%'],
    categoryColor: AppColors.accent,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '5 Oct 2025',
    diagnosis: 'Routine wellness \u2014 stable chronic conditions',
    description:
        'Annual wellness exam. All routine blood work ordered. Generally stable health.',
    visitType: 'Routine',
    medications: ['No changes'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Emergency',
    doctor: 'Dr. Efua Boateng',
    facility: 'Ridge Hospital (A&E)',
    date: '18 Sep 2025',
    diagnosis: 'Chest tightness \u2014 ruled out cardiac event',
    description:
        'Presented with acute chest tightness and shortness of breath. ECG and troponin normal. Diagnosed as anxiety-related.',
    visitType: 'Emergency',
    medications: ['Diazepam 2mg (one-off)', 'Referral to counselling'],
    categoryColor: AppColors.danger,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '12 Aug 2025',
    diagnosis: 'Hypertension review \u2014 echo normal',
    description:
        '6-month cardiology review. Echocardiogram shows normal function. BP slightly elevated.',
    visitType: 'Routine',
    medications: ['Amlodipine 10mg'],
    categoryColor: AppColors.blue,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '20 Jul 2025',
    diagnosis: 'Urinary tract infection',
    description:
        'Presented with burning sensation during urination and lower abdominal discomfort. Urine culture confirmed UTI.',
    visitType: 'Routine',
    medications: ['Ciprofloxacin 500mg (7 days)', 'Cranberry supplement'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Dermatology',
    doctor: 'Dr. Yaw Osei',
    facility: 'Trust Hospital',
    date: '5 Jun 2025',
    diagnosis: 'Eczema flare-up',
    description:
        'Dry, itchy patches on arms and legs. Triggered by weather change. Prescribed emollient and topical steroid.',
    visitType: 'Routine',
    medications: ['Betamethasone cream 0.1%', 'Cetirizine 10mg'],
    categoryColor: AppColors.accent,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '14 May 2025',
    diagnosis: 'Diabetes management \u2014 medication adjusted',
    description:
        'HbA1c rose to 7.5%. Added Glimepiride to regimen. Dietary counselling session booked.',
    visitType: 'Routine',
    medications: ['Metformin 500mg', 'Glimepiride 2mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '28 Mar 2025',
    diagnosis: 'Hypertension \u2014 dosage increase',
    description:
        'BP readings consistently above 145/92. Increased Amlodipine from 5mg to 10mg. Lifestyle changes emphasised.',
    visitType: 'Routine',
    medications: ['Amlodipine 10mg', 'Aspirin 75mg'],
    categoryColor: AppColors.blue,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '10 Feb 2025',
    diagnosis: 'Seasonal flu',
    description:
        'High fever (38.8\u00b0C), body aches, and sore throat. Rapid flu test positive for Influenza A.',
    visitType: 'Routine',
    medications: ['Oseltamivir 75mg (5 days)', 'Paracetamol 500mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Emergency',
    doctor: 'Dr. Kofi Adjei',
    facility: '37 Military Hospital (A&E)',
    date: '22 Jan 2025',
    diagnosis: 'Food poisoning',
    description:
        'Severe vomiting and diarrhea for 12 hours. IV fluids administered. Stool sample sent for analysis.',
    visitType: 'Emergency',
    medications: ['ORS sachets', 'Loperamide 2mg', 'Probiotics'],
    categoryColor: AppColors.danger,
  ),

  // ── 2024 ───────────────────────────────────────────────────────────────────
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '15 Nov 2024',
    diagnosis: 'Annual physical \u2014 new diabetes diagnosis',
    description:
        'Fasting glucose 180 mg/dL, HbA1c 7.8%. Diagnosed with Type 2 Diabetes. Started on Metformin.',
    visitType: 'Routine',
    medications: ['Metformin 500mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '3 Sep 2024',
    diagnosis: 'Initial hypertension diagnosis',
    description:
        'BP measured at 155/95 on three occasions. Diagnosed with essential hypertension. Started on Amlodipine.',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg'],
    categoryColor: AppColors.blue,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '20 Jun 2024',
    diagnosis: 'Persistent lower back pain',
    description:
        'Chronic lower back pain for 3 weeks. X-ray shows mild lumbar spondylosis. Referred to physiotherapy.',
    visitType: 'Routine',
    medications: ['Ibuprofen 400mg', 'Physiotherapy referral'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Dermatology',
    doctor: 'Dr. Yaw Osei',
    facility: 'Trust Hospital',
    date: '8 Apr 2024',
    diagnosis: 'Fungal skin infection',
    description:
        'Ring-shaped rash on torso. KOH test positive for dermatophyte infection. Prescribed antifungal cream.',
    visitType: 'Routine',
    medications: ['Clotrimazole cream 1% (4 weeks)'],
    categoryColor: AppColors.accent,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '12 Jan 2024',
    diagnosis: 'Routine wellness check \u2014 pre-existing conditions stable',
    description:
        'Annual wellness exam. Blood work within normal range at the time. No concerns raised.',
    visitType: 'Routine',
    medications: ['No changes'],
    categoryColor: AppColors.green,
  ),
];
