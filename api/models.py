from django.utils import timezone
from django.db import models
from django.contrib.auth.models import AbstractUser


def return_date_time():
    return timezone.now() + timezone.timedelta(days=10)

# Create Patients models here.
class Patients(models.Model):
    patient_id = models.AutoField(primary_key=True)
    first_name = models.CharField(max_length=30)
    last_name = models.CharField(max_length=30)
    date_of_birth = models.DateField()
    gender = models.CharField(max_length=10)
    address = models.CharField(max_length=100)
    contact_number = models.CharField(max_length=15)
    email = models.EmailField(unique=True)
    medical_history = models.CharField(max_length=50, unique=True)

    class Meta:
        db_table = 'patients'
    def __str__(self):
        return f"{self.first_name} {self.last_name} ({self.medical_history})"
class Doctors(models.Model):
    doctor_id = models.AutoField(primary_key=True)
    first_name = models.CharField(max_length=30)
    last_name = models.CharField(max_length=30)
    specialty = models.CharField(max_length=50)
    email = models.EmailField(unique=True)
    contact_number = models.CharField(max_length=15)
    available_schedule = models.CharField(max_length=100)
    license_number = models.CharField(max_length=50, unique=True)
   
    class Meta:
        db_table = 'doctors'
    def __str__(self):
        return f"Dr. {self.first_name} {self.last_name} - {self.specialty} ({self.license_number})"
class Appointments(models.Model):
    appointment_id = models.AutoField(primary_key=True)
    patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    doctor = models.ForeignKey(Doctors, on_delete=models.CASCADE)
    ##appointment_date = models.DateTimeField(default=return_date_time)
    ##appointment_time = models.TimeField()
    purpose = models.TextField()
    status = models.CharField(max_length=20)  # e.g., Scheduled, Completed, Canceled
    ##created_at = models.DateField(auto_now_add=True)
    ##print("appointment created at:", created_at)

    class Meta:
        db_table = 'appointments'
    def __str__(self):
        return f"Appointment on {self.appointment_id} for {self.patient} with {self.doctor}"  
class Prescription(models.Model):
    prescription_id = models.AutoField(primary_key=True)
    patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    doctor = models.ForeignKey(Doctors, on_delete=models.CASCADE)
    prescription_date = models.DateField(auto_now_add=True)
    medication_name = models.CharField(max_length=100)
    dosage = models.CharField(max_length=50)
    frequency = models.CharField(max_length=50)
    duration  = models.CharField(max_length=50)
    notes = models.TextField()

    class Meta:
        db_table = 'prescription'
    def __str__(self):
        return f"Prescription for {self.Patients} - {self.medication_name} by {self.doctor}"
class Ambulance(models.Model):
    AVAILABILITY_CHOICES = [
        ('Available', 'Available'),
        ('On Duty', 'On Duty'),
        ('Maintenance', 'Maintenance'),
    ]

    ambulance_id = models.AutoField(primary_key=True)
    ambulance_number = models.CharField(max_length=10, null=True, blank=True)
    availability = models.CharField(
        max_length=15,
        choices=AVAILABILITY_CHOICES,
        default='Available'
    )
    driver_id=models.CharField(max_length=50, null=True, blank=True)
    last_service_date = models.DateField(null=True, blank=True)

    class Meta:
        db_table = 'ambulance'
    def __str__(self):
        return f"Ambulance {self.ambulance_number} - {self.availability}"
    
class MedicalRecord(models.Model):
    record_id = models.AutoField(primary_key=True)
    Patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    Doctor = models.ForeignKey(Doctors, on_delete=models.CASCADE)
    record_date = models.DateField(auto_now_add=True)
    Diagnosis = models.TextField()
    treatment = models.TextField()
    class Meta:
        db_table = 'medical_records'
    def __str__(self):
        return f"Medical Record for {self.Patients} on {self.record_date}"
class Billing(models.Model):
    bill_id = models.AutoField(primary_key=True)
    Patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    Appointment = models.ForeignKey(Appointments, on_delete=models.CASCADE)
    total_amount  = models.DecimalField(max_digits=10, decimal_places=2)
    payment_date = models.DateField()
    Payment_status = models.BooleanField(default=False)
    Insurance_provider = models.CharField(max_length=100, blank=True, null=True)
    class Meta:
        db_table = 'billing'

    def __str__(self):
        return f"Billing Info for {self.Patients} - Amount Due: {self.amount_due} - Paid: {self.is_paid}" 
