# 🚀 Internship Insider - Running the App

## Complete Step-by-Step Guide

---

## PART 1: Backend (Django) - Running ✅

The backend is already running at **http://127.0.0.1:8000/**

### Verify Backend is Working:
Open a new terminal and test:
```bash
curl http://127.0.0.1:8000/api/auth/login/
```

Expected: Returns a JSON response (even if it's a 404 or 405 method not allowed, it means the server is running)

---

## PART 2: Frontend (Flutter) - Setup

### Step 1: Update API URL for Your Device

The current code uses `10.0.2.2:8000` (for Android Emulator). You need to change this based on your device:

#### For iOS Simulator (RECOMMENDED):
Edit `frontend/lib/core/constants/api_endpoints.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api';
```

#### For Android Emulator:
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

#### For Real Device (on same network):
```dart
static const String baseUrl = 'http://YOUR_PC_IP_ADDRESS:8000/api';
```
(Get your IP with: `ipconfig getifaddr en0`)

---

### Step 2: Run Flutter App

```bash
cd /Users/rohityadav/APP\ Internship\ insider/frontend
flutter run
```

---

## PART 3: Common Errors & Solutions

### Error 1: "Connection refused" or "Unable to connect to server"
**Solution:** 
1. Make sure Django server is running: `python3 manage.py runserver`
2. Check the IP address in api_endpoints.dart matches your setup
3. For iOS Simulator, use `localhost`; for Android use `10.0.2.2`

### Error 2: "CORS policy" error
**Solution:** Already fixed in settings.py (`CORS_ALLOW_ALL_ORIGINS = True`)

### Error 3: "ModuleNotFoundError" 
**Solution:** 
```bash
cd /Users/rohityadav/APP\ Internship\ insider/backend
source venv/bin/activate
pip3 install django djangorestframework corsheaders django_filters fcm-django djangorestframework-simplejwt
```

### Error 4: "Firebase not initialized"
**Solution:** You need to add Firebase configuration files:
- iOS: `ios/Runner/GoogleService-Info.plist`
- Android: `android/app/google-services.json`

---

## Quick Commands Reference

### Backend:
```bash
# Activate virtual environment
cd /Users/rohityadav/APP\ Internship\ insider/backend
source venv/bin/activate

# Run server
python3 manage.py runserver

# Create superuser (for admin panel)
python3 manage.py createsuperuser
```

### Frontend:
```bash
# Get dependencies
cd /Users/rohityadav/APP\ Internship\ insider/frontend
flutter pub get

# Run app
flutter run

# List available simulators
xcrun simctl list devices available
```

---

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/auth/register/` | POST | Register new user |
| `/api/auth/login/` | POST | Login (get JWT token) |
| `/api/auth/login/refresh/` | POST | Refresh JWT token |
| `/api/auth/profile/` | GET/PUT | User profile |
| `/api/auth/bookmarks/` | GET/POST | List/Create bookmarks |
| `/api/internships/` | GET/POST | List/Create internships |
| `/api/internships/featured/` | GET | Featured internships |

---

## Admin Panel
Access at: http://127.0.0.1:8000/admin
(Use superuser credentials you created)

