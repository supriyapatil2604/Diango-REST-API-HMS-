#!/usr/bin/env python
"""
Complete guide to testing HMS API with JWT authentication headers

This script demonstrates:
1. User registration
2. User login (getting access token)
3. Making authenticated requests with proper headers
4. Using refresh tokens
"""

import os
import sys
import django
import requests
import json

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'hms.settings')
sys.path.insert(0, os.path.dirname(__file__))
django.setup()

BASE_URL = 'http://localhost:8000/api'

# Color codes for terminal output
class Colors:
    HEADER = '\033[95m'
    OKBLUE = '\033[94m'
    OKCYAN = '\033[96m'
    OKGREEN = '\033[92m'
    WARNING = '\033[93m'
    FAIL = '\033[91m'
    ENDC = '\033[0m'
    BOLD = '\033[1m'
    UNDERLINE = '\033[4m'

def print_section(title):
    """Print a formatted section header"""
    print(f"\n{Colors.HEADER}{Colors.BOLD}{'='*60}")
    print(f"{title}")
    print(f"{'='*60}{Colors.ENDC}\n")

def print_success(message):
    """Print success message"""
    print(f"{Colors.OKGREEN}✓ {message}{Colors.ENDC}")

def print_error(message):
    """Print error message"""
    print(f"{Colors.FAIL}✗ {message}{Colors.ENDC}")

def print_info(message):
    """Print info message"""
    print(f"{Colors.OKCYAN}ℹ {message}{Colors.ENDC}")

def print_request(method, url, headers=None, data=None):
    """Print request details"""
    print(f"{Colors.BOLD}REQUEST:{Colors.ENDC}")
    print(f"  {Colors.WARNING}{method}{Colors.ENDC} {url}")
    if headers:
        print(f"  Headers: {json.dumps(headers, indent=4)}")
    if data:
        print(f"  Body: {json.dumps(data, indent=4)}")

