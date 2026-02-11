from rest_framework import serializers
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer
from .models import Patients
from .models import Doctors
from .models import Appointments
from .models import Prescription
from .models import InventoryCategory
from .models import InventoryItem
from .models import Staff
from .models import Room
from .models import Billing
from .models import MedicalRecord
from .models import Department
from .models import LabTest
from .models import Supplier
from .models import ShiftSchedule
from .models import Feedback
from .models import Ambulance
from .models import EmergencyContact
from .models import Surgery
from .models import StockReturn
from .models import StockIssue
from .models import DamageStock
from .models import InventoryItem
from .models import (PatientsAppointmentReminder,PatientsReferralFollowUp, HealthRiskAssessment, ChronicDiseaseManagement, 
                    PatientsMedicationAdherence, RehabilitationProgram, PatientsGeneticInfo, 
                    HealthMonitoringDevice, PatientsLifestyleHabits, EmergencyRoomVisit, Immunization,
                    Allergy, EmergencyContact, Surgery, Feedback, InsuranceInfo, VisitHistory, PaymentRecord, 
                    Referral, VitalSign, RoomAssignment, MedicationInventory, SurgerySchedule, StaffAttendance,
                    EquipmentMaintenance, ShiftSchedule, PatientsAllergyRecord, PatientsConditionMonitor,
                    DietaryRestriction, PhysicalTherapySession, MentalHealthRecord, Covid19VaccinationRecord,
                    TelehealthAppointment, HomeCareVisit, PatientsSupportGroup, 
                    HealthInsuranceClaim, MedicalEquipmentUsage, PatientsTransportationRecord, 
                    HealthEducationSession, PatientsSatisfactionSurvey)
from .models import CustomUser, Role, UserRole


class PatientsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Patients
        fields = '__all__'
class DoctorsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Doctors
        fields = '__all__'
class AppointmentsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Appointments
        fields = '__all__'
class PrescriptionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Prescription
        fields = '__all__'
class InventoryCategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = InventoryCategory
        fields = '__all__'
class InventoryItemSerializer(serializers.ModelSerializer):
    class Meta:
        model = InventoryItem
        fields = '__all__'
class StaffMemberSerializer(serializers.ModelSerializer):
    class Meta:
        model = Staff
        fields = '__all__'  
class RoomSerializer(serializers.ModelSerializer):
    class Meta:
        model = Room
        fields = '__all__'
class BillingRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = Billing
        fields = '__all__'
class MedicalRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = MedicalRecord
        fields = '__all__'  
class DepartmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = Department
        fields = '__all__'
class LabTestSerializer(serializers.ModelSerializer):
    class Meta:
        model = LabTest
        fields = '__all__'
class SupplierSerializer(serializers.ModelSerializer):
    class Meta:
        model = Supplier
        fields = '__all__'

class ShiftScheduleSerializer(serializers.ModelSerializer):
    class Meta:
        model = ShiftSchedule
        fields = '__all__'
class FeedbackSerializer(serializers.ModelSerializer):
    class Meta:
        model = Feedback
        fields = '__all__'

class AmbulanceSerializer(serializers.ModelSerializer): 
    class Meta:
        model = Ambulance
        fields = '__all__'
class EmergencyContactSerializer(serializers.ModelSerializer):
    class Meta:
        model = EmergencyContact
        fields = '__all__'
class SurgerySerializer(serializers.ModelSerializer):
    class Meta:
        model = Surgery
        fields = '__all__'
class StockIssueSerializer(serializers.ModelSerializer):
    class Meta:
        model = StockIssue
        fields = '__all__'
class StockReturnSerializer(serializers.ModelSerializer):
    class Meta:
        model = StockReturn
        fields = '__all__'
class InventoryItemSerializer(serializers.ModelSerializer):
    class Meta:
        model = InventoryItem
        fields = '__all__'
class DamageStockSerializer(serializers.ModelSerializer):
    class Meta:
        model = DamageStock
        fields = '__all__'
class PatientsReferralFollowUpSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsReferralFollowUp
        fields = '__all__'
class HealthRiskAssessmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = HealthRiskAssessment
        fields = '__all__'
class ChronicDiseaseManagementSerializer(serializers.ModelSerializer):
    class Meta:
        model = ChronicDiseaseManagement
        fields = '__all__'
class PatientsMedicationAdherenceSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsMedicationAdherence
        fields = '__all__'
class RehabilitationProgramSerializer(serializers.ModelSerializer):
    class Meta:
        model = RehabilitationProgram
        fields = '__all__'
class PatientsGeneticInfoSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsGeneticInfo
        fields = '__all__'
class HealthMonitoringDeviceSerializer(serializers.ModelSerializer):
    class Meta:
        model = HealthMonitoringDevice
        fields = '__all__'
class PatientsLifestyleHabitsSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsLifestyleHabits
        fields = '__all__'
class EmergencyRoomVisitSerializer(serializers.ModelSerializer):
    class Meta:
        model = EmergencyRoomVisit
        fields = '__all__'
class ImmunizationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Immunization
        fields = '__all__'
class AllergySerializer(serializers.ModelSerializer):
    class Meta:
        model = Allergy
        fields = '__all__'
class EmergencyContactSerializer(serializers.ModelSerializer):
    class Meta:
        model = EmergencyContact
        fields = '__all__'
class SurgerySerializer(serializers.ModelSerializer):
    class Meta:
        model = Surgery
        fields = '__all__'
class FeedbackSerializer(serializers.ModelSerializer):
    class Meta:
        model = Feedback
        fields = '__all__'
class InsuranceInfoSerializer(serializers.ModelSerializer):
    class Meta:
        model = InsuranceInfo
        fields = '__all__'
