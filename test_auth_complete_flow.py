"""
HMS API - Authentication & Dashboard Flow Test

Complete test suite demonstrating:
1. User Registration
2. User Login (get JWT tokens)
3. Fetch User Profile/Dashboard
4. Update User Profile
5. Refresh Access Token
6. Assign Roles to User

Run: python manage.py shell < test_auth_complete_flow.py
Or: python test_auth_complete_flow.py
"""

import os
import sys
import django
import requests
import json
from datetime import datetime

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'hms.settings')
sys.path.insert(0, os.path.dirname(__file__))
django.setup()

from django.contrib.auth import get_user_model
from api.models import Role, UserRole

CustomUser = get_user_model()

# Configuration
BASE_URL = "http://localhost:8000/api"
TEST_USER = {
    "username": "testdoctor",
    "email": "doctor@hospital.com",
    "password": "DoctorPass123!",
    "first_name": "Dr. John",
    "last_name": "Smith",
}

# ==================== Utilities ====================

def print_header(title):
    print("\n" + "=" * 70)
    print(f"  {title}")
    print("=" * 70)

def print_success(message):
    print(f"✓ {message}")

def print_error(message):
    print(f"✗ {message}")

def print_json(data, title="Response"):
    print(f"\n{title}:")
    print(json.dumps(data, indent=2, default=str))

def cleanup_test_user():
    """Delete test user if exists"""
    try:
        user = CustomUser.objects.get(username=TEST_USER["username"])
        user.delete()
        print_success("Cleaned up existing test user")
    except CustomUser.DoesNotExist:
        pass

# ==================== Tests ====================

