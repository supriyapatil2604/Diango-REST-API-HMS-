from django.shortcuts import render

from rest_framework import viewsets
from rest_framework import generics, permissions, status
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework_simplejwt.tokens import RefreshToken
from .models import CustomUser, Role, UserRole
from .serializers import UserSerializer, RoleSerializer, UserRoleSerializer
from .models import Patients
from .serializers import PatientsSerializer
from .serializers import DoctorsSerializer
from .models import Doctors
from .models import Appointments
from .serializers import AppointmentsSerializer
from .models import Prescription
from .serializers import PrescriptionSerializer 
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
from .models import StockIssue
from .models import StockReturn
from .models import DamageStock
from .models import (PatientsAppointmentReminder, PatientsReferralFollowUp, HealthRiskAssessment, ChronicDiseaseManagement, 
                    PatientsMedicationAdherence, RehabilitationProgram, PatientsGeneticInfo, 
                    HealthMonitoringDevice, PatientsLifestyleHabits, EmergencyRoomVisit, Immunization,
                    Allergy, InsuranceInfo, VisitHistory, PaymentRecord, 
                    Referral, VitalSign, RoomAssignment, MedicationInventory, SurgerySchedule, StaffAttendance,
                    EquipmentMaintenance, PatientsAllergyRecord, PatientsConditionMonitor,
                    DietaryRestriction, PhysicalTherapySession, MentalHealthRecord, Covid19VaccinationRecord,
                    TelehealthAppointment, HomeCareVisit, PatientsSupportGroup, 
                    HealthInsuranceClaim, MedicalEquipmentUsage, PatientsTransportationRecord, 
                    HealthEducationSession, PatientsSatisfactionSurvey)
from .serializers import InventoryCategorySerializer
from .serializers import InventoryItemSerializer
from .serializers import StaffMemberSerializer
from .serializers import RoomSerializer
from .serializers import BillingRecordSerializer
from .serializers import MedicalRecordSerializer
from .serializers import DepartmentSerializer
from .serializers import LabTestSerializer
from .serializers import SupplierSerializer
from .serializers import ShiftScheduleSerializer
from .serializers import FeedbackSerializer
from .serializers import AmbulanceSerializer
from .serializers import EmergencyContactSerializer
from .serializers import SurgerySerializer
from .serializers import StockIssueSerializer
from .serializers import StockReturnSerializer
from .serializers import (PatientsAppointmentReminderSerializer,DamageStockSerializer, PatientsReferralFollowUpSerializer,
                        HealthRiskAssessmentSerializer, ChronicDiseaseManagementSerializer, 
                        PatientsMedicationAdherenceSerializer, RehabilitationProgramSerializer,
                        PatientsGeneticInfoSerializer, HealthMonitoringDeviceSerializer,
                        PatientsLifestyleHabitsSerializer, EmergencyRoomVisitSerializer,
                        ImmunizationSerializer,
                        AllergySerializer, EmergencyContactSerializer, SurgerySerializer, 
                        FeedbackSerializer, InsuranceInfoSerializer, VisitHistorySerializer,
                        PaymentRecordSerializer, ReferralSerializer, VitalSignSerializer,
                        RoomAssignmentSerializer, MedicationInventorySerializer, SurgeryScheduleSerializer,
                        StaffAttendanceSerializer, EquipmentMaintenanceSerializer, ShiftScheduleSerializer,
                        PatientsAllergyRecordSerializer, PatientsConditionMonitorSerializer,
                        DietaryRestrictionSerializer, PhysicalTherapySessionSerializer,
                        MentalHealthRecordSerializer, Covid19VaccinationRecordSerializer,
                        TelehealthAppointmentSerializer, HomeCareVisitSerializer,
                        PatientsSupportGroupSerializer, HealthInsuranceClaimSerializer,
                        MedicalEquipmentUsageSerializer, PatientsTransportationRecordSerializer,
                        HealthEducationSessionSerializer, PatientsSatisfactionSurveySerializer)

# ------------------------------
# Patient Categories
# ------------------------------
class PatientsViewSet(viewsets.ModelViewSet):
    queryset = Patients.objects.all()
    serializer_class = PatientsSerializer

# ------------------------------
# Doctors Categories
# ------------------------------
class DoctorsViewSet(viewsets.ModelViewSet):
    queryset = Doctors.objects.all()
    serializer_class = DoctorsSerializer


# ------------------------------
# Appointment Categories
# ------------------------------
class AppointmentsViewSet(viewsets.ModelViewSet):
    queryset = Appointments.objects.all()
    serializer_class = AppointmentsSerializer

# ------------------------------
# Prescription Categories
# ------------------------------    
class PrescriptionViewSet(viewsets.ModelViewSet):
    queryset = Prescription.objects.all()
    serializer_class = PrescriptionSerializer

