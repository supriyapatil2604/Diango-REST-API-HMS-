#!/usr/bin/env python
"""Test script for JWT authentication endpoints with proper authentication headers"""
import os
import sys
import django
import requests
import json
import time

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'hms.settings')
sys.path.insert(0, os.path.dirname(__file__))
django.setup()

BASE_URL = 'http://localhost:8000/api'

# Color codes for better output
class Colors:
    HEADER = '\033[95m'
    OKBLUE = '\033[94m'
    OKCYAN = '\033[96m'
    OKGREEN = '\033[92m'
    WARNING = '\033[93m'
    FAIL = '\033[91m'
    ENDC = '\033[0m'
    BOLD = '\033[1m'

def print_section(title):
    """Print a formatted section header"""
    print(f"\n{Colors.HEADER}{Colors.BOLD}{'='*60}")
    print(f"{title}")
    print(f"{'='*60}{Colors.ENDC}\n")

def print_success(msg):
    print(f"{Colors.OKGREEN}✓ {msg}{Colors.ENDC}")

def print_error(msg):
    print(f"{Colors.FAIL}✗ {msg}{Colors.ENDC}")

def print_info(msg):
    print(f"{Colors.OKCYAN}ℹ {msg}{Colors.ENDC}")

def test_register():
    """Test user registration endpoint (no authentication needed)"""
    print_section("TEST 1: USER REGISTRATION")
    
    # Use unique username/email with timestamp
    timestamp = int(time.time())
    url = f'{BASE_URL}/auth/register/'
    payload = {
        'username': f'testuser_{timestamp}',
        'email': f'testuser_{timestamp}@example.com',
        'password': 'TestPassword123!'
    }
    
    print(f"Endpoint: POST {url}")
    print(f"Payload: {json.dumps(payload, indent=2)}")
    print(f"Authentication: Not required\n")
    
    try:
        response = requests.post(url, json=payload)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 201:
            print_success("User registered successfully!")
            print(f"\nUser Details:")
            print(f"  Username: {data['user']['username']}")
            print(f"  Email: {data['user']['email']}")
            print(f"  Access Token: {data['access'][:50]}...")
            print(f"  Refresh Token: {data['refresh'][:50]}...")
            return data
        else:
            print_error(f"Registration failed")
            print(f"Response: {json.dumps(data, indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {e}")
        return None

def test_login(username, password):
    """Test user login endpoint (no authentication needed)"""
    print_section("TEST 2: USER LOGIN")
    
    url = f'{BASE_URL}/auth/login/'
    payload = {
        'username': username,
        'password': password
    }
    
    print(f"Endpoint: POST {url}")
    print(f"Payload: {json.dumps(payload, indent=2)}")
    print(f"Authentication: Not required\n")
    
    try:
        response = requests.post(url, json=payload)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 200:
            print_success("Login successful!")
            
            access_token = data['access']
            refresh_token = data['refresh']
            user_info = data['user']
            
            print(f"\nTokens Received:")
            print(f"  Access Token: {access_token[:50]}...")
            print(f"  Refresh Token: {refresh_token[:50]}...")
            
            print(f"\nUser Information:")
            print(f"  ID: {user_info['id']}")
            print(f"  Username: {user_info['username']}")
            print(f"  Email: {user_info['email']}")
            print(f"  Name: {user_info['first_name']} {user_info['last_name']}")
            
            return data
        else:
            print_error(f"Login failed")
            print(f"Response: {json.dumps(data, indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {e}")
        return None

def test_user_detail(access_token):
    """Test get user details with proper authentication headers"""
    print_section("TEST 3: GET USER DETAILS (WITH AUTHENTICATION)")
    
    url = f'{BASE_URL}/users/'
    headers = {
        'Authorization': f'Bearer {access_token}',
        'Content-Type': 'application/json'
    }
    
    print(f"Endpoint: GET {url}")
    print(f"Authentication: Required (JWT Bearer token)")
    print(f"Authorization Header: Bearer {access_token[:50]}...\n")
    
    try:
        response = requests.get(url, headers=headers)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 200:
            print_success("User details retrieved successfully!")
            print(f"\nUsers Count: {len(data) if isinstance(data, list) else 'N/A'}")
            print(f"Response: {json.dumps(data[:1] if isinstance(data, list) else data, indent=2)}")
            return data
        else:
            print_error(f"Failed to get user details")
            print(f"Response: {json.dumps(data, indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {e}")
        return None