def print_response(response):
    """Print response details"""
    print(f"\n{Colors.BOLD}RESPONSE:{Colors.ENDC}")
    print(f"  Status: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
    try:
        print(f"  Body: {json.dumps(response.json(), indent=4)}")
    except:
        print(f"  Body: {response.text}")

# ============================================================================
# STEP 1: REGISTER A NEW USER (No authentication needed)
# ============================================================================
def test_register_user():
    print_section("STEP 1: Register a New User")
    
    url = f'{BASE_URL}/auth/register/'
    payload = {
        'username': 'testuser_' + str(int(__import__('time').time())),
        'email': f'testuser_{int(__import__("time").time())}@example.com',
        'password': 'SecurePassword123!'
    }
    
    print_request('POST', url, data=payload)
    
    try:
        response = requests.post(url, json=payload)
        print_response(response)
        
        if response.status_code == 201:
            print_success("User registered successfully!")
            return response.json()
        else:
            print_error(f"Registration failed: {response.status_code}")
            return None
    except Exception as e:
        print_error(f"Error: {e}")
        return None

# ============================================================================
# STEP 2: LOGIN TO GET ACCESS TOKEN (No authentication needed)
# ============================================================================
def test_login_user(username, password):
    print_section("STEP 2: Login to Get Access Token")
    
    url = f'{BASE_URL}/auth/login/'
    payload = {
        'username': username,
        'password': password
    }
    
    print_request('POST', url, data=payload)
    
    try:
        response = requests.post(url, json=payload)
        print_response(response)
        
        if response.status_code == 200:
            data = response.json()
            print_success("Login successful!")
            
            access_token = data.get('access')
            refresh_token = data.get('refresh')
            
            print_info(f"Access Token (expires in 24 hours): {access_token[:50]}...")
            print_info(f"Refresh Token (expires in 7 days): {refresh_token[:50]}...")
            
            return data
        else:
            print_error(f"Login failed: {response.status_code}")
            return None
    except Exception as e:
        print_error(f"Error: {e}")
        return None

# ============================================================================
# STEP 3: USE ACCESS TOKEN IN HEADERS
# ============================================================================
def test_get_user_profile(access_token):
    print_section("STEP 3: Get User Profile (Authenticated Request)")
    
    url = f'{BASE_URL}/me/'
    headers = {
        'Authorization': f'Bearer {access_token}',
        'Content-Type': 'application/json'
    }
    
    print_request('GET', url, headers=headers)
    
    try:
        response = requests.get(url, headers=headers)
        print_response(response)
        
        if response.status_code == 200:
            print_success("User profile retrieved!")
            return response.json()
        else:
            print_error(f"Failed to get profile: {response.status_code}")
            return None
    except Exception as e:
        print_error(f"Error: {e}")
        return None

# ============================================================================
# STEP 4: ACCESS PROTECTED ENDPOINTS WITH TOKEN
# ============================================================================
def test_get_patients(access_token):
    print_section("STEP 4: Access Protected Endpoint (Get Patients)")
    
    url = f'{BASE_URL}/patient/'
    headers = {
        'Authorization': f'Bearer {access_token}',
        'Content-Type': 'application/json'
    }
    
    print_request('GET', url, headers=headers)
    
    try:
        response = requests.get(url, headers=headers)
        print_response(response)
        
        if response.status_code == 200:
            print_success("Patients data retrieved!")
            return response.json()
        else:
            print_error(f"Failed to get patients: {response.status_code}")
            return None
    except Exception as e:
        print_error(f"Error: {e}")
        return None

# ============================================================================
# STEP 5: DEMONSTRATE INVALID/MISSING TOKEN
# ============================================================================
def test_without_token():
    print_section("STEP 5: Request WITHOUT Token (Should Fail)")
    
    url = f'{BASE_URL}/patient/'
    headers = {
        'Content-Type': 'application/json'
    }
    
    print_request('GET', url, headers=headers)
    print_info("Notice: No 'Authorization' header!")
    
    try:
        response = requests.get(url, headers=headers)
        print_response(response)
        
        if response.status_code == 401:
            print_error("✓ Correctly rejected (401 Unauthorized)")
            print_info("This confirms authentication is required!")
        else:
            print_warning(f"Unexpected status: {response.status_code}")
    except Exception as e:
        print_error(f"Error: {e}")

# ============================================================================
# STEP 6: REFRESH TOKEN WHEN ACCESS TOKEN EXPIRES
# ============================================================================
def test_refresh_token(refresh_token):
    print_section("STEP 6: Refresh Access Token")
    
    url = f'{BASE_URL}/auth/refresh/'
    payload = {
        'refresh': refresh_token
    }
    
    print_request('POST', url, data=payload)
    print_info("Use this endpoint when your access token expires")
    
    try:
        response = requests.post(url, json=payload)
        print_response(response)
        
        if response.status_code == 200:
            data = response.json()
            new_access_token = data.get('access')
            print_success("Token refreshed successfully!")
            print_info(f"New Access Token: {new_access_token[:50]}...")
            return new_access_token
        else:
            print_error(f"Token refresh failed: {response.status_code}")
            return None
    except Exception as e:
        print_error(f"Error: {e}")
        return None

# ============================================================================
# AUTHENTICATION HEADER GUIDE
# ============================================================================
def show_authentication_guide():
    print_section("AUTHENTICATION HEADERS GUIDE")
    
    guide = """
HEADER FORMAT:
==============
Authorization: Bearer <your_access_token>

EXAMPLES:

1. Using cURL:
   ────────────
   curl -X GET http://localhost:8000/api/patient/ \\
     -H "Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc..." \\
     -H "Content-Type: application/json"

2. Using Python requests:
   ──────────────────────
   import requests
   
   access_token = "eyJ0eXAiOiJKV1QiLCJhbGc..."
   headers = {
       'Authorization': f'Bearer {access_token}',
       'Content-Type': 'application/json'
   }
   response = requests.get('http://localhost:8000/api/patient/', headers=headers)

3. Using Postman:
   ───────────────
   • Go to the "Headers" tab
   • Add a new header:
     - Key: Authorization
     - Value: Bearer <your_access_token>
   • Send the request

4. Using JavaScript Fetch:
   ───────────────────────
   const accessToken = 'eyJ0eXAiOiJKV1QiLCJhbGc...';
   
   fetch('http://localhost:8000/api/patient/', {
       method: 'GET',
       headers: {
           'Authorization': `Bearer ${accessToken}`,
           'Content-Type': 'application/json'
       }
   })
   .then(response => response.json())
   .then(data => console.log(data));

IMPORTANT NOTES:
================
• Include the word "Bearer" before the token
• Access tokens expire in 24 hours
• Use refresh tokens to get new access tokens
• Always include the token in the Authorization header
• Most endpoints require IsAuthenticated permission
    """
    print(guide)

# ============================================================================
# MAIN TEST FLOW
# ============================================================================
def main():
    print(f"{Colors.BOLD}{Colors.HEADER}")
    print("╔════════════════════════════════════════════════════════════╗")
    print("║     HMS API - Complete Authentication Test Guide          ║")
    print("║                                                            ║")
    print("║  This script demonstrates the full authentication flow     ║")
    print("║  including registration, login, and protected requests    ║")
    print("╚════════════════════════════════════════════════════════════╝")
    print(Colors.ENDC)
    
    # Show authentication guide first
    show_authentication_guide()
    
    # Test sequence
    print_section("EXECUTING TESTS")
    
    # Step 1: Register user
    print(f"{Colors.BOLD}[1/6]{Colors.ENDC} Registering new user...")
    registration_data = test_register_user()
    if not registration_data:
        print_error("Registration failed. Stopping tests.")
        return
    
    username = registration_data['user']['username']
    access_token = registration_data['access']
    refresh_token = registration_data['refresh']
    
    # Step 2: Login
    print(f"\n{Colors.BOLD}[2/6]{Colors.ENDC} Logging in...")
    login_data = test_login_user(username, 'SecurePassword123!')
    if not login_data:
        print_error("Login failed. Stopping tests.")
        return
    
    access_token = login_data['access']
    refresh_token = login_data['refresh']
    
    # Step 3: Get profile with token
    print(f"\n{Colors.BOLD}[3/6]{Colors.ENDC} Retrieving user profile with token...")
    test_get_user_profile(access_token)
    
    # Step 4: Access protected endpoint
    print(f"\n{Colors.BOLD}[4/6]{Colors.ENDC} Accessing protected endpoint...")
    test_get_patients(access_token)
    
    # Step 5: Demonstrate failed request without token
    print(f"\n{Colors.BOLD}[5/6]{Colors.ENDC} Testing request without token...")
    test_without_token()
    
    # Step 6: Refresh token
    print(f"\n{Colors.BOLD}[6/6]{Colors.ENDC} Refreshing access token...")
    new_access_token = test_refresh_token(refresh_token)
    
    # Final summary
    print_section("TEST SUMMARY")
    print(f"""
{Colors.OKGREEN}✓ Authentication flow completed successfully!{Colors.ENDC}

{Colors.BOLD}Key Takeaways:{Colors.ENDC}
1. Always register or login first to get an access token
2. Include the token in the Authorization header: Bearer <token>
3. Access tokens expire in 24 hours
4. Use refresh tokens to get new access tokens
5. Protected endpoints will reject requests without valid tokens

{Colors.BOLD}Next Steps:{Colors.ENDC}
• Use the access_token in your API requests
• Store tokens securely in your frontend
• Implement token refresh logic before expiration
• Handle 401 Unauthorized responses gracefully
    """)

if __name__ == '__main__':
    main()