# ------------------------------
# Inventory Categories
# ------------------------------
class InventoryCategoryViewSet(viewsets.ModelViewSet):
    queryset = InventoryCategory.objects.all()
    print(queryset.query)
    serializer_class = InventoryCategorySerializer

# ------------------------------
# Suppliers
# ------------------------------
class SupplierViewSet(viewsets.ModelViewSet):
    queryset = Supplier.objects.all()
    serializer_class = SupplierSerializer

# ------------------------------
# Inventory Items
# ------------------------------
class InventoryItemViewSet(viewsets.ModelViewSet):
    queryset = InventoryItem.objects.all()
    serializer_class = InventoryItemSerializer


# ------------------------------
# Inventory Stock (Read-only)
# ------------------------------
class DamageStockViewSet(viewsets.ReadOnlyModelViewSet):
    queryset = DamageStock.objects.select_related("item")
    serializer_class = DamageStockSerializer


# ------------------------------
# Stock In (Auto stock update via signals)
# ------------------------------
class StockIssueViewSet(viewsets.ModelViewSet):
    queryset = StockIssue.objects.select_related("item")
    serializer_class = StockIssueSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)


# ------------------------------
# Stock Out (Auto stock update via signals)
# ------------------------------
class StockReturnViewSet(viewsets.ModelViewSet):
    queryset = StockReturn.objects.select_related("item")
    serializer_class = StockReturnSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
    
# ------------------------------
# Ambulance Categories  
# ------------------------------  
class AmbulanceViewSet(viewsets.ModelViewSet):
    queryset = Ambulance.objects.all()
    serializer_class = AmbulanceSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)

class MedicalRecordViewSet(viewsets.ModelViewSet):
    queryset = MedicalRecord.objects.all()
    serializer_class = MedicalRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class StaffViewSet(viewsets.ModelViewSet):
    queryset = Staff.objects.all()
    serializer_class = StaffMemberSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class RoomViewSet(viewsets.ModelViewSet):
    queryset = Room.objects.all()
    serializer_class = RoomSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class BillingViewSet(viewsets.ModelViewSet):
    queryset = Billing.objects.all()
    serializer_class = BillingRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class DepartmentViewSet(viewsets.ModelViewSet):
    queryset = Department.objects.all()
    serializer_class = DepartmentSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class LabTestViewSet(viewsets.ModelViewSet):
    queryset = LabTest.objects.all()
    serializer_class = LabTestSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class SupplierViewSet(viewsets.ModelViewSet):
    queryset = Supplier.objects.all()
    serializer_class = SupplierSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class ShiftScheduleViewSet(viewsets.ModelViewSet):
    queryset = ShiftSchedule.objects.all()
    serializer_class = ShiftScheduleSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class FeedbackViewSet(viewsets.ModelViewSet):
    queryset = Feedback.objects.all()
    serializer_class = FeedbackSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class EmergencyContactViewSet(viewsets.ModelViewSet):
    queryset = EmergencyContact.objects.all()
    serializer_class = EmergencyContactSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class SurgeryViewSet(viewsets.ModelViewSet):
    queryset = Surgery.objects.all()
    serializer_class = SurgerySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class billingViewSet(viewsets.ModelViewSet):
    queryset = Billing.objects.all()
    serializer_class = BillingRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
    
class PatientsAppointmentReminderViewSet(viewsets.ModelViewSet):
    queryset = PatientsAppointmentReminder.objects.all()
    serializer_class = PatientsAppointmentReminderSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)

class PatientsMedicationAdherenceViewSet(viewsets.ModelViewSet):
    queryset = PatientsMedicationAdherence.objects.all()
    serializer_class = PatientsMedicationAdherenceSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class RehabilitationProgramViewSet(viewsets.ModelViewSet):
    queryset = RehabilitationProgram.objects.all()
    serializer_class = RehabilitationProgramSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsGeneticInfoViewSet(viewsets.ModelViewSet):
    queryset = PatientsGeneticInfo.objects.all()
    serializer_class = PatientsGeneticInfoSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class HealthMonitoringDeviceViewSet(viewsets.ModelViewSet):
    queryset = HealthMonitoringDevice.objects.all()
    serializer_class = HealthMonitoringDeviceSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsLifestyleHabitsViewSet(viewsets.ModelViewSet):
    queryset = PatientsLifestyleHabits.objects.all()
    serializer_class = PatientsLifestyleHabitsSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class EmergencyRoomVisitViewSet(viewsets.ModelViewSet):
    queryset = EmergencyRoomVisit.objects.all()
    serializer_class = EmergencyRoomVisitSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class ImmunizationViewSet(viewsets.ModelViewSet):
    queryset = Immunization.objects.all()
    serializer_class = ImmunizationSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class AllergyViewSet(viewsets.ModelViewSet):
    queryset = Allergy.objects.all()
    serializer_class = AllergySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class InsuranceInfoViewSet(viewsets.ModelViewSet):
    queryset = InsuranceInfo.objects.all()
    serializer_class = InsuranceInfoSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class VisitHistoryViewSet(viewsets.ModelViewSet):
    queryset = VisitHistory.objects.all()
    serializer_class = VisitHistorySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PaymentRecordViewSet(viewsets.ModelViewSet):
    queryset = PaymentRecord.objects.all()
    serializer_class = PaymentRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class ReferralViewSet(viewsets.ModelViewSet):
    queryset = Referral.objects.all()
    serializer_class = ReferralSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class VitalSignViewSet(viewsets.ModelViewSet):
    queryset = VitalSign.objects.all()
    serializer_class = VitalSignSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class RoomAssignmentViewSet(viewsets.ModelViewSet):
    queryset = RoomAssignment.objects.all()
    serializer_class = RoomAssignmentSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
    