class VisitHistorySerializer(serializers.ModelSerializer):
    class Meta:
        model = VisitHistory
        fields = '__all__'
class PaymentRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = PaymentRecord
        fields = '__all__'
class ReferralSerializer(serializers.ModelSerializer):
    class Meta:
        model = Referral
        fields = '__all__'
class VitalSignSerializer(serializers.ModelSerializer):
    class Meta:
        model = VitalSign
        fields = '__all__'
class RoomAssignmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = RoomAssignment
        fields = '__all__'
class MedicationInventorySerializer(serializers.ModelSerializer):
    class Meta:
        model = MedicationInventory
        fields = '__all__'
class SurgeryScheduleSerializer(serializers.ModelSerializer):
    class Meta:
        model = SurgerySchedule
        fields = '__all__'
class StaffAttendanceSerializer(serializers.ModelSerializer):
    class Meta:
        model = StaffAttendance
        fields = '__all__'
class EquipmentMaintenanceSerializer(serializers.ModelSerializer):
    class Meta:
        model = EquipmentMaintenance
        fields = '__all__'
class ShiftScheduleSerializer(serializers.ModelSerializer):
    class Meta:
        model = ShiftSchedule
        fields = '__all__'
class PatientsAllergyRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsAllergyRecord
        fields = '__all__'
class PatientsConditionMonitorSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsConditionMonitor
        fields = '__all__'
class DietaryRestrictionSerializer(serializers.ModelSerializer):
    class Meta:
        model = DietaryRestriction
        fields = '__all__'
class PhysicalTherapySessionSerializer(serializers.ModelSerializer):
    class Meta:
        model = PhysicalTherapySession
        fields = '__all__'
        
class HealthEducationSessionSerializer(serializers.ModelSerializer):
    class Meta:
        model = HealthEducationSession
        fields = '__all__'
class PatientsAppointmentReminderSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsAppointmentReminder
        fields = '__all__'

class MentalHealthRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = MentalHealthRecord
        fields = '__all__'
class Covid19VaccinationRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = Covid19VaccinationRecord
        fields = '__all__'
class TelehealthAppointmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = TelehealthAppointment
        fields = '__all__'
class HomeCareVisitSerializer(serializers.ModelSerializer):
    class Meta:
        model = HomeCareVisit
        fields = '__all__'
class PatientsSupportGroupSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsSupportGroup
        fields = '__all__'
class HealthInsuranceClaimSerializer(serializers.ModelSerializer):
    class Meta:
        model = HealthInsuranceClaim
        fields = '__all__'
class MedicalEquipmentUsageSerializer(serializers.ModelSerializer):
    class Meta:
        model = MedicalEquipmentUsage
        fields = '__all__'
class PatientsTransportationRecordSerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsTransportationRecord
        fields = '__all__'
class PatientsSatisfactionSurveySerializer(serializers.ModelSerializer):
    class Meta:
        model = PatientsSatisfactionSurvey
        fields = '__all__'


# ============================
# User Authentication Serializers
# ============================

from rest_framework_simplejwt.serializers import TokenObtainPairSerializer


# User Registration Serializer
class UserRegistrationSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, min_length=8)
    password2 = serializers.CharField(write_only=True, min_length=8)

    class Meta:
        model = CustomUser
        fields = ('id', 'username', 'email', 'first_name', 'last_name', 'password', 'password2')

    def validate(self, data):
        if data['password'] != data['password2']:
            raise serializers.ValidationError({'password': 'Passwords must match.'})
        return data

    def create(self, validated_data):
        validated_data.pop('password2')
        user = CustomUser.objects.create_user(**validated_data)
        return user


# Custom JWT Token Serializer
class CustomTokenObtainPairSerializer(TokenObtainPairSerializer):
    @classmethod
    def get_token(cls, user):
        token = super().get_token(user)
        token['username'] = user.username
        token['email'] = user.email
        return token


# Serializer for Role
class RoleSerializer(serializers.ModelSerializer):
    class Meta:
        model = Role
        fields = ['id', 'name', 'description']


# Serializer for UserRole (mapping)
class UserRoleSerializer(serializers.ModelSerializer):
    role = RoleSerializer(read_only=True)

    class Meta:
        model = UserRole
        fields = ['id', 'user', 'role', 'assigned_at']


# Serializer for User
class UserSerializer(serializers.ModelSerializer):
    user_roles = UserRoleSerializer(many=True, read_only=True)

    class Meta:
        model = CustomUser
        fields = ['id', 'username', 'email', 'first_name', 'last_name', 'is_active', 'user_roles']


class CustomTokenObtainPairSerializer(TokenObtainPairSerializer):
    """Custom JWT serializer that includes user data in response"""
    @classmethod
    def get_token(cls, user):
        token = super().get_token(user)
        token['username'] = user.username
        token['email'] = user.email
        token['id'] = user.id
        token['first_name'] = user.first_name
        token['last_name'] = user.last_name
        return token

    def validate(self, attrs):
        data = super().validate(attrs)
        # Add user details to response
        user = self.user
        user_roles = user.user_roles.all()
        roles = [
            {
                'id': ur.role.id,
                'name': ur.role.name,
                'description': ur.role.description,
            }
            for ur in user_roles
        ]
        
        data['user'] = {
            'id': user.id,
            'username': user.username,
            'email': user.email,
            'first_name': user.first_name,
            'last_name': user.last_name,
            'is_active': user.is_active,
            'roles': roles,
            'created_at': user.created_at.isoformat() if user.created_at else None,
            'last_login': user.last_login.isoformat() if user.last_login else None,
        }
        return data