class Room(models.Model):
    room_id = models.AutoField(primary_key=True)
    room_number = models.CharField(max_length=10, unique=True)
    room_type_id = models.CharField(max_length=50)
    capacity = models.IntegerField()
    class Meta:
        db_table = 'rooms'
    def __str__(self):
        return f"Room {self.room_number} - {self.room_type} - Occupied: {self.is_occupied}"
class Staff(models.Model):
    staff_id = models.AutoField(primary_key=True)
    first_name = models.CharField(max_length=30)
    last_name = models.CharField(max_length=30)
    role = models.CharField(max_length=50)
    ##department_id = models.ForeignKey(Department, on_delete=models.SET_NULL, null=True, blank=True)
    class Meta:
        db_table = 'staff'
    def __str__(self):
        return f"{self.first_name} {self.last_name} - {self.role} ({self.staff_id})" 
class Department(models.Model):
    department_id = models.AutoField(primary_key=True)
    department_name = models.CharField(max_length=50, unique=True)
    location = models.CharField(max_length=100)
    class Meta:
        db_table = 'departments'
    def __str__(self):
        return f"Department: {self.department_name} - Location: {self.location}"


# ------------------------------
# Inventory Categories
# ------------------------------
class InventoryCategory(models.Model):
    category_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100)
    description = models.CharField(max_length=255, blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "item_categories"

    def __str__(self):
        return self.name

# ------------------------------
# Suppliers
# ------------------------------
class Supplier(models.Model):
    supplier_name = models.CharField(max_length=150)
    phone = models.CharField(max_length=20, blank=True, null=True)
    email = models.EmailField(max_length=100, blank=True, null=True)
    address = models.CharField(max_length=255, blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.supplier_name


# ------------------------------
# Inventory Items
# ------------------------------
class InventoryItem(models.Model):
    item_name = models.CharField(max_length=150)
    category = models.ForeignKey(InventoryCategory, on_delete=models.SET_NULL, null=True)
    supplier = models.ForeignKey(Supplier, on_delete=models.SET_NULL, null=True)
    unit = models.CharField(max_length=50)  # Box, Piece, Roll, Tablet etc.
    reorder_level = models.IntegerField(default=10)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.item_name


# ------------------------------
# Inventory Stock (Current Quantity)
# ------------------------------

class Supplier(models.Model):
    supplier_id = models.AutoField(primary_key=True)
    supplier_name = models.CharField(max_length=150)
    phone = models.CharField(max_length=20, null=True, blank=True)
    email = models.EmailField(null=True, blank=True)
    address = models.TextField(null=True, blank=True)

    class Meta:
        db_table = "suppliers"

    def __str__(self):
        return self.supplier_name


class InventoryItem(models.Model):
    item_id = models.AutoField(primary_key=True)
    item_name = models.CharField(max_length=150)
    category = models.ForeignKey(InventoryCategory, on_delete=models.SET_NULL, null=True)
    supplier = models.ForeignKey(Supplier, on_delete=models.SET_NULL, null=True)
    unit = models.CharField(max_length=50, default="pcs")   # pcs, box, pack, ml
    reorder_level = models.IntegerField(default=0)

    class Meta:
        db_table = "inventory_items"

    def __str__(self):
        return self.item_name
#------------------------------
# Stock Issues
#------------------------------
class StockIssue(models.Model):
    issue_id = models.AutoField(primary_key=True)

    item = models.ForeignKey(
        InventoryItem,
        on_delete=models.CASCADE,
        db_column='item_id'
    )

    department = models.ForeignKey(
        Department,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        db_column='department_id'
    )

    quantity = models.IntegerField()
    issued_to = models.CharField(max_length=100, null=True, blank=True)
    issue_date = models.DateField(null=True, blank=True)
    remarks = models.TextField(null=True, blank=True)

    class Meta:
        db_table = "stock_issue"

    def __str__(self):
        return f"Issue {self.issue_id} - {self.item.name}"

#------------------------------
# Stock Returns
#------------------------------
class StockReturn(models.Model):
    return_id = models.AutoField(primary_key=True)
    
    item = models.ForeignKey(
        InventoryItem,
        on_delete=models.CASCADE,
        db_column='item_id'
    )
    
    department = models.ForeignKey(
        Department,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        db_column='department_id'
    )
    
    quantity = models.IntegerField()
    return_date = models.DateField(null=True, blank=True)
    reason = models.CharField(max_length=150, null=True, blank=True)

    class Meta:
        db_table = "stock_return"

    def __str__(self):
        return f"Return {self.return_id} - {self.item.name}"
#------------------------------
# Damage Stock
#------------------------------
class DamageStock(models.Model):

    REASON_CHOICES = [
        ('Expired', 'Expired'),
        ('Damaged', 'Damaged'),
        ('Lost', 'Lost'),
    ]

    damage_id = models.AutoField(primary_key=True)
    item = models.ForeignKey(
        InventoryItem,
        on_delete=models.CASCADE,
        db_column='item_id'
    )
    quantity = models.IntegerField()
    reason = models.CharField(max_length=20, choices=REASON_CHOICES)
    reported_date = models.DateField(null=True, blank=True)

    class Meta:
        db_table = "damage_stock"

    def __str__(self):
        return f"{self.item.name} - {self.reason}"
    
#------------------------------
# Lab Tests 
#------------------------------
class LabTest(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    test_name = models.CharField(max_length=100)
    test_date = models.DateField()
    results = models.TextField()

    class Meta:
        db_table = "lab_tests"

    def __str__(self):
        return f"Lab Test: {self.test_name} for {self.Patients} on {self.test_date}"
class Allergy(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    allergen = models.CharField(max_length=100)
    reaction = models.TextField()
    class Meta:
        db_table = 'allergies'
    def __str__(self):
        return f"Allergy: {self.allergen} for {self.Patients}"
class Immunization(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    vaccine_name = models.CharField(max_length=100)
    date_administered = models.DateField()
    class Meta:
        db_table = 'immunizations'
    def __str__(self):
        return f"Immunization: {self.vaccine_name} for {self.Patients} on {self.date_administered}"
class EmergencyContact(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    name = models.CharField(max_length=100)
    relationship = models.CharField(max_length=50)
    phone_number = models.CharField(max_length=15)
    class Meta:
        db_table = 'emergency_contacts'
    def __str__(self):
        return f"Emergency Contact: {self.name} ({self.relationship}) for {self.Patients}"
    
class Surgery(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    doctor = models.ForeignKey(Doctors, on_delete=models.CASCADE)
    surgery_date = models.DateTimeField()
    surgery_type = models.CharField(max_length=100)
    notes = models.TextField()
    class Meta:
        db_table = 'surgeries'
    def __str__(self):
        return f"Surgery: {self.surgery_type} for {self.Patients} by {self.doctor} on {self.surgery_date}"
class Shift(models.Model):
    staff = models.ForeignKey(Staff, on_delete=models.CASCADE)
    shift_date = models.DateField()
    start_time = models.TimeField()
    end_time = models.TimeField()
    class Meta:
        db_table = 'shifts'
    def __str__(self):
        return f"Shift for {self.staff} on {self.shift_date} from {self.start_time} to {self.end_time}"
class Feedback(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    feedback_date = models.DateField(auto_now_add=True)
    comments = models.TextField()
    rating = models.IntegerField()
    class Meta:
        db_table = 'feedbacks'
    def __str__(self):
        return f"Feedback from {self.Patients} on {self.feedback_date} - Rating: {self.rating}"
class InsuranceInfo(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    provider_name = models.CharField(max_length=100)
    policy_number = models.CharField(max_length=50)
    coverage_details = models.TextField()
    class Meta:
        db_table = 'insurance_info'
    def __str__(self):
        return f"Insurance Info for {self.Patients} - Provider: {self.provider_name}"
class VisitHistory(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    visit_date = models.DateField()
    reason_for_visit = models.TextField()
    attending_doctor = models.ForeignKey(Doctors, on_delete=models.SET_NULL, null=True, blank=True)
    class Meta:
        db_table = 'visit_histories'
    def __str__(self):
        return f"Visit on {self.visit_date} for {self.Patients} - Doctor: {self.attending_doctor}"
class PaymentRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    payment_date = models.DateField(auto_now_add=True)
    amount_paid = models.DecimalField(max_digits=10, decimal_places=2)
    payment_method = models.CharField(max_length=50)
    class Meta:
        db_table = 'payment_records'
    def __str__(self):
        return f"Payment of {self.amount_paid} by {self.Patients} on {self.payment_date}"
class Referral(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    referred_by = models.ForeignKey(Doctors, on_delete=models.CASCADE, related_name='referrals_made')
    referred_to = models.CharField(max_length=100)
    referral_date = models.DateField(auto_now_add=True)
    reason = models.TextField()
    class Meta:
        db_table = 'referrals'
    def __str__(self):
        return f"Referral for {self.Patients} by {self.referred_by} to {self.referred_to} on {self.referral_date}"
class VitalSign(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    measurement_date = models.DateTimeField(auto_now_add=True)
    blood_pressure = models.CharField(max_length=20)
    heart_rate = models.IntegerField()
    temperature = models.DecimalField(max_digits=4, decimal_places=1)
    respiratory_rate = models.IntegerField()
    class Meta:
        db_table = 'vital_signs'
    def __str__(self):
        return f"Vital Signs for {self.Patients} on {self.measurement_date}"
class RoomAssignment(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    assignment_date = models.DateField(auto_now_add=True)
    discharge_date = models.DateField(null=True, blank=True)
    class Meta:
        db_table = 'room_assignments'
    def __str__(self):
        return f"Room Assignment: {self.Patients} to Room {self.room.room_number} on {self.assignment_date}"
class MedicationInventory(models.Model):
    medication_name = models.CharField(max_length=100)
    quantity_in_stock = models.IntegerField()
    expiration_date = models.DateField()
    class Meta:
        db_table = 'medication_inventory'
    def __str__(self):
        return f"Medication Inventory: {self.medication_name} - Stock: {self.quantity_in_stock}"
class SurgerySchedule(models.Model):
    surgery = models.ForeignKey(Surgery, on_delete=models.CASCADE)
    scheduled_date = models.DateTimeField()
    operating_room = models.CharField(max_length=50)
    class Meta:
        db_table = 'surgery_schedules'
    def __str__(self):
        return f"Surgery Schedule: {self.surgery} in OR {self.operating_room} on {self.scheduled_date}"
class StaffAttendance(models.Model):
    staff = models.ForeignKey(Staff, on_delete=models.CASCADE)
    attendance_date = models.DateField()
    status = models.CharField(max_length=20)  # e.g., Present, Absent, Leave

    class Meta:
        db_table = 'staff_attendance'
    def __str__(self):
        return f"Attendance for {self.staff} on {self.attendance_date} - Status: {self.status}"
class EquipmentMaintenance(models.Model):
    equipment_name = models.CharField(max_length=100)
    maintenance_date = models.DateField()
    technician = models.CharField(max_length=100)
    notes = models.TextField()
    class Meta:
        db_table = 'equipment_maintenance'
    def __str__(self):
        return f"Equipment Maintenance: {self.equipment_name} on {self.maintenance_date} by {self.technician}"
class ShiftSchedule(models.Model):
    staff = models.ForeignKey(Staff, on_delete=models.CASCADE)
    scheduled_date = models.DateField()
    start_time = models.TimeField()
    end_time = models.TimeField()

    class Meta:
        db_table = 'shift_schedules'
    def __str__(self):
        return f"Shift Schedule for {self.staff} on {self.scheduled_date} from {self.start_time} to {self.end_time}"
class PatientsAllergyRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    allergen = models.CharField(max_length=100)
    severity = models.CharField(max_length=50)
    notes = models.TextField()
    class Meta:
        db_table = 'patients_allergy_records'
    def __str__(self):
        return f"Allergy Record: {self.allergen} for {self.Patients} - Severity: {self.severity}"
class PatientsConditionMonitor(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    condition_name = models.CharField(max_length=100)
    monitor_date = models.DateTimeField(auto_now_add=True)
    status = models.CharField(max_length=50)
    notes = models.TextField()
    class Meta:
        db_table = 'patients_condition_monitors'
    def __str__(self):
        return f"Condition Monitor: {self.condition_name} for {self.Patients} on {self.monitor_date} - Status: {self.status}"
class DietaryRestriction(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    restriction = models.CharField(max_length=100)
    notes = models.TextField()
    class Meta:
        db_table = 'dietary_restrictions'
    def __str__(self):
        return f"Dietary Restriction: {self.restriction} for {self.Patients}"
class PhysicalTherapySession(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    therapist_name = models.CharField(max_length=100)
    session_date = models.DateTimeField()
    notes = models.TextField()
    class Meta:
        db_table = 'physical_therapy_sessions'
    def __str__(self):
        return f"Physical Therapy Session for {self.Patients} with {self.therapist_name} on {self.session_date}"
class MentalHealthRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    assessment_date = models.DateField()
    diagnosis = models.TextField()
    treatment_plan = models.TextField()
    class Meta:
        db_table = 'mental_health_records'
    def __str__(self):
        return f"Mental Health Record for {self.Patients} on {self.assessment_date} - Diagnosis: {self.diagnosis}"
class Covid19VaccinationRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    vaccine_type = models.CharField(max_length=100)
    dose_number = models.IntegerField()
    vaccination_date = models.DateField()
    class Meta:
        db_table = 'covid19_vaccination_records'
    def __str__(self):
        return f"COVID-19 Vaccination Record for {self.Patients} - {self.vaccine_type} Dose {self.dose_number} on {self.vaccination_date}"
class TelehealthAppointment(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    doctor = models.ForeignKey(Doctors, on_delete=models.CASCADE)
    appointment_date = models.DateTimeField()
    platform_used = models.CharField(max_length=100)
    notes = models.TextField()
    class Meta:
        db_table = 'telehealth_appointments'
    def __str__(self):
        return f"Telehealth Appointment for {self.Patients} with {self.doctor} on {self.appointment_date} via {self.platform_used}"
class HomeCareVisit(models.Model):
    visit_id = models.AutoField(primary_key=True)
    Patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    nurse = models.CharField(max_length=100)
    visit_date = models.DateTimeField()
    notes = models.TextField()
    class Meta:
        db_table = 'home_care_visit'
    def __str__(self):
        return f"Home Care Visit for {self.Patients} by {self.caregiver_name} on {self.visit_date}"
class PatientsSupportGroup(models.Model):
    group_id= models.AutoField(primary_key=True)
    Patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    group_name = models.CharField(max_length=100)
    joined_date = models.DateTimeField()
    notes = models.TextField()
    class Meta:
        db_table = 'patients_support_group'
    def __str__(self):
        return f"Support Group: {self.group_name} for {self.Patients} on {self.meeting_date}"
class HealthInsuranceClaim(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    claim_number = models.CharField(max_length=50, unique=True)
    claim_date = models.DateField()
    amount_claimed = models.DecimalField(max_digits=10, decimal_places=2)
    status = models.CharField(max_length=50)

    class Meta:
        db_table = 'health_insurance_claim'
    def __str__(self):
        return f"Health Insurance Claim {self.claim_number} for {self.Patients} - Status: {self.status}"
class MedicalEquipmentUsage(models.Model):
    usage_id = models.AutoField(primary_key=True)
    equipment_name = models.CharField(max_length=100)
    Patient = models.ForeignKey(Patients, on_delete=models.CASCADE)
    used_by = models.ForeignKey(Staff, on_delete=models.CASCADE)
    usage_date = models.DateTimeField()
    duration_minutes = models.IntegerField()
    notes = models.TextField()
    class Meta:
        db_table = 'medical_equipment_usage'
    def __str__(self):
        return f"Medical Equipment Usage: {self.equipment_name} by {self.used_by} on {self.usage_date}"
class PatientsTransportationRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    transport_date = models.DateTimeField()
    from_location = models.CharField(max_length=100)
    to_location = models.CharField(max_length=100)
    transport_method = models.CharField(max_length=50)
    class Meta:
        db_table = 'patients_transportation_records'
    def __str__(self):
        return f"Transportation Record for {self.Patients} from {self.from_location} to {self.to_location} on {self.transport_date}"
class HealthEducationSession(models.Model):
    session_id = models.AutoField(primary_key=True)
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    topic = models.CharField(max_length=100)
    session_date = models.DateTimeField()
    educator_name = models.CharField(max_length=100)
    notes = models.TextField()

    class Meta:
        db_table = 'health_education_session'
    def __str__(self):
        return f"Health Education Session: {self.session_topic} for {self.Patients} on {self.session_date} by {self.educator_name}"
class PatientsSatisfactionSurvey(models.Model): 
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    survey_date = models.DateField(auto_now_add=True)
    overall_rating = models.IntegerField()
    comments = models.TextField()

    class Meta:
        db_table = 'patients_satisfaction_surveys'
    def __str__(self):
        return f"Satisfaction Survey for {self.Patients} on {self.survey_date} - Rating: {self.overall_rating}"
class EmergencyRoomVisit(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    visit_date = models.DateTimeField()
    reason_for_visit = models.TextField()
    treatment_given = models.TextField()
    class Meta:
        db_table = 'emergency_room_visits'
    def __str__(self):
        return f"Emergency Room Visit for {self.Patients} on {self.visit_date} - Reason: {self.reason_for_visit}"
class PatientsReferralFollowUp(models.Model):
    referral = models.ForeignKey(Referral, on_delete=models.CASCADE)
    follow_up_date = models.DateField()
    outcome = models.TextField()
    notes = models.TextField()

    class Meta:
        db_table = 'patients_referral_follow_ups'
    def __str__(self):
        return f"Referral Follow-Up for {self.referral.Patients} on {self.follow_up_date} - Outcome: {self.outcome}"
    
class HealthRiskAssessment(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    assessment_date = models.DateField(auto_now_add=True)
    risk_factors = models.TextField()
    recommendations = models.TextField()

    def __str__(self):
        return f"Health Risk Assessment for {self.Patients} on {self.assessment_date}"
class ChronicDiseaseManagement(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    disease_name = models.CharField(max_length=100)
    management_plan = models.TextField()
    last_review_date = models.DateField()

    def __str__(self):
        return f"Chronic Disease Management for {self.Patients} - Disease: {self.disease_name}"
class PatientsMedicationAdherence(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    medication_name = models.CharField(max_length=100)
    adherence_rate = models.DecimalField(max_digits=5, decimal_places=2)  # Percentage
    last_updated = models.DateField(auto_now=True)

    def __str__(self):
        return f"Medication Adherence for {self.Patients} - {self.medication_name}: {self.adherence_rate}%"
class RehabilitationProgram(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    program_name = models.CharField(max_length=100)
    start_date = models.DateField()
    end_date = models.DateField()
    progress_notes = models.TextField()

    def __str__(self):
        return f"Rehabilitation Program: {self.program_name} for {self.Patients} from {self.start_date} to {self.end_date}" 
class PatientsGeneticInfo(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    gene_name = models.CharField(max_length=100)
    mutation_details = models.TextField()
    implications = models.TextField()

    def __str__(self):
        return f"Genetic Info for {self.Patients} - Gene: {self.gene_name}"
class HealthMonitoringDevice(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    device_name = models.CharField(max_length=100)
    measurement_date = models.DateTimeField(auto_now_add=True)
    measurement_value = models.CharField(max_length=100)

    def __str__(self):
        return f"Health Monitoring Device: {self.device_name} for {self.Patients} on {self.measurement_date} - Value: {self.measurement_value}"
class PatientsLifestyleHabits(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    habit_type = models.CharField(max_length=100)  # e.g., Smoking, Alcohol, Exercise
    description = models.TextField()
    last_updated = models.DateField(auto_now=True)

    def __str__(self):
        return f"Lifestyle Habit: {self.habit_type} for {self.Patients}"
class EnvironmentalExposureRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    exposure_type = models.CharField(max_length=100)  # e.g., Chemical, Radiation
    exposure_date = models.DateField()
    health_effects = models.TextField()

    def __str__(self):
        return f"Environmental Exposure: {self.exposure_type} for {self.Patients} on {self.exposure_date}"
class PatientsCarePlan(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    care_plan_details = models.TextField()
    start_date = models.DateField()
    end_date = models.DateField()

    def __str__(self):
        return f"Care Plan for {self.Patients} from {self.start_date} to {self.end_date}"
class HealthScreeningRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    screening_type = models.CharField(max_length=100)
    screening_date = models.DateField()
    results = models.TextField()

    def __str__(self):
        return f"Health Screening: {self.screening_type} for {self.Patients} on {self.screening_date}"
class PatientsAppointmentReminder(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    appointment = models.ForeignKey(Appointments, on_delete=models.CASCADE)
    reminder_date = models.DateTimeField()
    sent_status = models.BooleanField(default=False)

    def __str__(self):
        return f"Appointment Reminder for {self.Patients} - Appointment on {self.appointment.appointment_date} - Sent: {self.sent_status}"
    
    class NutritionConsultation(models.Model):
        Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
        consultant_name = models.CharField(max_length=100)
        consultation_date = models.DateTimeField()
        recommendations = models.TextField()

        def __str__(self):
            return f"Nutrition Consultation for {self.Patients} with {self.consultant_name} on {self.consultation_date}"
class PatientsExerciseProgram(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    program_name = models.CharField(max_length=100)
    start_date = models.DateField()
    end_date = models.DateField()
    progress_notes = models.TextField()

    def __str__(self):
        return f"Exercise Program: {self.program_name} for {self.Patients} from {self.start_date} to {self.end_date}"
class SleepPatternRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    record_date = models.DateField()
    sleep_duration_hours = models.DecimalField(max_digits=4, decimal_places=2)
    sleep_quality = models.CharField(max_length=50)

    def __str__(self):
        return f"Sleep Pattern for {self.Patients} on {self.record_date} - Duration: {self.sleep_duration_hours} hours - Quality: {self.sleep_quality}"  
class StressManagementSession(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    session_date = models.DateTimeField()
    techniques_used = models.TextField()
    notes = models.TextField()

    def __str__(self):
        return f"Stress Management Session for {self.Patients} on {self.session_date}"  
class PatientsHealthGoal(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    goal_description = models.TextField()
    target_date = models.DateField()
    progress_notes = models.TextField()

    def __str__(self):
        return f"Health Goal for {self.Patients} - Goal: {self.goal_description} - Target Date: {self.target_date}"
class AlternativeTherapyRecord(models.Model):
    Patients = models.ForeignKey(Patients, on_delete=models.CASCADE)
    therapy_type = models.CharField(max_length=100)  # e.g., Acupuncture, Chiropractic
    session_date = models.DateTimeField()
    practitioner_name = models.CharField(max_length=100)
    notes = models.TextField()

    def __str__(self):
        return f"Alternative Therapy: {self.therapy_type} for {self.Patients} with {self.practitioner_name} on {self.session_date}" 

# Extend Django's built-in User model
class CustomUser(AbstractUser):
    # Map Django's `id` attribute to the existing database column `user_id`.
    # Many existing tables and legacy SQL may use `user_id` as the PK column.
    # Using `db_column='user_id'` lets Django refer to `user.id` while the
    # underlying column remains `user_id`, avoiding risky manual ALTERs.
    id = models.AutoField(primary_key=True, db_column='user_id')

    email = models.EmailField(unique=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    last_login = models.DateTimeField(null=True, blank=True)

    groups = models.ManyToManyField(
        'auth.Group',
        related_name='customuser_set',
        blank=True,
        help_text='The groups this user belongs to.'
    )
    user_permissions = models.ManyToManyField(
        'auth.Permission',
        related_name='customuser_set',
        blank=True,
        help_text='Specific permissions for this user.'
    )

    class Meta:
        db_table = 'users'

    def __str__(self):
        return self.username

# Roles table
class Role(models.Model):
    name = models.CharField(max_length=50, unique=True)
    description = models.TextField(blank=True, null=True)
    class Meta:
        db_table = "roles"
    def __str__(self):
        return self.name

# Mapping table (Many-to-Many relationship between users and roles)
class UserRole(models.Model):
    user = models.ForeignKey(CustomUser, on_delete=models.CASCADE, related_name="user_roles")
    role = models.ForeignKey(Role, on_delete=models.CASCADE, related_name="role_users")
    assigned_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "user_roles"
        unique_together = ('user', 'role')  # Prevent duplicate role assignment

    def __str__(self):
        return f"{self.user.username} → {self.role.name}"    