class MedicationInventoryViewSet(viewsets.ModelViewSet):
    queryset = MedicationInventory.objects.all()
    serializer_class = MedicationInventorySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class SurgeryScheduleViewSet(viewsets.ModelViewSet):
    queryset = SurgerySchedule.objects.all()
    serializer_class = SurgeryScheduleSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class StaffAttendanceViewSet(viewsets.ModelViewSet):
    queryset = StaffAttendance.objects.all()
    serializer_class = StaffAttendanceSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class EquipmentMaintenanceViewSet(viewsets.ModelViewSet):
    queryset = EquipmentMaintenance.objects.all()
    serializer_class = EquipmentMaintenanceSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class ShiftScheduleViewSet(viewsets.ModelViewSet):
    queryset = ShiftSchedule.objects.all()
    serializer_class = ShiftScheduleSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsAllergyRecordViewSet(viewsets.ModelViewSet):
    queryset = PatientsAllergyRecord.objects.all()
    serializer_class = PatientsAllergyRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
    
class PatientsConditionMonitorViewSet(viewsets.ModelViewSet):
    queryset = PatientsConditionMonitor.objects.all()
    serializer_class = PatientsConditionMonitorSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class DietaryRestrictionViewSet(viewsets.ModelViewSet):
    queryset = DietaryRestriction.objects.all()
    serializer_class = DietaryRestrictionSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PhysicalTherapySessionViewSet(viewsets.ModelViewSet):
    queryset = PhysicalTherapySession.objects.all()
    serializer_class = PhysicalTherapySessionSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class MentalHealthRecordViewSet(viewsets.ModelViewSet):
    queryset = MentalHealthRecord.objects.all()
    serializer_class = MentalHealthRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class Covid19VaccinationRecordViewSet(viewsets.ModelViewSet):
    queryset = Covid19VaccinationRecord.objects.all()
    serializer_class = Covid19VaccinationRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class TelehealthAppointmentViewSet(viewsets.ModelViewSet):
    queryset = TelehealthAppointment.objects.all()
    serializer_class = TelehealthAppointmentSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class HomeCareVisitViewSet(viewsets.ModelViewSet):
    queryset = HomeCareVisit.objects.all()
    serializer_class = HomeCareVisitSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsSupportGroupViewSet(viewsets.ModelViewSet):
    queryset = PatientsSupportGroup.objects.all()
    serializer_class = PatientsSupportGroupSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class HealthInsuranceClaimViewSet(viewsets.ModelViewSet):
    queryset = HealthInsuranceClaim.objects.all()
    serializer_class = HealthInsuranceClaimSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class MedicalEquipmentUsageViewSet(viewsets.ModelViewSet):
    queryset = MedicalEquipmentUsage.objects.all()
    serializer_class = MedicalEquipmentUsageSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsTransportationRecordViewSet(viewsets.ModelViewSet):
    queryset = PatientsTransportationRecord.objects.all()
    serializer_class = PatientsTransportationRecordSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class HealthEducationSessionViewSet(viewsets.ModelViewSet):
    queryset = HealthEducationSession.objects.all()
    serializer_class = HealthEducationSessionSerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsSatisfactionSurveyViewSet(viewsets.ModelViewSet):
    queryset = PatientsSatisfactionSurvey.objects.all()
    serializer_class = PatientsSatisfactionSurveySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)
class PatientsSatisfactionSurveyViewSet(viewsets.ModelViewSet):
    queryset = PatientsSatisfactionSurvey.objects.all()
    serializer_class = PatientsSatisfactionSurveySerializer

    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)


