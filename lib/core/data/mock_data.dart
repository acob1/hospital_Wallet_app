/// Mock data for the Health Wallet app
library;

import 'package:health_wallet_app/core/models/doctor.dart';
import 'package:health_wallet_app/core/models/hospital.dart';
import 'package:health_wallet_app/core/models/pharmacy.dart';
import 'package:health_wallet_app/core/models/pharmacy_product.dart';
import 'package:health_wallet_app/core/models/insurance.dart';
import 'package:health_wallet_app/core/models/store.dart';
import 'package:health_wallet_app/core/models/appointment.dart';
import 'package:health_wallet_app/core/models/med_clip.dart';
import 'package:health_wallet_app/core/models/hp_category.dart';
import 'package:health_wallet_app/core/models/follow_up.dart';
import 'package:health_wallet_app/core/models/user_profile.dart';

export 'package:health_wallet_app/core/models/doctor.dart';
export 'package:health_wallet_app/core/models/hospital.dart';
export 'package:health_wallet_app/core/models/pharmacy.dart';
export 'package:health_wallet_app/core/models/pharmacy_product.dart';
export 'package:health_wallet_app/core/models/insurance.dart';
export 'package:health_wallet_app/core/models/store.dart';
export 'package:health_wallet_app/core/models/appointment.dart';
export 'package:health_wallet_app/core/models/med_clip.dart';
export 'package:health_wallet_app/core/models/hp_category.dart';
export 'package:health_wallet_app/core/models/follow_up.dart';
export 'package:health_wallet_app/core/models/user_profile.dart';