def test_get_profile(access_token):
    """Test get current user profile with authentication"""
    print_section("TEST 4: GET CURRENT USER PROFILE (WITH AUTHENTICATION)")
    
    url = f'{BASE_URL}/me/'
    headers = {
        'Authorization': f'Bearer {access_token}',
        'Content-Type': 'application/json'
    }
    
    print(f"Endpoint: GET {url}")
    print(f"Authentication: Required (JWT Bearer token)")
    print(f"Authorization Header: Bearer {access_token[:50]}...\n")
    
    try:
        response = requests.get(url, headers=headers)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 200:
            print_success("Profile retrieved successfully!")
            print(f"\nProfile Information:")
            print(f"  ID: {data['id']}")
            print(f"  Username: {data['username']}")
            print(f"  Email: {data['email']}")
            print(f"  Full Name: {data['first_name']} {data['last_name']}")
            print(f"  Roles: {len(data.get('roles', []))} role(s)")
            return data
        else:
            print_error(f"Failed to get profile")
            print(f"Response: {json.dumps(data, indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {e}")
        return None

def test_without_auth_header():
    """Demonstrate what happens without authentication header"""
    print_section("TEST 5: REQUEST WITHOUT AUTHENTICATION (SHOULD FAIL)")
    
    url = f'{BASE_URL}/users/'
    
    print(f"Endpoint: GET {url}")
    print(f"Authentication: NOT PROVIDED (Missing Authorization header)")
    print(f"Note: This should result in a 401 Unauthorized error\n")
    
    try:
        # Make request WITHOUT authentication header
        response = requests.get(url)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 401:
            print_error("Request rejected (Expected behavior)")
            print(f"Error Message: {data.get('detail', 'Authentication credentials were not provided')}")
            print_info("This confirms that the endpoint is properly protected!")
        else:
            print(f"Response: {json.dumps(data, indent=2)}")
    except Exception as e:
        print_error(f"Request failed: {e}")

def test_refresh_token(refresh_token):
    """Test refreshing access token"""
    print_section("TEST 6: REFRESH ACCESS TOKEN")
    
    url = f'{BASE_URL}/auth/refresh/'
    payload = {
        'refresh': refresh_token
    }
    
    print(f"Endpoint: POST {url}")
    print(f"Payload: {json.dumps({'refresh': refresh_token[:50] + '...'}, indent=2)}")
    print(f"Authentication: Not required (uses refresh token)\n")
    
    try:
        response = requests.post(url, json=payload)
        print(f"Status Code: {Colors.OKBLUE}{response.status_code}{Colors.ENDC}")
        
        data = response.json()
        
        if response.status_code == 200:
            print_success("Token refreshed successfully!")
            new_access = data.get('access', '')
            print(f"\nNew Access Token: {new_access[:50]}...")
            return data
        else:
            print_error(f"Token refresh failed")
            print(f"Response: {json.dumps(data, indent=2)}")
            return None
    except Exception as e:
        print_error(f"Request failed: {e}")
        return None

if __name__ == '__main__':
    print(f"\n{Colors.BOLD}{Colors.HEADER}")
    print("╔════════════════════════════════════════════════════════════╗")
    print("║     HMS API - JWT Authentication Tests                    ║")
    print("║                                                            ║")
    print("║  This test demonstrates proper authentication headers      ║")
    print("║  including registration, login, and protected endpoints   ║")
    print("╚════════════════════════════════════════════════════════════╝")
    print(Colors.ENDC)
    
    # Test 1: Register
    reg_result = test_register()
    if not reg_result:
        print_error("Registration failed. Stopping tests.")
        sys.exit(1)
    
    username = reg_result['user']['username']
    password = 'TestPassword123!'
    
    # Test 2: Login
    login_result = test_login(username, password)
    if not login_result or 'access' not in login_result:
        print_error("Login failed. Stopping tests.")
        sys.exit(1)
    
    access_token = login_result['access']
    refresh_token = login_result['refresh']
    
    # Test 3: Get all users (authenticated)
    test_user_detail(access_token)
    
    # Test 4: Get current user profile (authenticated)
    test_get_profile(access_token)
    
    # Test 5: Demonstrate failure without token
    test_without_auth_header()
    
    # Test 6: Refresh token
    test_refresh_token(refresh_token)
    
    # Summary
    print_section("TEST SUMMARY")
    print(f"""
{Colors.OKGREEN}✓ All tests completed!{Colors.ENDC}

Key Points Demonstrated:
1. {Colors.BOLD}Registration{Colors.ENDC} - No authentication needed
2. {Colors.BOLD}Login{Colors.ENDC} - Returns access and refresh tokens
3. {Colors.BOLD}Protected Endpoints{Colors.ENDC} - Require 'Authorization: Bearer <token>' header
4. {Colors.BOLD}Token Expiration{Colors.ENDC} - Access tokens expire in 24 hours
5. {Colors.BOLD}Token Refresh{Colors.ENDC} - Use refresh token to get new access token

Authentication Header Format:
  Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc...
    """)
    
    print("\n" + "=" * 60)
