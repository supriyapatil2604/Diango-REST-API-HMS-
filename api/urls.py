from django.urls import path, include
from rest_framework.routers import DefaultRouter 
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
from .views import (
    UserListCreateView, UserDetailView, RoleListCreateView, AssignRoleView,
    UserRegistrationView, UserLoginView, UserProfileView,
    PatientsViewSet, DoctorsViewSet, AppointmentsViewSet, PrescriptionViewSet,
    InventoryCategoryViewSet, SupplierViewSet, RoomViewSet, StaffViewSet,
    InventoryItemViewSet, DamageStockViewSet, StockIssueViewSet, StockReturnViewSet,
    AmbulanceViewSet, MedicalRecordViewSet, billingViewSet,
    PatientsAppointmentReminderViewSet, PatientsMedicationAdherenceViewSet,
    RehabilitationProgramViewSet, PatientsGeneticInfoViewSet,
    HealthMonitoringDeviceViewSet, PatientsLifestyleHabitsViewSet,
    EmergencyRoomVisitViewSet, ImmunizationViewSet, AllergyViewSet,
    EmergencyContactViewSet, SurgeryViewSet, FeedbackViewSet,
    InsuranceInfoViewSet, VisitHistoryViewSet, PaymentRecordViewSet,
    ReferralViewSet, VitalSignViewSet, RoomAssignmentViewSet,
    MedicationInventoryViewSet, SurgeryScheduleViewSet, StaffAttendanceViewSet,
    EquipmentMaintenanceViewSet, ShiftScheduleViewSet, PatientsAllergyRecordViewSet,
    PatientsConditionMonitorViewSet, DietaryRestrictionViewSet,
    PhysicalTherapySessionViewSet, MentalHealthRecordViewSet,
    Covid19VaccinationRecordViewSet, TelehealthAppointmentViewSet,
    HomeCareVisitViewSet, PatientsSupportGroupViewSet,
    HealthInsuranceClaimViewSet, MedicalEquipmentUsageViewSet,
    PatientsTransportationRecordViewSet, HealthEducationSessionViewSet,
    PatientsSatisfactionSurveyViewSet,DepartmentViewSet
)

router = DefaultRouter()
router.register(r'patient', PatientsViewSet)
router.register(r'doctors', DoctorsViewSet)
router.register(r'appointment', AppointmentsViewSet)
router.register(r'ambulance', AmbulanceViewSet)
router.register(r'prescription', PrescriptionViewSet)
router.register(r'inventory-category', InventoryCategoryViewSet)
router.register(r'supplier', SupplierViewSet)
router.register(r'inventory-item', InventoryItemViewSet)
router.register(r'damaged-stock', DamageStockViewSet)
router.register(r'stock-issue', StockIssueViewSet)
router.register(r'stock-return', StockReturnViewSet)
router.register(r'medical-record', MedicalRecordViewSet)
router.register(r'billing', billingViewSet)
router.register(r'room', RoomViewSet)
router.register(r'staff', StaffViewSet)
router.register(r'departments',DepartmentViewSet)
router.register(r'patients-appointment-reminder', PatientsAppointmentReminderViewSet)
router.register(r'patients-medication-adherence', PatientsMedicationAdherenceViewSet)
router.register(r'rehabilitation-program', RehabilitationProgramViewSet)
router.register(r'patients-genetic-info', PatientsGeneticInfoViewSet)
router.register(r'health-monitoring-device', HealthMonitoringDeviceViewSet)
router.register(r'patients-lifestyle-habits', PatientsLifestyleHabitsViewSet)
router.register(r'emergency-room-visit', EmergencyRoomVisitViewSet)
router.register(r'immunization', ImmunizationViewSet)
router.register(r'allergy', AllergyViewSet)
router.register(r'emergency-contact', EmergencyContactViewSet)
router.register(r'surgery', SurgeryViewSet)
router.register(r'feedback', FeedbackViewSet)
router.register(r'insurance-info', InsuranceInfoViewSet)
router.register(r'visit-history', VisitHistoryViewSet)
router.register(r'payment-record', PaymentRecordViewSet)
router.register(r'referral', ReferralViewSet)
router.register(r'vital-sign', VitalSignViewSet)
router.register(r'room-assignment', RoomAssignmentViewSet)
router.register(r'medication-inventory', MedicationInventoryViewSet)
router.register(r'surgery-schedule', SurgeryScheduleViewSet)
router.register(r'staff-attendance', StaffAttendanceViewSet)
router.register(r'equipment-maintenance', EquipmentMaintenanceViewSet)
router.register(r'shift-schedule', ShiftScheduleViewSet)
router.register(r'patients-allergy-record', PatientsAllergyRecordViewSet)
router.register(r'patients-condition-monitor', PatientsConditionMonitorViewSet)
router.register(r'dietary-restriction', DietaryRestrictionViewSet)
router.register(r'physical-therapy-session', PhysicalTherapySessionViewSet)
router.register(r'mental-health-record', MentalHealthRecordViewSet)
router.register(r'covid19-vaccination-record', Covid19VaccinationRecordViewSet)
router.register(r'telehealth-appointment', TelehealthAppointmentViewSet)
router.register(r'home-care-visit', HomeCareVisitViewSet)
router.register(r'patients-support-group', PatientsSupportGroupViewSet)
router.register(r'health-insurance-claim', HealthInsuranceClaimViewSet)
router.register(r'medical-equipment-usage', MedicalEquipmentUsageViewSet)
router.register(r'patients-transportation-record', PatientsTransportationRecordViewSet)
router.register(r'health-education-session', HealthEducationSessionViewSet)

urlpatterns = [
    # Standard API endpoints
    path('', include(router.urls)),
    
    # JWT Authentication endpoints
    path('auth/register/', UserRegistrationView.as_view(), name='user-register'),
    path('auth/login/', UserLoginView.as_view(), name='user-login'),
    path('auth/token/', TokenObtainPairView.as_view(), name='token-obtain-pair'),
    path('auth/refresh/', TokenRefreshView.as_view(), name='token-refresh'),
    
    # User management endpoints
    path('users/', UserListCreateView.as_view(), name='user-list-create'),
    path('users/<int:pk>/', UserDetailView.as_view(), name='user-detail'),
    path('me/', UserProfileView.as_view(), name='user-profile'),
    
    # Role management endpoints
    path('roles/', RoleListCreateView.as_view(), name='role-list-create'),
    path('assign-role/', AssignRoleView.as_view(), name='assign-role'),
]