// Sample doctors from the doctor_list / detail flow
List<Doctor> sampleDoctors = [
  Doctor(
    name: 'Dr. Marcus Horizon',
    specialty: 'Cardiologist',
    hospital: 'Cardiology Center, USA',
    rating: 4.7,
    reviews: 2872,
    image: 'assets/images/artur-tumasjan-qLzWvcQq-V8-unsplash.jpg',
    patients: 2000,
    experience: 10,
    about: 'Dr. Marcus Horizon is a top specialist at London Bridge Hospital. He has achieved several awards and recognition for his contribution to the medical field and cardiology research.',
    workingDays: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '09:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. Maria Elena',
    specialty: 'Psychologist',
    hospital: 'Mental Health Center, USA',
    rating: 4.9,
    reviews: 1653,
    image: 'assets/images/linkedin-sales-solutions-pAtA8xe_iVM-unsplash.jpg',
    patients: 1500,
    experience: 8,
    about: 'Experienced psychologist specializing in cognitive behavioral therapy and mental health counseling. Dedicated to helping patients achieve better mental wellbeing.',
    workingDays: ['Monday', 'Wednesday', 'Friday'],
    workingHours: '10:00 AM - 06:00 PM',
  ),
  Doctor(
    name: 'Dr. Luke Whitesell',
    specialty: 'Dentist',
    hospital: 'Dental Care Center, USA',
    rating: 4.8,
    reviews: 2156,
    image: 'assets/images/bruno-rodrigues-279xIHymPYY-unsplash.jpg',
    patients: 1800,
    experience: 12,
    about: 'Expert dentist with focus on cosmetic dentistry and oral surgery. Committed to providing painless dental care with the latest technology.',
    workingDays: ['Tuesday', 'Thursday', 'Saturday'],
    workingHours: '08:00 AM - 04:00 PM',
  ),
  Doctor(
    name: 'Dr. Alysa Hana',
    specialty: 'Dermatologist',
    hospital: 'Skin Care Center, USA',
    rating: 4.6,
    reviews: 1891,
    image: 'assets/images/ashkan-forouzani-DPEPYPBZpB8-unsplash.jpg',
    patients: 1200,
    experience: 7,
    about: 'Specialized in treating skin conditions and cosmetic procedures. Expert in anti-aging treatments and dermatological surgery.',
    workingDays: ['Monday', 'Tuesday', 'Thursday', 'Friday'],
    workingHours: '09:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. Joseph Brostito',
    specialty: 'General Physician',
    hospital: 'General Hospital, New York',
    rating: 4.8,
    reviews: 3421,
    image: 'assets/images/bruno-rodrigues-BCUUAsPECK4-unsplash.jpg',
    patients: 2500,
    experience: 15,
    about: 'General physician with extensive experience in family medicine. Provides comprehensive healthcare services for patients of all ages.',
    workingDays: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '08:00 AM - 06:00 PM',
  ),
  Doctor(
    name: 'Dr. Sarah Mitchell',
    specialty: 'Pediatrician',
    hospital: 'Children\'s Hospital, Boston',
    rating: 4.9,
    reviews: 2987,
    image: 'assets/images/mohamad-azaam-1O8CJy1A7Wo-unsplash.jpg',
    patients: 1900,
    experience: 11,
    about: 'Pediatrician specializing in child healthcare and development. Passionate about ensuring the health and wellbeing of children.',
    workingDays: ['Monday', 'Wednesday', 'Friday', 'Saturday'],
    workingHours: '09:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. Robert Chen',
    specialty: 'Orthopedic Surgeon',
    hospital: 'Orthopedic Center, Chicago',
    rating: 4.7,
    reviews: 2134,
    image: 'assets/images/humberto-chavez-FVh_yqLR9eA-unsplash.jpg',
    patients: 1600,
    experience: 14,
    about: 'Orthopedic surgeon with expertise in joint replacement and sports medicine. Dedicated to helping patients regain mobility and quality of life.',
    workingDays: ['Tuesday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '08:00 AM - 04:00 PM',
  ),
  Doctor(
    name: 'Dr. Emily Watson',
    specialty: 'Neurologist',
    hospital: 'Neurology Institute, California',
    rating: 4.8,
    reviews: 1765,
    image: 'assets/images/mohamad-azaam-njTNSYPOaUE-unsplash.jpg',
    patients: 1400,
    experience: 9,
    about: 'Neurologist specializing in brain and nervous system disorders. Expert in treating migraines, epilepsy, and neurodegenerative diseases.',
    workingDays: ['Monday', 'Tuesday', 'Thursday', 'Friday'],
    workingHours: '09:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. James Anderson',
    specialty: 'ENT Specialist',
    hospital: 'ENT Care Center, Miami',
    rating: 4.6,
    reviews: 1543,
    image: 'assets/images/sander-sammy-38Un6Oi5beE-unsplash.jpg',
    patients: 1300,
    experience: 10,
    about: 'ENT specialist with expertise in ear, nose, and throat disorders. Provides comprehensive treatment for sinus issues, hearing problems, and throat conditions.',
    workingDays: ['Monday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '10:00 AM - 06:00 PM',
  ),
  Doctor(
    name: 'Dr. Lisa Brown',
    specialty: 'Ophthalmologist',
    hospital: 'Eye Care Institute, Seattle',
    rating: 4.9,
    reviews: 2456,
    image: 'assets/images/usman-yousaf-PVjfLss3b-c-unsplash.jpg',
    patients: 1700,
    experience: 13,
    about: 'Ophthalmologist specializing in eye care and vision correction. Expert in cataract surgery, LASIK, and treatment of eye diseases.',
    workingDays: ['Tuesday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '08:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. Michael Zhang',
    specialty: 'Gastroenterologist',
    hospital: 'Digestive Health Center, Houston',
    rating: 4.7,
    reviews: 1876,
    image: 'assets/images/vaibhav-vivian-3HIroMoyre8-unsplash.jpg',
    patients: 1500,
    experience: 12,
    about: 'Gastroenterologist with expertise in digestive system disorders. Specializes in treating conditions like IBS, Crohn\'s disease, and liver problems.',
    workingDays: ['Monday', 'Tuesday', 'Wednesday', 'Friday'],
    workingHours: '09:00 AM - 05:00 PM',
  ),
  Doctor(
    name: 'Dr. Amanda Foster',
    specialty: 'Dentist',
    hospital: 'Modern Dental Clinic, Austin',
    rating: 4.8,
    reviews: 2234,
    image: 'assets/images/diana73-dentist-1191671_1920.jpg',
    patients: 1650,
    experience: 8,
    about: 'Dental specialist focused on preventive care and cosmetic dentistry. Provides comprehensive dental services including cleanings, fillings, and teeth whitening.',
    workingDays: ['Monday', 'Tuesday', 'Thursday', 'Saturday'],
    workingHours: '08:00 AM - 04:00 PM',
  ),
  Doctor(
    name: 'Dr. David Kumar',
    specialty: 'General Surgeon',
    hospital: 'Surgical Center, Denver',
    rating: 4.9,
    reviews: 3102,
    image: 'assets/images/granderboy-doctor-2337835_1920.jpg',
    patients: 2200,
    experience: 16,
    about: 'General surgeon with extensive experience in minimally invasive surgery. Specializes in laparoscopic procedures and emergency surgery.',
    workingDays: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'],
    workingHours: '07:00 AM - 05:00 PM',
  ),
];

final List<Doctor> mockDoctors = [
  const Doctor(id: 1, name: 'Dr. Ama Mensah', specialty: 'General Practitioner', rating: 4.9, reviews: 234, dist: '0.8 km', eta: '5 min', price: 'GH₵ 45', av: 'AM'),
  const Doctor(id: 2, name: 'Dr. Kwame Asante', specialty: 'Cardiologist', rating: 4.8, reviews: 189, dist: '1.2 km', eta: '8 min', price: 'GH₵ 80', av: 'KA'),
  const Doctor(id: 3, name: 'Dr. Efua Boateng', specialty: 'Pediatrician', rating: 4.7, reviews: 312, dist: '2.1 km', eta: '12 min', price: 'GH₵ 55', av: 'EB', isOnline: false),
  const Doctor(id: 4, name: 'Dr. Yaw Osei', specialty: 'Dermatologist', rating: 4.9, reviews: 167, dist: '3.4 km', eta: '18 min', price: 'GH₵ 65', av: 'YO', avail: false),
  const Doctor(id: 5, name: 'Dr. Abena Frimpong', specialty: 'Gynecologist', rating: 4.6, reviews: 201, dist: '1.5 km', eta: '10 min', price: 'GH₵ 70', av: 'AF'),
];

final List<Hospital> mockHospitals = [
  const Hospital(id: 1, name: 'Korle Bu Teaching Hospital', type: 'Public Teaching Hospital', rating: 4.7, rev: 1842, dist: '2.3 km', img: '🏥', beds: 2000, color: '#1E3A5F', addr: 'Guggisberg Ave, Accra', phone: '+233 30 267 3060', hours: '24/7 Emergency | OPD: 8AM-4PM', about: 'Largest hospital in Ghana. Premier teaching hospital for UG Medical School.', services: ['Emergency & Trauma', 'Cardiology', 'Neurosurgery', 'Pediatrics', 'Pharmacy'], fees: {'consult': 'GH₵ 25-80', 'emergency': 'GH₵ 50-200'}, est: '1923', accreditation: ['Ghana Health Service', 'WACP'], doctorsCount: 5),
  const Hospital(id: 2, name: '37 Military Hospital', type: 'Military Hospital', rating: 4.8, rev: 956, dist: '4.1 km', img: '🪖', beds: 600, color: '#2D5F3A', addr: 'Liberation Rd, Accra', phone: '+233 30 277 2921', hours: '24/7 Emergency | OPD: 7:30AM-3:30PM', est: '1941', accreditation: ['Ghana Armed Forces Medical Directorate'], doctorsCount: 2),
  const Hospital(id: 3, name: 'Ridge Hospital', type: 'Regional Hospital', rating: 4.5, rev: 1204, dist: '3.5 km', img: '🏨', beds: 420, color: '#5F1E3A', est: '1928', accreditation: ['Ghana Health Service'], doctorsCount: 2),
  const Hospital(id: 4, name: 'Nyaho Medical Centre', type: 'Private Hospital', rating: 4.9, rev: 678, dist: '1.8 km', img: '💎', beds: 50, color: '#3A1E5F', hours: '24/7 Emergency | Mon-Fri 7AM-8PM, Sat 8AM-4PM', about: 'Nyaho Medical Centre is a leading private healthcare facility offering world-class medical services. JCI accredited with state-of-the-art equipment and internationally trained specialists.', services: ['Executive Health Screening', 'Cardiology', 'Telemedicine', 'Pharmacy'], fees: {'consult': 'GH₵ 80-200', 'emergency': 'GH₵ 150-500', 'admission': 'GH₵ 500-1500/day'}, est: '1974', accreditation: ['JCI', 'Ghana Health Service'], doctorsCount: 3),
  const Hospital(id: 5, name: 'Lister Hospital', type: 'Private Hospital', rating: 4.6, rev: 432, dist: '5.2 km', img: '🌟', beds: 80, color: '#5F3A1E', est: '1997', doctorsCount: 2),
];

final List<Pharmacy> mockPharmacies = [
  Pharmacy(id: 1, name: 'Ernest Chemists', tag: 'Trusted Since 1989', rating: 4.8, rev: 523, dist: '0.6 km', img: '💊', color: '#0D6E4F', addr: 'Osu, Oxford St, Accra', phone: '+233 30 277 4466', hours: 'Mon-Sat 7AM-9PM', products: [
    const PharmacyProduct(id: 1, name: 'Paracetamol 500mg', cat: 'Pain Relief', price: 'GH₵ 5', img: '💊', stock: true),
    const PharmacyProduct(id: 2, name: 'Amoxicillin 250mg', cat: 'Antibiotics', price: 'GH₵ 12', img: '💊', stock: true),
    const PharmacyProduct(id: 3, name: 'Metformin 500mg', cat: 'Diabetes', price: 'GH₵ 15', img: '💊', stock: true),
    const PharmacyProduct(id: 4, name: 'Vitamin C 1000mg', cat: 'Vitamins', price: 'GH₵ 25', img: '🍊', stock: true),
  ]),
  Pharmacy(id: 2, name: 'Kama Health Pharmacy', tag: 'Your Health Partner', rating: 4.7, rev: 341, dist: '1.2 km', img: '🏪', color: '#2563EB', addr: 'East Legon, Accra', phone: '+233 30 254 1122', hours: '24/7', products: [
    const PharmacyProduct(id: 5, name: 'Ibuprofen 400mg', cat: 'Pain Relief', price: 'GH₵ 8', img: '💊', stock: true),
    const PharmacyProduct(id: 6, name: 'Amlodipine 5mg', cat: 'Heart', price: 'GH₵ 20', img: '❤️', stock: true),
  ]),
  Pharmacy(id: 3, name: 'Medcure Pharmacy', tag: 'Quality Healthcare', rating: 4.6, rev: 287, dist: '2.0 km', img: '⚕️', color: '#7C3AED', addr: 'Tema, Community 1', phone: '+233 30 321 5566', hours: 'Mon-Sat 8AM-8PM', products: [
    const PharmacyProduct(id: 7, name: 'Cetrizine 10mg', cat: 'Allergy', price: 'GH₵ 6', img: '🤧', stock: true),
    const PharmacyProduct(id: 8, name: 'BP Monitor', cat: 'Devices', price: 'GH₵ 250', img: '🩺', stock: true),
  ]),
];

final List<InsuranceCo> mockInsurance = [
  const InsuranceCo(id: 1, name: 'NHIS - National Health Insurance', tag: 'Government Scheme', rating: 4.5, rev: 12400, img: '🇬🇭', color: '#0D6E4F', type: 'Public', plans: [
    InsurancePlan(name: 'NHIS Basic', price: 'GH₵ 30/yr', cover: 'OPD, Generics, Emergency', limit: 'Unlimited visits'),
  ]),
  const InsuranceCo(id: 2, name: 'Acacia Health Insurance', tag: 'Comprehensive Private', rating: 4.8, rev: 3200, img: '🌿', color: '#2563EB', type: 'Private', plans: [
    InsurancePlan(name: 'Silver', price: 'GH₵ 150/mo', cover: 'OPD + Inpatient', limit: 'GH₵ 50,000/yr'),
    InsurancePlan(name: 'Gold', price: 'GH₵ 280/mo', cover: 'Full Cover + Dental', limit: 'GH₵ 150,000/yr'),
    InsurancePlan(name: 'Platinum', price: 'GH₵ 500/mo', cover: 'Premium + International', limit: 'GH₵ 500,000/yr'),
  ]),
  const InsuranceCo(id: 3, name: 'Metropolitan Health', tag: 'Family & Corporate', rating: 4.7, rev: 2100, img: '🏛️', color: '#7C3AED', type: 'Private', plans: [
    InsurancePlan(name: 'Individual', price: 'GH₵ 120/mo', cover: 'OPD + Inpatient', limit: 'GH₵ 40,000/yr'),
    InsurancePlan(name: 'Family (4)', price: 'GH₵ 350/mo', cover: 'Family of 4', limit: 'GH₵ 100,000/yr'),
  ]),
];

final List<StoreVendor> mockStoreVendors = [
  StoreVendor(id: 1, name: 'MedEquip Ghana', tag: 'Premium Medical Supplies', rating: 4.9, rev: 412, img: '🏪', color: '#1E3A5F', products: [
    const StoreProduct(id: 's1', name: 'Digital Blood Pressure Monitor', cat: 'Monitoring', price: 'GH₵ 280', img: '🩺', stock: true, desc: 'Automatic upper arm BP monitor'),
    const StoreProduct(id: 's2', name: 'Pulse Oximeter', cat: 'Monitoring', price: 'GH₵ 85', img: '🫁', stock: true),
    const StoreProduct(id: 's3', name: 'Digital Thermometer', cat: 'Monitoring', price: 'GH₵ 35', img: '🌡️', stock: true),
  ]),
  StoreVendor(id: 2, name: 'HealthPlus Store', tag: 'Your Wellness Partner', rating: 4.7, rev: 287, img: '💚', color: '#0D6E4F', products: [
    const StoreProduct(id: 's4', name: 'Wheelchair - Foldable', cat: 'Mobility', price: 'GH₵ 1,200', img: '♿', stock: true),
    const StoreProduct(id: 's5', name: 'Walking Crutches (Pair)', cat: 'Mobility', price: 'GH₵ 180', img: '🦯', stock: true),
  ]),
];

final List<Appointment> mockAppointments = [
  const Appointment(id: '1', docName: 'Dr. Ama Mensah', spec: 'General Practitioner', type: 'At Clinic', date: '14 Feb 2026', time: '10:00 AM', status: 'upcoming'),
  const Appointment(id: '2', docName: 'Dr. Kwame Asante', spec: 'Cardiologist', type: 'Video Call', date: '14 Feb 2026', time: '11:30 AM', status: 'upcoming'),
  const Appointment(id: '3', docName: 'Dr. Efua Boateng', spec: 'Pediatrician', type: 'At Clinic', date: '10 Feb 2026', time: '02:00 PM', status: 'completed'),
  const Appointment(id: '4', docName: 'Dr. Yaw Osei', spec: 'Dermatologist', type: 'At Clinic', date: '3 Jan 2026', time: '09:15 AM', status: 'completed'),
];

// Sample video URLs (short public clips)
const _v1 = 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';
const _v2 = 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
const _v3 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4';
const _v4 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4';
const _v5 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4';
const _v6 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4';
const _v7 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4';

final List<MedClip> mockMedClips = [
  // ── For You ──
  const MedClip(id: 1, title: 'Managing diabetes: diet and medication', docName: 'Dr. Ama Mensah', docSpec: 'GP', docAv: 'AM', emoji: '🩺', category: 'foryou', likes: 342, comments: 56, videoUrl: _v1),
  const MedClip(id: 2, title: 'Heart health tips for hypertension', docName: 'Dr. Kwame Asante', docSpec: 'Cardiologist', docAv: 'KA', emoji: '❤️', category: 'foryou', likes: 518, comments: 89, videoUrl: _v2),
  const MedClip(id: 3, title: 'Child immunization schedule 2026', docName: 'Dr. Efua Boateng', docSpec: 'Pediatrician', docAv: 'EB', emoji: '👶', category: 'foryou', likes: 271, comments: 43, videoUrl: _v3),
  const MedClip(id: 4, title: 'Skin care in the tropics', docName: 'Dr. Yaw Osei', docSpec: 'Dermatologist', docAv: 'YO', emoji: '🧴', category: 'foryou', likes: 195, comments: 31, videoUrl: _v4),
  const MedClip(id: 5, title: '5 foods that lower blood pressure naturally', docName: 'Dr. Ama Mensah', docSpec: 'GP', docAv: 'AM', emoji: '🥦', category: 'foryou', likes: 623, comments: 102, videoUrl: _v5),
  // ── Following ──
  const MedClip(id: 6, title: 'When to visit the ER vs. the clinic', docName: 'Dr. Kwame Asante', docSpec: 'Cardiologist', docAv: 'KA', emoji: '🚑', category: 'following', likes: 412, comments: 67, videoUrl: _v6),
  const MedClip(id: 7, title: 'Prenatal vitamins: what you really need', docName: 'Dr. Abena Frimpong', docSpec: 'Gynecologist', docAv: 'AF', emoji: '🤰', category: 'following', likes: 287, comments: 45, videoUrl: _v7),
  const MedClip(id: 8, title: 'Understanding your lab results', docName: 'Dr. Ama Mensah', docSpec: 'GP', docAv: 'AM', emoji: '🔬', category: 'following', likes: 356, comments: 58, videoUrl: _v1),
  const MedClip(id: 9, title: 'Mental health check-in: anxiety tips', docName: 'Dr. Esi Amponsah', docSpec: 'Psychologist', docAv: 'EA', emoji: '🧠', category: 'following', likes: 491, comments: 73, videoUrl: _v2),
  // ── Trending ──
  const MedClip(id: 10, title: 'Malaria prevention in rainy season', docName: 'Dr. Ama Mensah', docSpec: 'GP', docAv: 'AM', emoji: '🦟', category: 'trending', likes: 1204, comments: 231, videoUrl: _v3),
  const MedClip(id: 11, title: 'How to read your prescription correctly', docName: 'Samuel Antwi', docSpec: 'Pharmacist', docAv: 'SA', emoji: '💊', category: 'trending', likes: 893, comments: 145, videoUrl: _v4),
  const MedClip(id: 12, title: 'Sickle cell: myths vs. facts', docName: 'Dr. Kwame Asante', docSpec: 'Cardiologist', docAv: 'KA', emoji: '🩸', category: 'trending', likes: 1567, comments: 312, videoUrl: _v5),
  const MedClip(id: 13, title: 'First aid basics everyone should know', docName: 'Dr. Efua Boateng', docSpec: 'Pediatrician', docAv: 'EB', emoji: '🩹', category: 'trending', likes: 2103, comments: 287, videoUrl: _v6),
  const MedClip(id: 14, title: 'Eye care: screen time damage control', docName: 'Dr. Kofi Danso', docSpec: 'Optometrist', docAv: 'KD', emoji: '👁️', category: 'trending', likes: 756, comments: 98, videoUrl: _v7),
];

final List<HpCategory> mockHpCategories = [
  HpCategory(name: 'Nurses', icon: '👩‍⚕️', color: '#E63946', bg: '#FDE8EA', pros: [
    const Doctor(id: 101, name: 'Grace Addo', specialty: 'Registered Nurse', about: 'Wound Care, IV Therapy, Patient Education', rating: 4.9, reviews: 187, dist: '0.5 km', price: 'GH₵ 25', av: 'GA'),
    const Doctor(id: 102, name: 'Mercy Owusu', specialty: 'Midwife', about: 'Prenatal Care, Delivery, Postnatal Support', rating: 4.8, reviews: 234, dist: '1.1 km', price: 'GH₵ 30', av: 'MO'),
    const Doctor(id: 103, name: 'Ruth Tetteh', specialty: 'Pediatric Nurse', about: 'Child Care, Immunization, Growth Monitoring', rating: 4.7, reviews: 156, dist: '2.3 km', price: 'GH₵ 28', av: 'RT'),
  ]),
  HpCategory(name: 'Physiotherapists', icon: '🏋️', color: '#2563EB', bg: '#EBF2FF', pros: [
    const Doctor(id: 201, name: 'Emmanuel Darko', specialty: 'Sports Physiotherapy', about: 'Sports Injury, Rehab, Manual Therapy', rating: 4.9, reviews: 145, dist: '1.8 km', price: 'GH₵ 60', av: 'ED'),
    const Doctor(id: 202, name: 'Linda Mensah', specialty: 'Neuro Physiotherapy', about: 'Stroke Rehab, Balance, Neurological', rating: 4.7, reviews: 98, dist: '3.2 km', price: 'GH₵ 65', av: 'LM'),
  ]),
  HpCategory(name: 'Pharmacists', icon: '💊', color: '#0D6E4F', bg: '#E8F5EF', pros: [
    const Doctor(id: 301, name: 'Samuel Antwi', specialty: 'Clinical Pharmacist', about: 'Drug Interactions, Medication Review, Counseling', rating: 4.8, reviews: 312, dist: '0.6 km', price: 'GH₵ 20', av: 'SA'),
    const Doctor(id: 302, name: 'Patricia Boakye', specialty: 'Community Pharmacist', about: 'OTC Advice, Prescription, Compounding', rating: 4.6, reviews: 178, dist: '1.4 km', price: 'GH₵ 15', av: 'PB'),
  ]),
  HpCategory(name: 'Lab Technicians', icon: '🔬', color: '#7C3AED', bg: '#F3EEFF', pros: [
    const Doctor(id: 401, name: 'Isaac Kwarteng', specialty: 'Medical Lab Scientist', about: 'Blood Work, Urinalysis, Microbiology', rating: 4.8, reviews: 203, dist: '2.0 km', price: 'GH₵ 35', av: 'IK'),
    const Doctor(id: 402, name: 'Felicia Asare', specialty: 'Lab Technologist', about: 'Hematology, Chemistry, Parasitology', rating: 4.7, reviews: 124, dist: '1.5 km', price: 'GH₵ 30', av: 'FA'),
  ]),
  HpCategory(name: 'Optometrists', icon: '👁️', color: '#D97706', bg: '#FEF3C7', pros: [
    const Doctor(id: 501, name: 'Dr. Kofi Danso', specialty: 'Optometrist', about: 'Eye Exams, Refraction, Contact Lenses', rating: 4.9, reviews: 267, dist: '1.0 km', price: 'GH₵ 50', av: 'KD'),
  ]),
  HpCategory(name: 'Nutritionists', icon: '🥗', color: '#0D6E4F', bg: '#E8F5EF', pros: [
    const Doctor(id: 601, name: 'Abigail Osei', specialty: 'Clinical Nutritionist', about: 'Diet Plans, Diabetes Nutrition, Weight Management', rating: 4.8, reviews: 189, dist: '1.6 km', price: 'GH₵ 40', av: 'AO'),
    const Doctor(id: 602, name: 'Daniel Appiah', specialty: 'Sports Nutritionist', about: 'Performance Nutrition, Supplements, Meal Plans', rating: 4.6, reviews: 143, dist: '2.8 km', price: 'GH₵ 45', av: 'DA'),
  ]),
  HpCategory(name: 'Psychologists', icon: '🧠', color: '#E63946', bg: '#FDE8EA', pros: [
    const Doctor(id: 701, name: 'Dr. Esi Amponsah', specialty: 'Clinical Psychologist', about: 'CBT, Anxiety, Depression, Trauma', rating: 4.9, reviews: 321, dist: '1.3 km', price: 'GH₵ 80', av: 'EA'),
    const Doctor(id: 702, name: 'Nana Yaw Boateng', specialty: 'Counseling Psychologist', about: 'Marriage Counseling, Grief, Stress Management', rating: 4.7, reviews: 198, dist: '2.5 km', price: 'GH₵ 60', av: 'NB'),
  ]),
  HpCategory(name: 'Dentists', icon: '🦷', color: '#2563EB', bg: '#EBF2FF', pros: [
    const Doctor(id: 801, name: 'Dr. Akua Sarpong', specialty: 'General Dentist', about: 'Fillings, Cleaning, Extraction, Whitening', rating: 4.8, reviews: 245, dist: '0.9 km', price: 'GH₵ 55', av: 'AS'),
    const Doctor(id: 802, name: 'Dr. Kojo Mensah', specialty: 'Orthodontist', about: 'Braces, Aligners, Jaw Correction', rating: 4.9, reviews: 178, dist: '3.1 km', price: 'GH₵ 100', av: 'KM'),
  ]),
  HpCategory(name: 'Radiologists', icon: '📡', color: '#7C3AED', bg: '#F3EEFF', pros: [
    const Doctor(id: 901, name: 'Dr. Rita Amoah', specialty: 'Diagnostic Radiologist', about: 'X-Ray, Ultrasound, CT, MRI Interpretation', rating: 4.8, reviews: 156, dist: '2.3 km', price: 'GH₵ 70', av: 'RA'),
  ]),
];

const mockProfile = UserProfile(
  name: 'Kofi Agyeman',
  id: 'MG-2026-0847',
  bloodType: 'O+',
  height: '175 cm',
  weight: '78 kg',
  genotype: 'AA',
);

final List<FollowUp> mockFollowUps = [
  const FollowUp(id: 'f1', docName: 'Dr. Kwame Asante', spec: 'Cardiologist', reason: 'Blood pressure check after medication change', date: '28 Feb 2026', time: '09:00 AM', type: 'scheduled', note: 'Bring BP log'),
  const FollowUp(id: 'f2', docName: 'Dr. Ama Mensah', spec: 'General Practitioner', reason: 'Diabetes review – HbA1c follow-up', date: '15 Mar 2026', time: '02:00 PM', type: 'scheduled'),
  const FollowUp(id: 'f3', docName: 'Dr. Yaw Osei', spec: 'Dermatologist', reason: 'Skin treatment review', date: '22 Mar 2026', time: '11:00 AM', type: 'scheduled', note: 'Continue prescribed cream'),
  const FollowUp(id: 'f5', docName: 'Dr. Abena Frimpong', spec: 'Gynecologist', reason: 'Annual wellness check', date: '1 Apr 2026', time: '09:30 AM', type: 'recommended', note: 'Doctor recommended after last visit'),
  const FollowUp(id: 'f4', docName: 'Dr. Efua Boateng', spec: 'Pediatrician', reason: 'Post-visit check (child)', date: '5 Feb 2026', time: '10:30 AM', type: 'completed'),
];

final List<Map<String, String>> quickActionsPage1 = [
  {'icon': '🩺', 'label': 'Doctors', 'key': 'telehealth'},
  {'icon': '👩‍⚕️', 'label': 'Health Pros', 'key': 'health-pros'},
  {'icon': '🏥', 'label': 'Hospitals', 'key': 'hospitals'},
  {'icon': '💊', 'label': 'Pharmacy', 'key': 'pharmacy'},
  {'icon': '🤖', 'label': 'AI Chat', 'key': 'chat'},
  {'icon': '🚑', 'label': 'Ambulance', 'key': 'ambulance'},
  {'icon': '🛡️', 'label': 'Insurance', 'key': 'insurance'},
  {'icon': '🏪', 'label': 'Store', 'key': 'health-store'},
];

final List<Map<String, String>> quickActionsPage2 = [
  {'icon': '🎬', 'label': 'Med Clips', 'key': 'medclips'},
  {'icon': '🎁', 'label': 'Refer', 'key': 'referral'},
  {'icon': '⏰', 'label': 'Reminders', 'key': 'reminders'},
  {'icon': '❤️', 'label': 'Vitals', 'key': 'vitals'},
  {'icon': '📅', 'label': 'Appts', 'key': 'appointments'},
  {'icon': '💳', 'label': 'Wallet', 'key': 'wallet'},
  {'icon': '📞', 'label': 'Video Call', 'key': 'telehealth'},
  {'icon': '🔄', 'label': 'Follow up', 'key': 'follow-up'},
];

final List<Map<String, String>> quickActions = quickActionsPage1;

final List<Map<String, dynamic>> aiHealthTools = [
  {'icon': '🧠', 'title': 'Symptom Triage', 'desc': 'AI severity check', 'key': 'symptom-triage'},
  {'icon': '📊', 'title': 'Med Adherence', 'desc': 'Track & predict', 'key': 'med-adherence'},
  {'icon': '🛡️', 'title': 'Pre-Auth Check', 'desc': 'Insurance coverage', 'key': 'pre-auth'},
  {'icon': '🔬', 'title': 'Lab Interpreter', 'desc': 'Results explained', 'key': 'lab-interpreter'},
];

/// Legacy profileData Map for backward compatibility
final Map<String, String> profileData = {
  'name': mockProfile.name,
  'id': mockProfile.id,
  'bloodType': mockProfile.bloodType,
  'height': mockProfile.height,
  'weight': mockProfile.weight,
  'genotype': mockProfile.genotype,
};
