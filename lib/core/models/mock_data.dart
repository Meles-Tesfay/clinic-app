// Mock data models for the entire clinic app

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String experience;
  final bool isAvailable;
  final String about;
  final List<String> availableTimes;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.experience,
    required this.isAvailable,
    required this.about,
    required this.availableTimes,
  });
}

class Appointment {
  final String id;
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final AppointmentStatus status;
  final String doctorImageUrl;
  final String? queueNumber;
  final String? notes;

  const Appointment({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    required this.status,
    required this.doctorImageUrl,
    this.queueNumber,
    this.notes,
  });
}

enum AppointmentStatus { upcoming, completed, cancelled, inProgress }

class MedicalRecord {
  final String id;
  final String date;
  final String doctorName;
  final String diagnosis;
  final String notes;
  final List<String> vitals;

  const MedicalRecord({
    required this.id,
    required this.date,
    required this.doctorName,
    required this.diagnosis,
    required this.notes,
    required this.vitals,
  });
}

class Prescription {
  final String id;
  final String medication;
  final String dosage;
  final String frequency;
  final String duration;
  final String prescribedBy;
  final String date;
  final bool isActive;

  const Prescription({
    required this.id,
    required this.medication,
    required this.dosage,
    required this.frequency,
    required this.duration,
    required this.prescribedBy,
    required this.date,
    required this.isActive,
  });
}

class LabResult {
  final String id;
  final String testName;
  final String date;
  final LabStatus status;
  final String? result;
  final String orderedBy;

  const LabResult({
    required this.id,
    required this.testName,
    required this.date,
    required this.status,
    this.result,
    required this.orderedBy,
  });
}

enum LabStatus { pending, processing, ready, reviewed }

class Invoice {
  final String id;
  final String description;
  final double amount;
  final String date;
  final InvoiceStatus status;
  final String type;

  const Invoice({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.status,
    required this.type,
  });
}

enum InvoiceStatus { paid, pending, overdue }

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String time;
  final bool isRead;
  final NotificationType type;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
    required this.type,
  });
}

enum NotificationType { appointment, lab, queue, general, payment }

// ---- MOCK DATA ----

class MockData {
  static const List<Doctor> doctors = [
    Doctor(
      id: '1',
      name: 'Dr. Sarah Al-Mansouri',
      specialty: 'Cardiologist',
      imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      rating: 4.9,
      reviewCount: 127,
      experience: '12 years',
      isAvailable: true,
      about: 'Dr. Sarah Al-Mansouri is a board-certified cardiologist specializing in preventive cardiology and heart failure management.',
      availableTimes: ['9:00 AM', '10:00 AM', '11:00 AM', '2:00 PM', '3:00 PM'],
    ),
    Doctor(
      id: '2',
      name: 'Dr. Ahmed Al-Rashid',
      specialty: 'General Practitioner',
      imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      rating: 4.7,
      reviewCount: 89,
      experience: '8 years',
      isAvailable: true,
      about: 'Dr. Ahmed Al-Rashid provides comprehensive primary care for patients of all ages.',
      availableTimes: ['8:00 AM', '9:00 AM', '11:00 AM', '4:00 PM'],
    ),
    Doctor(
      id: '3',
      name: 'Dr. Noor Al-Hamdan',
      specialty: 'Dermatologist',
      imageUrl: 'https://randomuser.me/api/portraits/women/25.jpg',
      rating: 4.8,
      reviewCount: 204,
      experience: '10 years',
      isAvailable: false,
      about: 'Dr. Noor Al-Hamdan specializes in medical and cosmetic dermatology.',
      availableTimes: ['10:00 AM', '1:00 PM', '3:00 PM'],
    ),
    Doctor(
      id: '4',
      name: 'Dr. Khalid Ibrahim',
      specialty: 'Orthopedic Surgeon',
      imageUrl: 'https://randomuser.me/api/portraits/men/55.jpg',
      rating: 4.6,
      reviewCount: 156,
      experience: '15 years',
      isAvailable: true,
      about: 'Dr. Khalid Ibrahim is an expert in joint replacement and sports medicine.',
      availableTimes: ['9:00 AM', '12:00 PM', '2:00 PM'],
    ),
    Doctor(
      id: '5',
      name: 'Dr. Fatima Al-Sayed',
      specialty: 'Pediatrician',
      imageUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
      rating: 4.9,
      reviewCount: 312,
      experience: '9 years',
      isAvailable: true,
      about: 'Dr. Fatima Al-Sayed is passionate about children\'s health and development.',
      availableTimes: ['8:00 AM', '10:00 AM', '2:00 PM', '4:00 PM'],
    ),
  ];

  static const List<Appointment> appointments = [
    Appointment(
      id: '1',
      doctorName: 'Dr. Sarah Al-Mansouri',
      specialty: 'Cardiologist',
      date: 'Today, Aug 10',
      time: '10:00 AM',
      status: AppointmentStatus.upcoming,
      doctorImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      queueNumber: 'A-007',
    ),
    Appointment(
      id: '2',
      doctorName: 'Dr. Ahmed Al-Rashid',
      specialty: 'General Practitioner',
      date: 'Aug 15, 2026',
      time: '9:00 AM',
      status: AppointmentStatus.upcoming,
      doctorImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    ),
    Appointment(
      id: '3',
      doctorName: 'Dr. Noor Al-Hamdan',
      specialty: 'Dermatologist',
      date: 'Aug 2, 2026',
      time: '3:00 PM',
      status: AppointmentStatus.completed,
      doctorImageUrl: 'https://randomuser.me/api/portraits/women/25.jpg',
      notes: 'Follow up in 2 weeks.',
    ),
  ];