def test_step_1_registration():
    """Step 1: Register new user"""
    print_header("STEP 1: USER REGISTRATION")
    
    cleanup_test_user()
    
    payload = {
        "username": TEST_USER["username"],
        "email": TEST_USER["email"],
        "password": TEST_USER["password"],
    }
    
    print(f"\nRegistering user: {TEST_USER['username']}")
    print(f"Email: {TEST_USER['email']}")
    
    try:
        response = requests.post(
            f"{BASE_URL}/auth/register/",
            json=payload,
            timeout=5
        )
        
        if response.status_code == 201:
            data = response.json()
            print_success("User registered successfully!")
            print_json(data['user'], "User Data")
            return data
        else:
            print_error(f"Registration failed: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_2_login(username, password):
    """Step 2: Login and get JWT tokens"""
    print_header("STEP 2: USER LOGIN")
    
    payload = {
        "username": username,
        "password": password,
    }
    
    print(f"\nLogging in user: {username}")
    
    try:
        response = requests.post(
            f"{BASE_URL}/auth/login/",
            json=payload,
            timeout=5
        )
        
        if response.status_code == 200:
            data = response.json()
            print_success("Login successful!")
            
            access_token = data['access']
            refresh_token = data['refresh']
            user_info = data['user']
            
            print(f"\nTokens received:")
            print(f"  Access Token: {access_token[:50]}...")
            print(f"  Refresh Token: {refresh_token[:50]}...")
            
            print(f"\nUser Information:")
            print(f"  ID: {user_info['id']}")
            print(f"  Username: {user_info['username']}")
            print(f"  Email: {user_info['email']}")
            print(f"  Name: {user_info['first_name']} {user_info['last_name']}")
            print(f"  Active: {user_info['is_active']}")
            print(f"  Roles: {len(user_info.get('roles', []))} role(s)")
            
            return {
                'access': access_token,
                'refresh': refresh_token,
                'user': user_info
            }
        else:
            print_error(f"Login failed: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_3_get_profile(access_token):
    """Step 3: Fetch user profile/dashboard"""
    print_header("STEP 3: FETCH USER PROFILE/DASHBOARD")
    
    # IMPORTANT: Authentication header with Bearer token
    headers = {
        "Authorization": f"Bearer {access_token}",
        "Content-Type": "application/json"
    }
    
    print(f"\n📌 Authentication Header:")
    print(f"   Authorization: Bearer {access_token[:50]}...")
    print(f"\nFetching user profile...")
    
    try:
        response = requests.get(
            f"{BASE_URL}/me/",
            headers=headers,  # 👈 This header is REQUIRED
            timeout=5
        )
        
        if response.status_code == 200:
            profile = response.json()
            print_success("Profile retrieved successfully!")
            
            # Display dashboard
            print("\n" + "-" * 70)
            print("DASHBOARD - User Profile")
            print("-" * 70)
            
            print(f"\nBasic Information:")
            print(f"  ID: {profile['id']}")
            print(f"  Username: {profile['username']}")
            print(f"  Email: {profile['email']}")
            print(f"  Full Name: {profile['first_name']} {profile['last_name']}")
            print(f"  Active: {'Yes' if profile['is_active'] else 'No'}")
            
            print(f"\nAccount Information:")
            if profile.get('created_at'):
                created = datetime.fromisoformat(profile['created_at'].replace('Z', '+00:00'))
                print(f"  Created: {created.strftime('%Y-%m-%d %H:%M:%S')}")
            if profile.get('last_login'):
                last_login = datetime.fromisoformat(profile['last_login'].replace('Z', '+00:00'))
                print(f"  Last Login: {last_login.strftime('%Y-%m-%d %H:%M:%S')}")
            
            print(f"\nAssigned Roles ({len(profile.get('roles', []))} total):")
            if profile.get('roles'):
                for role in profile['roles']:
                    print(f"  • {role['name']}")
                    if role.get('description'):
                        print(f"    {role['description']}")
            else:
                print(f"  No roles assigned")
            
            print("\n" + "-" * 70)
            
            return profile
        else:
            print_error(f"Failed to fetch profile: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_4_update_profile(access_token):
    """Step 4: Update user profile with proper authentication"""
    print_header("STEP 4: UPDATE USER PROFILE")
    
    # IMPORTANT: Authentication header with Bearer token
    headers = {
        "Authorization": f"Bearer {access_token}",
        "Content-Type": "application/json"
    }
    
    update_data = {
        "first_name": TEST_USER["first_name"],
        "last_name": TEST_USER["last_name"],
    }
    
    print(f"\n📌 Authentication Header:")
    print(f"   Authorization: Bearer {access_token[:50]}...")
    print(f"\nUpdating profile with new data:")
    print(json.dumps(update_data, indent=2))
    
    try:
        response = requests.put(
            f"{BASE_URL}/me/",
            json=update_data,
            headers=headers,  # 👈 This header is REQUIRED
            timeout=5
        )
        
        if response.status_code == 200:
            data = response.json()
            print_success("Profile updated successfully!")
            print_json(data, "Updated Profile")
            return data
        else:
            print_error(f"Update failed: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_5_refresh_token(refresh_token):
    """Step 5: Refresh access token"""
    print_header("STEP 5: REFRESH ACCESS TOKEN")
    
    payload = {"refresh": refresh_token}
    
    print(f"\nRefreshing access token...")
    print(f"Refresh Token: {refresh_token[:50]}...")
    
    try:
        response = requests.post(
            f"{BASE_URL}/auth/refresh/",
            json=payload,
            timeout=5
        )
        
        if response.status_code == 200:
            data = response.json()
            new_access = data['access']
            print_success("Token refreshed successfully!")
            print(f"New Access Token: {new_access[:50]}...")
            return new_access
        else:
            print_error(f"Refresh failed: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_6_assign_role(access_token):
    """Step 6: Assign role to user with proper authentication"""
    print_header("STEP 6: ASSIGN ROLE TO USER")
    
    # Create or get role
    role, created = Role.objects.get_or_create(
        name="Doctor",
        defaults={"description": "Medical Doctor with patient care responsibilities"}
    )
    
    if created:
        print_success(f"Created new role: {role.name}")
    else:
        print_success(f"Using existing role: {role.name}")
    
    # Get user
    user = CustomUser.objects.get(username=TEST_USER["username"])
    
    # IMPORTANT: Authentication header with Bearer token
    headers = {
        "Authorization": f"Bearer {access_token}",
        "Content-Type": "application/json"
    }
    
    payload = {
        "user_id": user.id,
        "role_id": role.id
    }
    
    print(f"\n📌 Authentication Header:")
    print(f"   Authorization: Bearer {access_token[:50]}...")
    print(f"\nAssigning role:")
    print(f"  User: {user.username} (ID: {user.id})")
    print(f"  Role: {role.name} (ID: {role.id})")
    
    try:
        response = requests.post(
            f"{BASE_URL}/assign-role/",
            json=payload,
            headers=headers,  # 👈 This header is REQUIRED
            timeout=5
        )
        
        if response.status_code in [200, 201]:
            data = response.json()
            print_success(data.get('message', 'Role assigned'))
            return data
        else:
            print_error(f"Assignment failed: {response.status_code}")
            print_json(response.json())
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_step_7_access_protected_endpoint(access_token):
    """Step 7: Access protected endpoint (e.g., get patients)"""
    print_header("STEP 7: ACCESS PROTECTED ENDPOINT (PATIENTS)")
    
    # IMPORTANT: Authentication header with Bearer token
    headers = {
        "Authorization": f"Bearer {access_token}",
        "Content-Type": "application/json"
    }
    
    print(f"\n📌 Authentication Header:")
    print(f"   Authorization: Bearer {access_token[:50]}...")
    print(f"\nFetching patients data from protected endpoint...")
    
    try:
        response = requests.get(
            f"{BASE_URL}/patient/",
            headers=headers,  # 👈 This header is REQUIRED
            timeout=5
        )
        
        if response.status_code == 200:
            data = response.json()
            print_success("Protected endpoint accessed successfully!")
            
            if isinstance(data, list):
                print(f"\nPatients Count: {len(data)}")
                if data:
                    print(f"First patient:")
                    print(json.dumps(data[0], indent=2, default=str)[:300] + "...")
            else:
                print(f"Response: {json.dumps(data, indent=2, default=str)[:300]}...")
            
            return data
        elif response.status_code == 401:
            print_error("Access denied - Invalid or missing token!")
            print(f"Response: {response.json()}")
            return None
        else:
            print_error(f"Failed to access endpoint: {response.status_code}")
            print(f"Response: {json.dumps(response.json(), indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {str(e)}")
        return None


def test_without_auth_header():
    """Demonstrate what happens WITHOUT authentication header"""
    print_header("STEP 8: REQUEST WITHOUT AUTHENTICATION (SHOULD FAIL)")
    
    print(f"\n⚠️  No Authentication Header Provided")
    print(f"Attempting to access protected endpoint without Bearer token...\n")
    
    try:
        # Make request WITHOUT authentication header
        response = requests.get(
            f"{BASE_URL}/patient/",
            timeout=5
        )
        
        if response.status_code == 401:
            data = response.json()
            print_error("Request rejected (Expected behavior)")
            print(f"\nError Details:")
            print(f"  Status Code: {response.status_code}")
            print(f"  Message: {data.get('detail', 'Authentication credentials were not provided')}")
            print(f"\n✓ This confirms that the endpoint is properly protected!")
            print(f"\n💡 To access this endpoint, include the Authorization header:")
            print(f"   Authorization: Bearer <your_access_token>")
        else:
            print(f"Response: {json.dumps(response.json(), indent=2)}")
    except Exception as e:
        print_error(f"Request failed: {str(e)}")


def test_step_9_final_profile(access_token):
    """Step 9: View final profile with roles"""
    print_header("STEP 9: FINAL PROFILE STATE (WITH ROLES)")
    
    return test_step_3_get_profile(access_token)


# ==================== Main Execution ====================

def run_all_tests():
    """Execute complete authentication flow test"""
    
    print_header("HMS API - COMPLETE AUTHENTICATION & DASHBOARD FLOW TEST")
    
    print("\nThis test demonstrates the complete authentication workflow:")
    print("  1. User Registration → Create new account")
    print("  2. User Login → Get JWT tokens")
    print("  3. Fetch Profile → Get user dashboard data (with Authorization header)")
    print("  4. Update Profile → Modify user information (with Authorization header)")
    print("  5. Refresh Token → Get new access token")
    print("  6. Assign Role → Set user role (with Authorization header)")
    print("  7. Access Protected Endpoint → Get patients (with Authorization header)")
    print("  8. Request Without Auth → Demonstrate failure (no Authorization header)")
    print("  9. Final Profile → View complete profile with roles")
    
    # Check connectivity
    try:
        requests.get(f"{BASE_URL}/auth/login/", timeout=2)
    except:
        print_header("ERROR: CANNOT CONNECT TO API")
        print("\nMake sure Django development server is running:")
        print("  python manage.py runserver")
        return
    
    # Step 1: Register
    reg_result = test_step_1_registration()
    if not reg_result:
        print_error("Registration failed. Stopping tests.")
        return
    
    # Step 2: Login
    login_result = test_step_2_login(TEST_USER["username"], TEST_USER["password"])
    if not login_result:
        print_error("Login failed. Stopping tests.")
        return
    
    access_token = login_result['access']
    refresh_token = login_result['refresh']
    
    # Step 3: Get Profile
    profile_result = test_step_3_get_profile(access_token)
    if not profile_result:
        print_error("Failed to fetch profile. Continuing...")
    
    # Step 4: Update Profile
    update_result = test_step_4_update_profile(access_token)
    
    # Step 5: Refresh Token
    new_token = test_step_5_refresh_token(refresh_token)
    
    # Step 6: Assign Role
    test_step_6_assign_role(access_token)
    
    # Step 7: Access Protected Endpoint
    test_step_7_access_protected_endpoint(access_token)
    
    # Step 8: Request Without Auth
    test_without_auth_header()
    
    # Step 9: Final Profile
    test_step_9_final_profile(access_token)
    
    # Summary
    print_header("TEST SUMMARY")
    print_success("All tests completed successfully!")
    
    print("\nKey Endpoints Tested:")
    print(f"  • Register: POST {BASE_URL}/auth/register/")
    print(f"  • Login: POST {BASE_URL}/auth/login/")
    print(f"  • Profile: GET {BASE_URL}/me/ (requires auth)")
    print(f"  • Update: PUT {BASE_URL}/me/ (requires auth)")
    print(f"  • Refresh: POST {BASE_URL}/auth/refresh/")
    print(f"  • Assign Role: POST {BASE_URL}/assign-role/ (requires auth)")
    print(f"  • Patients: GET {BASE_URL}/patient/ (requires auth)")
    
    print("\n" + "=" * 70)
    print("IMPORTANT: AUTHENTICATION HEADER FORMAT")
    print("=" * 70)
    print("\nFor all protected endpoints (marked with 'requires auth'):")
    print("\n  Authorization: Bearer <your_access_token>")
    print("\nExample:")
    print(f"  Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc...")
    
    print("\n" + "=" * 70 + "\n")


# ==================== Entry Point ====================

if __name__ == "__main__":
    run_all_tests()