class UserRegistrationView(APIView):
    """User registration endpoint"""
    permission_classes = [permissions.AllowAny]
    
    def post(self, request):
        username = request.data.get('username')
        email = request.data.get('email')
        password = request.data.get('password')
        
        if not username or not email or not password:
            return Response(
                {'error': 'username, email, and password are required'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        if CustomUser.objects.filter(username=username).exists():
            return Response(
                {'error': 'Username already exists'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        if CustomUser.objects.filter(email=email).exists():
            return Response(
                {'error': 'Email already exists'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        user = CustomUser.objects.create_user(
            username=username,
            email=email,
            password=password
        )
        
        refresh = RefreshToken.for_user(user)
        return Response({
            'message': 'User registered successfully',
            'user': UserSerializer(user).data,
            'access': str(refresh.access_token),
            'refresh': str(refresh),
        }, status=status.HTTP_201_CREATED)


class UserListCreateView(generics.ListCreateAPIView):
    """List all users or create new user"""
    queryset = CustomUser.objects.all()
    serializer_class = UserSerializer
    permission_classes = [permissions.IsAuthenticated]


class UserDetailView(generics.RetrieveUpdateDestroyAPIView):
    """Retrieve, update or delete user"""
    queryset = CustomUser.objects.all()
    serializer_class = UserSerializer
    permission_classes = [permissions.IsAuthenticated]


class UserLoginView(APIView):
    """Custom login endpoint that returns JWT tokens and user details"""
    permission_classes = [permissions.AllowAny]

    def post(self, request):
        from django.contrib.auth import authenticate
        from django.utils import timezone
        
        username = request.data.get('username')
        password = request.data.get('password')
        
        if not username or not password:
            return Response(
                {'error': 'username and password are required'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        user = authenticate(username=username, password=password)

        if user is None:
            return Response(
                {'error': 'Invalid credentials'},
                status=status.HTTP_401_UNAUTHORIZED
            )
        
        # Update last_login
        user.last_login = timezone.now()
        user.save(update_fields=['last_login'])
        
        # Generate tokens
        refresh = RefreshToken.for_user(user)
        
        # Get user roles
        user_roles = user.user_roles.all()
        roles = [
            {
                'id': ur.role.id,
                'name': ur.role.name,
                'description': ur.role.description,
            }
            for ur in user_roles
        ]
        
        response_data = {
            'message': 'Login successful',
            'access': str(refresh.access_token),
            'refresh': str(refresh),
            'user': {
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
        }
        
        return Response(response_data, status=status.HTTP_200_OK)


class UserProfileView(APIView):
    """Get current authenticated user's profile and dashboard"""
    permission_classes = [permissions.IsAuthenticated]

    def get(self, request):
        user = request.user
        user_roles = user.user_roles.all()
        
        roles = [
            {
                'id': ur.role.id,
                'name': ur.role.name,
                'description': ur.role.description,
                'assigned_at': ur.assigned_at.isoformat() if ur.assigned_at else None
            }
            for ur in user_roles
        ]
        
        response_data = {
            'id': user.id,
            'username': user.username,
            'email': user.email,
            'first_name': user.first_name,
            'last_name': user.last_name,
            'is_active': user.is_active,
            'roles': roles,
            'created_at': user.created_at.isoformat() if user.created_at else None,
            'updated_at': user.updated_at.isoformat() if user.updated_at else None,
            'last_login': user.last_login.isoformat() if user.last_login else None,
        }
        
        return Response(response_data, status=status.HTTP_200_OK)

    def put(self, request):
        user = request.user
        serializer = UserSerializer(user, data=request.data, partial=True)
        
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_200_OK)
        
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class RoleListCreateView(generics.ListCreateAPIView):
    """List all roles or create new role"""
    queryset = Role.objects.all()
    permission_classes = [permissions.IsAuthenticated]

    def get_serializer_class(self):
        from .serializers import RoleSerializer
        return RoleSerializer


class AssignRoleView(APIView):
    """Assign a role to a user"""
    permission_classes = [permissions.IsAuthenticated]

    def post(self, request):
        user_id = request.data.get('user_id')
        role_id = request.data.get('role_id')

        try:
            user = CustomUser.objects.get(id=user_id)
            role = Role.objects.get(id=role_id)
        except (CustomUser.DoesNotExist, Role.DoesNotExist):
            return Response(
                {'error': 'User or Role not found'},
                status=status.HTTP_404_NOT_FOUND
            )

        # Check if user already has this role
        user_role, created = UserRole.objects.get_or_create(user=user, role=role)
        
        if created:
            return Response(
                {'message': f'Role {role.name} assigned to user {user.username}'},
                status=status.HTTP_201_CREATED
            )
        else:
            return Response(
                {'message': f'User {user.username} already has role {role.name}'},
                status=status.HTTP_200_OK
            )