  static const List<MedicalRecord> records = [
    MedicalRecord(
      id: '1',
      date: 'Aug 2, 2026',
      doctorName: 'Dr. Noor Al-Hamdan',
      diagnosis: 'Mild Eczema',
      notes: 'Prescribed topical corticosteroid. Advised to avoid irritants and use hypoallergenic skincare.',
      vitals: ['BP: 120/80', 'HR: 72 bpm', 'Temp: 37.0°C', 'SpO2: 99%'],
    ),
    MedicalRecord(
      id: '2',
      date: 'Jul 14, 2026',
      doctorName: 'Dr. Ahmed Al-Rashid',
      diagnosis: 'Upper Respiratory Infection',
      notes: 'Prescribed antibiotics for 7 days. Rest and hydration recommended.',
      vitals: ['BP: 118/76', 'HR: 85 bpm', 'Temp: 38.2°C', 'SpO2: 97%'],
    ),
  ];

  static const List<Prescription> prescriptions = [
    Prescription(
      id: '1',
      medication: 'Hydrocortisone Cream 1%',
      dosage: 'Apply thin layer',
      frequency: 'Twice daily',
      duration: '14 days',
      prescribedBy: 'Dr. Noor Al-Hamdan',
      date: 'Aug 2, 2026',
      isActive: true,
    ),
    Prescription(
      id: '2',
      medication: 'Amoxicillin 500mg',
      dosage: '1 tablet',
      frequency: 'Three times daily',
      duration: '7 days',
      prescribedBy: 'Dr. Ahmed Al-Rashid',
      date: 'Jul 14, 2026',
      isActive: false,
    ),
    Prescription(
      id: '3',
      medication: 'Cetirizine 10mg',
      dosage: '1 tablet',
      frequency: 'Once daily (at night)',
      duration: 'Ongoing',
      prescribedBy: 'Dr. Noor Al-Hamdan',
      date: 'Aug 2, 2026',
      isActive: true,
    ),
  ];

  static const List<LabResult> labResults = [
    LabResult(
      id: '1',
      testName: 'Complete Blood Count (CBC)',
      date: 'Aug 3, 2026',
      status: LabStatus.ready,
      result: 'All values within normal range. WBC: 6.2, RBC: 4.8, Hgb: 14.2',
      orderedBy: 'Dr. Ahmed Al-Rashid',
    ),
    LabResult(
      id: '2',
      testName: 'Lipid Panel',
      date: 'Aug 5, 2026',
      status: LabStatus.processing,
      orderedBy: 'Dr. Sarah Al-Mansouri',
    ),
    LabResult(
      id: '3',
      testName: 'Thyroid Function (TSH)',
      date: 'Aug 8, 2026',
      status: LabStatus.pending,
      orderedBy: 'Dr. Sarah Al-Mansouri',
    ),
  ];

  static const List<Invoice> invoices = [
    Invoice(
      id: '1',
      description: 'Consultation - Dr. Noor Al-Hamdan',
      amount: 150.00,
      date: 'Aug 2, 2026',
      status: InvoiceStatus.paid,
      type: 'Consultation',
    ),
    Invoice(
      id: '2',
      description: 'Lab Test - CBC',
      amount: 80.00,
      date: 'Aug 3, 2026',
      status: InvoiceStatus.paid,
      type: 'Lab',
    ),
    Invoice(
      id: '3',
      description: 'Consultation - Dr. Sarah Al-Mansouri',
      amount: 200.00,
      date: 'Aug 10, 2026',
      status: InvoiceStatus.pending,
      type: 'Consultation',
    ),
    Invoice(
      id: '4',
      description: 'Lab Test - Lipid Panel',
      amount: 120.00,
      date: 'Aug 5, 2026',
      status: InvoiceStatus.pending,
      type: 'Lab',
    ),
  ];

  static const List<AppNotification> notifications = [
    AppNotification(
      id: '1',
      title: 'Appointment Reminder',
      body: 'Your appointment with Dr. Sarah Al-Mansouri is today at 10:00 AM.',
      time: '30 min ago',
      isRead: false,
      type: NotificationType.appointment,
    ),
    AppNotification(
      id: '2',
      title: 'Queue Update',
      body: 'You are number 7 in the queue. Estimated wait: 20 minutes.',
      time: '1 hour ago',
      isRead: false,
      type: NotificationType.queue,
    ),
    AppNotification(
      id: '3',
      title: 'Lab Result Ready',
      body: 'Your CBC results are ready. Tap to view.',
      time: 'Aug 3',
      isRead: true,
      type: NotificationType.lab,
    ),
    AppNotification(
      id: '4',
      title: 'Payment Confirmed',
      body: 'Payment of SAR 150.00 for Dr. Noor Al-Hamdan consultation received.',
      time: 'Aug 2',
      isRead: true,
      type: NotificationType.payment,
    ),
  ];
}
