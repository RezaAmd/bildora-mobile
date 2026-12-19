# API Coverage Audit — Bildora Mobile

**Audit Date:** 2026-12-19  
**Source:** `docs/api/Bildora new.postman_collection.json`  
**Base URL (from collection):** `https://localhost:7121`

---

## Executive Summary

The Postman collection contains **14 endpoints** across 2 main feature groups: Authentication and Projects (including Owners and Contracts). The API follows a consistent pattern with standard response wrappers.

**Critical Findings:**
- ✅ **Available:** Authentication, Projects CRUD, Owners, Contracts
- ❌ **Missing:** Tasks, Expenses, Documents, Resources, Reports (all required for MVP)
- ⚠️ **Missing:** Refresh token endpoint
- ⚠️ **Missing:** Validation error examples
- ⚠️ **Missing:** Pagination support details
- ⚠️ **Missing:** File upload mechanism

---

## 1. Authentication

### 1.1 Sign-in

**Endpoint:** `POST /v1/auth/signin`  
**Authentication:** None (public endpoint)  
**Pagination:** N/A

**Request Body:**
```json
{
  "username": "09058089095",
  "password": "r78a2552ar"
}
```

**Response (200 OK):**
```json
{
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "tokenExpireAtUnix": 1797608399,
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refreshTokenExpireAtUnix": 1797615299
  },
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `username`: String (phone number)
- `password`: String
- `token`: JWT access token
- `tokenExpireAtUnix`: Unix timestamp (seconds)
- `refreshToken`: JWT refresh token
- `refreshTokenExpireAtUnix`: Unix timestamp (seconds)

**Notes:**
- Token expires in ~20 minutes (1200 seconds)
- Refresh token expires in ~2 hours (7200 seconds)
- Username appears to be a phone number

---

### 1.2 Refresh Token ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Mobile app cannot silently refresh expired tokens. User will be forced to sign in again when token expires.

**Required Endpoint:** `POST /v1/auth/refresh` or similar

**Expected Request:**
```json
{
  "refreshToken": "string"
}
```

**Expected Response:** Same structure as sign-in response

---

### 1.3 Sign-out ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Cannot invalidate tokens on backend. Mobile app can only clear local storage.

**Required Endpoint:** `POST /v1/auth/signout` or similar

---
## 2. Projects

All project endpoints require Bearer token authentication.

### 2.1 Get Projects List

**Endpoint:** `GET /v1/projects`  
**Authentication:** Required (Bearer token)  
**Pagination:** ⚠️ Unknown - no pagination parameters documented

**Request:** No body

**Response (200 OK - Array):**
```json
[
  {
    "id": "9e5b141e-f02e-4a75-bf63-39cfc7ab4f44",
    "name": "بازسازی کامل واحد مسکونی - چمستان",
    "type": 10,
    "status": 1,
    "startedAt": null,
    "createdAt": 1797629376
  }
]
```

**Response (200 OK - Empty):**
```json
[]
```

**Fields:**
- `id`: String (UUID)
- `name`: String (Persian text)
- `type`: Integer (enum ID)
- `status`: Integer (enum ID)
- `startedAt`: Unix timestamp or null
- `createdAt`: Unix timestamp

**Notes:**
- Returns flat array, no pagination wrapper
- If list is large (100+ projects), mobile performance may suffer without pagination

---

### 2.2 Get Project by ID

**Endpoint:** `GET /v1/projects/{projectId}`  
**Authentication:** Required  
**Pagination:** N/A

**Path Parameters:**
- `projectId`: UUID string

**Response (200 OK):**
```json
{
  "id": "ad83d35a-000f-41c7-a72f-c5b76b8cbd8e",
  "name": "Edited name",
  "type": {
    "id": 5,
    "value": "Construction",
    "title": "ساخت و ساز"
  },
  "status": {
    "id": 1,
    "value": "Active",
    "title": "فعال"
  },
  "startedAt": 1797263670,
  "endedAt": null,
  "description": "Sample description",
  "createdAt": 1797618756,
  "createdByUserId": "666f973c-e573-4493-9442-b1fcd4cf415a",
  "owners": [...],
  "contracts": [...]
}
```

**Response (404 Not Found):**
```json
{
  "error": "پروژه مدنظر یافت نشد.",
  "status": 404
}
```

**Fields:**
- Includes expanded `type` and `status` with Persian titles
- `owners`: Array of owner objects (embedded)
- `contracts`: Array of contract objects (embedded)
- `endedAt`: Unix timestamp or null
- `description`: String or empty
- `createdByUserId`: UUID string

**Notes:**
- Returns detailed project with related owners and contracts embedded
- Error response has different structure than success (no `isSuccess` wrapper)

---

### 2.3 Create Project

**Endpoint:** `POST /v1/projects`  
**Authentication:** Required  
**Pagination:** N/A

**Request Body:**
```json
{
  "name": "ساخت ساختمان مسکونی ۵ طبقه - رویان",
  "type": 5
}
```

**Response (200 OK):**
```json
{
  "data": {
    "id": "43cdaa3c-5c54-4da2-96b8-4e3d0709e588"
  },
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `name`: String (required) - Persian project name
- `type`: Integer (required) - Project type enum ID

**Notes:**
- Minimal required fields (name + type)
- Returns only the new project ID
- Description, startedAt, owners, contracts are optional and can be added later
- No validation error example provided

---

### 2.4 Update Project

**Endpoint:** `PUT /v1/projects/{projectId}`  
**Authentication:** Required  
**Pagination:** N/A

**Path Parameters:**
- `projectId`: UUID string

**Request Body:**
```json
{
  "name": "Edited name",
  "description": "Sample description",
  "startedAt": 1797263670
}
```

**Response (200 OK):**
```json
{
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `name`: String (optional)
- `description`: String (optional)
- `startedAt`: Unix timestamp (optional)

**Notes:**
- Partial update supported (send only changed fields)
- No data returned on success, only status
- Cannot update `type` or `status` via this endpoint

---

### 2.5 Change Project Status

**Endpoint:** `PUT /v1/projects/{projectId}/status`  
**Authentication:** Required  
**Pagination:** N/A

**Path Parameters:**
- `projectId`: UUID string

**Request Body:**
```json
{
  "status": 2
}
```

**Response (200 OK):**
```json
{
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `status`: Integer (required) - Status enum ID

**Notes:**
- Separate endpoint for status changes
- Status values: 1=Active, 2=OnHold, 3=Completed, 4=Cancelled

---

### 2.6 Get Project Types

**Endpoint:** `GET /v1/projects/types`  
**Authentication:** Required  
**Pagination:** N/A

**Response (200 OK):**
```json
[
  {
    "id": 5,
    "value": "Construction",
    "title": "ساخت و ساز"
  },
  {
    "id": 10,
    "value": "Renovation",
    "title": "بازسازی"
  }
]
```

**Fields:**
- `id`: Integer - Enum value for API requests
- `value`: String - English identifier
- `title`: String - Persian display text

**Notes:**
- Static reference data
- Use `id` when creating/updating projects

---

### 2.7 Get Project Statuses

**Endpoint:** `GET /v1/projects/statuses`  
**Authentication:** Required  
**Pagination:** N/A

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "value": "Active",
    "title": "فعال"
  },
  {
    "id": 2,
    "value": "OnHold",
    "title": "متوقف شد"
  },
  {
    "id": 3,
    "value": "Completed",
    "title": "تکمیل شد"
  },
  {
    "id": 4,
    "value": "Cancelled",
    "title": "لغو شد"
  }
]
```

**Fields:**
- `id`: Integer - Enum value for API requests
- `value`: String - English identifier
- `title`: String - Persian display text

**Notes:**
- Static reference data
- Use `id` when changing project status

---
## 3. Project Owners

### 3.1 Get Owners List

**Endpoint:** `GET /v1/projects/owners`  
**Authentication:** Required  
**Pagination:** ⚠️ Unknown

**Query Parameters:**
- `projectId`: UUID (required) - appears to be required based on context

**Response (200 OK - Empty):**
```json
[]
```

**Response (200 OK):**
```json
[
  {
    "id": "f660ea12-831f-4d4c-bd0e-776b13c05ccc",
    "name": "صفری",
    "phoneNumber": "09123456789"
  }
]
```

**Fields:**
- `id`: String (UUID)
- `name`: String (Persian name)
- `phoneNumber`: String (Iranian phone format)

**Notes:**
- Returns array of owners for a specific project
- Query parameter requirement not explicitly documented in collection

---

### 3.2 Add Owners (Bulk)

**Endpoint:** `POST /v1/projects/owners/bulk`  
**Authentication:** Required  
**Pagination:** N/A

**Request Body:**
```json
{
  "items": [
    {
      "name": "فرهاد کریمی",
      "phoneNumber": "09122223344"
    },
    {
      "name": "سارا کریمی",
      "phoneNumber": "09127778899"
    }
  ]
}
```

**Response (200 OK):**
```json
{
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `items`: Array (required)
  - `name`: String (required) - Persian name
  - `phoneNumber`: String (required) - Iranian phone format

**Notes:**
- Supports bulk creation of multiple owners
- No projectId in request body - likely passed as query parameter or derived from context
- No indication of single owner create endpoint

---

### 3.3 Edit Owner ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Cannot update owner name or phone number after creation

**Required Endpoint:** `PUT /v1/projects/owners/{ownerId}` or similar

---

### 3.4 Delete Owner ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Cannot remove owners from a project

**Required Endpoint:** `DELETE /v1/projects/owners/{ownerId}` or similar

---

## 4. Project Contracts

### 4.1 Get Contracts List

**Endpoint:** `GET /v1/projects/contracts`  
**Authentication:** Required  
**Pagination:** ⚠️ Unknown

**Query Parameters:**
- `projectId`: UUID (required) - appears to be required

**Response (200 OK):**
```json
[
  {
    "id": "b02c0c26-405c-43ed-baf9-b3b603c3cb65",
    "contractorName": "امیررضا رنجبر",
    "contractorPhoneNumber": "09123456798",
    "type": {
      "id": 5,
      "value": "LumpSum",
      "title": "مقطوع یا مبلغ یکجا"
    },
    "rate": 0,
    "paymentPeriod": {
      "id": 5,
      "value": "Monthly",
      "title": "ماهانه"
    },
    "contractAmount": 18500000000,
    "percentage": null,
    "startedAt": 1764547200,
    "endedAt": 1796083200,
    "description": "..."
  }
]
```

**Fields:**
- `id`: String (UUID)
- `contractorName`: String (Persian name)
- `contractorPhoneNumber`: String (Iranian phone)
- `type`: Object with id/value/title
- `rate`: Number (hourly/daily rate)
- `paymentPeriod`: Object with id/value/title
- `contractAmount`: Number (total contract amount in Rials)
- `percentage`: Number or null
- `startedAt`: Unix timestamp
- `endedAt`: Unix timestamp or null
- `description`: String (Persian text)

**Notes:**
- Returns array of contracts for a project
- Contract amounts are in Iranian Rials (large numbers)

---

### 4.2 Add Contract (Bulk)

**Endpoint:** `POST /v1/projects/contracts`  
**Authentication:** Required  
**Pagination:** N/A

**Request Body:**
```json
{
  "items": [
    {
      "contractorName": "پیمان موسوی",
      "contractorPhoneNumber": "09125556678",
      "type": 30,
      "rate": 85000000,
      "paymentPeriod": 3,
      "contractAmount": 1200000000,
      "percentage": 50,
      "startDate": 1772323200,
      "endDate": 1780272000,
      "description": "..."
    }
  ]
}
```

**Response (200 OK):**
```json
{
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

**Fields:**
- `items`: Array (required)
  - `contractorName`: String (required)
  - `contractorPhoneNumber`: String (required)
  - `type`: Integer (required) - Contract type enum ID
  - `rate`: Number (optional based on type)
  - `paymentPeriod`: Integer (required)
  - `contractAmount`: Number (required)
  - `percentage`: Number (optional)
  - `startDate`: Unix timestamp (required)
  - `endDate`: Unix timestamp (optional)
  - `description`: String (optional)

**Notes:**
- Supports bulk creation
- Field names differ between request (`startDate`/`endDate`) and response (`startedAt`/`endedAt`)
- No projectId in body - likely query parameter
- No single contract create endpoint documented

---

### 4.3 Get Contract Types

**Endpoint:** `GET /v1/projects/contracts/types`  
**Authentication:** Required  
**Pagination:** N/A

**Response (200 OK):**
```json
[
  {
    "id": 5,
    "value": "LumpSum",
    "title": "مقطوع یا مبلغ یکجا"
  },
  {
    "id": 10,
    "value": "UnitPrice",
    "title": "مبلغ واحد"
  },
  {
    "id": 15,
    "value": "PriceList",
    "title": "فهرست بهایی"
  },
  {
    "id": 20,
    "value": "CostPlusPercentage",
    "title": "هزینه به علاوه درصد"
  },
  {
    "id": 25,
    "value": "CostPlusFixedFee",
    "title": "هزینه به علاوه هزینه ثابت"
  },
  {
    "id": 30,
    "value": "TimeBased",
    "title": "مبتنی بر زمان"
  }
]
```

**Notes:**
- Static reference data
- Six contract types supported

---

### 4.4 Get Payment Periods

**Endpoint:** `GET /v1/projects/contracts/payment-periods`  
**Authentication:** Required  
**Pagination:** N/A

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "value": "Hourly",
    "title": "ساعتی"
  },
  {
    "id": 2,
    "value": "Daily",
    "title": "روزانه"
  },
  {
    "id": 3,
    "value": "Weekly",
    "title": "هفتگی"
  },
  {
    "id": 4,
    "value": "BiWeekly",
    "title": "دو هفته یک‌بار"
  },
  {
    "id": 5,
    "value": "Monthly",
    "title": "ماهانه"
  },
  {
    "id": 6,
    "value": "UponCompletion",
    "title": "پایان قرارداد"
  },
  {
    "id": 7,
    "value": "Custom",
    "title": "توافقی"
  }
]
```

**Notes:**
- Static reference data
- Seven payment period options

---

### 4.5 Edit Contract ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Cannot update contract details after creation

**Required Endpoint:** `PUT /v1/projects/contracts/{contractId}` or similar

---

### 4.6 Delete Contract ❌ MISSING

**Status:** Not present in Postman collection

**Impact:** Cannot remove contracts from a project

**Required Endpoint:** `DELETE /v1/projects/contracts/{contractId}` or similar

---
## 5. Tasks ❌ COMPLETELY MISSING

**Status:** No task endpoints present in Postman collection

**MVP Requirements:**
- View project tasks
- Create task
- Update task
- Mark task complete/incomplete
- Due dates

**Required Endpoints:**
- `GET /v1/projects/{projectId}/tasks` - List tasks
- `POST /v1/projects/{projectId}/tasks` - Create task
- `PUT /v1/tasks/{taskId}` - Update task
- `DELETE /v1/tasks/{taskId}` - Delete task
- `GET /v1/tasks/statuses` - Get task statuses (optional)

**Expected Task Fields:**
- `id`: UUID
- `projectId`: UUID
- `title`: String
- `description`: String (optional)
- `status`: Integer or enum (open/completed)
- `dueDate`: Unix timestamp (optional)
- `createdAt`: Unix timestamp
- `completedAt`: Unix timestamp (optional)

---

## 6. Expenses ❌ COMPLETELY MISSING

**Status:** No expense endpoints present in Postman collection

**MVP Requirements:**
- View project expenses
- Register expense
- Update expense
- Expense categories

**Required Endpoints:**
- `GET /v1/projects/{projectId}/expenses` - List expenses
- `POST /v1/projects/{projectId}/expenses` - Create expense
- `PUT /v1/expenses/{expenseId}` - Update expense
- `DELETE /v1/expenses/{expenseId}` - Delete expense
- `GET /v1/expenses/categories` - Get expense categories (optional)

**Expected Expense Fields:**
- `id`: UUID
- `projectId`: UUID
- `amount`: Number (in Rials)
- `category`: String or enum
- `date`: Unix timestamp
- `description`: String (optional)
- `receiptUrl`: String (optional)
- `createdAt`: Unix timestamp

---

## 7. Documents ❌ COMPLETELY MISSING

**Status:** No document endpoints present in Postman collection

**MVP Requirements:**
- View project documents
- Upload document
- Download document
- Associate documents with expenses, contracts, etc.

**Required Endpoints:**
- `GET /v1/projects/{projectId}/documents` - List documents
- `POST /v1/documents` - Upload document
- `GET /v1/documents/{documentId}` - Download/view document
- `DELETE /v1/documents/{documentId}` - Delete document

**Expected Document Fields:**
- `id`: UUID
- `projectId`: UUID
- `name`: String
- `type`: String or enum (receipt, contract, photo, etc.)
- `url`: String
- `size`: Number
- `mimeType`: String
- `uploadedAt`: Unix timestamp

**File Upload Mechanism:** ⚠️ Not documented
- Multipart form-data?
- Base64 JSON?
- Presigned URL upload?

---

## 8. Resources/Purchases ❌ COMPLETELY MISSING

**Status:** No resource/material/purchase endpoints present in Postman collection

**MVP Requirements:**
- View required materials
- View acquired materials
- Add material/resource

**Required Endpoints:**
- `GET /v1/projects/{projectId}/resources` - List resources
- `POST /v1/projects/{projectId}/resources` - Create resource
- `PUT /v1/resources/{resourceId}` - Update resource
- `DELETE /v1/resources/{resourceId}` - Delete resource

**Expected Resource Fields:**
- `id`: UUID
- `projectId`: UUID
- `name`: String
- `quantity`: Number
- `unit`: String
- `acquired`: Boolean or quantity
- `cost`: Number (optional)
- `supplier`: String (optional)

---

## 9. Reports/Overview ❌ COMPLETELY MISSING

**Status:** No report/summary endpoints present in Postman collection

**MVP Requirements:**
- Project overview/dashboard
- Spending summary
- Task summary
- Recent activity

**Required Endpoints:**
- `GET /v1/projects/{projectId}/overview` - Project summary
- `GET /v1/projects/{projectId}/expenses/summary` - Expense totals
- `GET /v1/projects/{projectId}/tasks/summary` - Task counts
- `GET /v1/projects/{projectId}/activity` - Recent activity

**Expected Data:**
- Total expenses
- Expense by category
- Open/completed task counts
- Upcoming due dates
- Recent changes

---

## 10. Response Structure Patterns

### Success Response (with data)
```json
{
  "data": { ... },
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

### Success Response (no data)
```json
{
  "isSuccess": true,
  "messages": [],
  "errors": []
}
```

### Error Response (404)
```json
{
  "error": "پروژه مدنظر یافت نشد.",
  "status": 404
}
```

**Inconsistency:** Error responses use different structure (`error`/`status`) instead of standard wrapper (`isSuccess`/`errors`)

**Missing Examples:**
- 400 Bad Request (validation errors)
- 401 Unauthorized (missing/expired token)
- 403 Forbidden (insufficient permissions)
- 422 Unprocessable Entity (business logic errors)
- 500 Internal Server Error

---

## 11. Authentication Details

### Token Format
- JWT Bearer token
- Included in `Authorization` header: `Bearer {token}`
- All endpoints except `/v1/auth/signin` require authentication

### Token Lifecycle
- Access token expires in ~20 minutes
- Refresh token expires in ~2 hours
- No refresh endpoint documented

### Missing Auth Endpoints
- Refresh token endpoint
- Sign-out endpoint
- Password reset/forgot password
- Change password
- User profile/account info

---

## 12. Pagination Support

**Status:** ⚠️ Not documented in any endpoint

**Endpoints that may need pagination:**
- `GET /v1/projects` - Project list
- `GET /v1/projects/owners` - Owner list
- `GET /v1/projects/contracts` - Contract list
- Future: Tasks, Expenses, Documents, Resources

**Recommendation:** Clarify if API supports:
- Offset-based pagination (`?page=1&limit=20`)
- Cursor-based pagination (`?cursor=abc&limit=20`)
- No pagination (all results returned)

**Impact:** Without pagination, mobile app may face performance issues with large datasets.

---

## 13. File Upload Support

**Status:** ⚠️ Not documented

**MVP Features Requiring File Upload:**
- Document upload
- Receipt attachment for expenses
- Contract document attachment

**Questions:**
- Upload mechanism: multipart/form-data, base64 JSON, presigned URLs?
- Maximum file size?
- Supported file types?
- File storage: cloud (S3, Azure) or server filesystem?

---

## 14. Missing MVP Feature Coverage

| MVP Feature | API Coverage | Status |
|------------|--------------|---------|
| Authentication | Partial | ⚠️ Sign-in works, refresh/signout missing |
| Projects | Complete | ✅ Full CRUD + types/statuses |
| Project Owners | Partial | ⚠️ Create/list works, edit/delete missing |
| Project Contracts | Partial | ⚠️ Create/list works, edit/delete missing |
| Tasks | None | ❌ Completely missing |
| Expenses | None | ❌ Completely missing |
| Documents | None | ❌ Completely missing |
| Resources | None | ❌ Completely missing |
| Reports/Overview | None | ❌ Completely missing |

---
## 15. Backend Changes Required Before Mobile Implementation

### Priority 1: Immediate Blockers (Cannot Start MVP)

1. **Tasks API** - Complete feature missing
   - `GET /v1/projects/{projectId}/tasks`
   - `POST /v1/projects/{projectId}/tasks`
   - `PUT /v1/tasks/{taskId}`
   - `DELETE /v1/tasks/{taskId}`
   - Task model with status, due dates

2. **Expenses API** - Complete feature missing
   - `GET /v1/projects/{projectId}/expenses`
   - `POST /v1/projects/{projectId}/expenses`
   - `PUT /v1/expenses/{expenseId}`
   - `DELETE /v1/expenses/{expenseId}`
   - Expense categories reference data

3. **Refresh Token Endpoint** - Critical for mobile UX
   - `POST /v1/auth/refresh`
   - Accept refresh token, return new access + refresh tokens

### Priority 2: MVP Completion (Needed for Full MVP)

4. **Documents API** - Required for receipts and contracts
   - `GET /v1/projects/{projectId}/documents`
   - `POST /v1/documents` (with multipart upload)
   - `GET /v1/documents/{documentId}`
   - `DELETE /v1/documents/{documentId}`
   - Document type/category support

5. **Owner/Contract Edit/Delete** - Basic CRUD completion
   - `PUT /v1/projects/owners/{ownerId}`
   - `DELETE /v1/projects/owners/{ownerId}`
   - `PUT /v1/projects/contracts/{contractId}`
   - `DELETE /v1/projects/contracts/{contractId}`

6. **Validation Error Responses** - Required for form validation
   - Standardize 400 Bad Request responses
   - Return field-level validation errors
   - Persian error messages

### Priority 3: Better Mobile Experience (Nice to Have)

7. **Pagination Support** - Performance for large lists
   - Add pagination to all list endpoints
   - Document pagination parameters

8. **Project Overview/Summary** - Dashboard data
   - `GET /v1/projects/{projectId}/overview`
   - Total expenses, task counts, recent activity

9. **Resources API** - Material management
   - Full CRUD for project resources/materials

10. **Sign-out Endpoint** - Security best practice
    - `POST /v1/auth/signout`

11. **Authentication Enhancements**
    - Password reset/forgot password flow
    - User profile endpoint

### Priority 4: API Quality (Technical Debt)

12. **Consistent Error Responses**
    - Use standard wrapper for all errors
    - Include `isSuccess`, `errors` array

13. **Field Name Consistency**
    - `startDate`/`startedAt`, `endDate`/`endedAt` inconsistency

14. **ProjectId Context**
    - Clarify if `projectId` query parameter is required for owners/contracts endpoints
    - Consider including projectId in bulk create request bodies

---

## 16. API Contract Ambiguities

### 1. Owner/Contract Endpoints - ProjectId Context
**Issue:** Unclear if `projectId` is required as query parameter  
**Endpoints Affected:**
- `GET /v1/projects/owners`
- `POST /v1/projects/owners/bulk`
- `GET /v1/projects/contracts`
- `POST /v1/projects/contracts`

**Question:** How does the API know which project to associate owners/contracts with?

**Recommendation:** 
- Option A: Require `projectId` query parameter
- Option B: Include `projectId` in request body
- Option C: Use endpoint path: `POST /v1/projects/{projectId}/owners`

---

### 2. Bulk vs Single Create
**Issue:** Only bulk endpoints documented for owners and contracts

**Questions:**
- Is single-item create supported?
- Should mobile app always send array with 1 item?
- Or provide separate single-create endpoints?

---

### 3. Date Field Naming Inconsistency
**Issue:** Request uses `startDate`/`endDate`, response uses `startedAt`/`endedAt`

**Affected:** Contract create request vs response

**Recommendation:** Standardize to one pattern (prefer `startedAt`/`endedAt`)

---

### 4. Error Response Structure
**Issue:** 404 error uses `{error, status}`, success uses `{isSuccess, errors, messages}`

**Recommendation:** Standardize all responses to use wrapper structure

---

### 5. Pagination Strategy
**Issue:** No pagination documented, but lists may grow large

**Question:** What happens when user has 100+ projects, expenses, tasks?

**Recommendation:** Implement pagination before mobile MVP launch

---

## 17. Mobile Implementation Recommendations

### Phase 1: Can Implement Now
- Authentication (sign-in only, with token expiry handling)
- Project list, view, create, edit
- Project types/statuses
- Owner list, create (bulk)
- Contract list, create (bulk)
- Contract types/payment periods

### Phase 2: Blocked Until Backend Ready
- Tasks (completely blocked)
- Expenses (completely blocked)
- Documents (completely blocked)
- Token refresh (workaround: force re-login on expiry)

### Phase 3: Enhanced Experience
- Owner/contract edit/delete
- Project overview dashboard
- Resources/materials
- Pagination handling

---

## 18. Testing Recommendations

### Backend Must Provide
1. Validation error examples for all create/update endpoints
2. Auth error examples (401, 403)
3. Business logic error examples (422)
4. Rate limiting behavior (429)

### Mobile Should Test
1. Token expiry handling (20-minute timeout)
2. Network failure/offline behavior
3. Large list performance (100+ items)
4. Persian text rendering and RTL layout
5. Invalid phone number formats
6. Large monetary amounts (billions of Rials)

---

## Summary

**Current API Maturity:** ~30% of MVP requirements

**Can Build Now:**
- Authentication flow (limited)
- Complete Projects module
- Basic Owners module
- Basic Contracts module

**Cannot Build Yet:**
- Tasks (0%)
- Expenses (0%)
- Documents (0%)
- Resources (0%)
- Reports (0%)

**Recommended Next Steps:**
1. Backend team completes Tasks API (Priority 1)
2. Backend team completes Expenses API (Priority 1)
3. Backend team adds refresh token endpoint (Priority 1)
4. Mobile team builds Phase 1 features in parallel
5. Backend team adds Documents API (Priority 2)
6. Continue with remaining priorities

**Estimated Backend Work:**
- Priority 1: ~2-3 weeks (Tasks, Expenses, Refresh token)
- Priority 2: ~2 weeks (Documents, Edit/Delete operations)
- Priority 3: ~1-2 weeks (Pagination, Overview, Resources)

**Mobile MVP Cannot Launch Without:**
- Tasks API
- Expenses API
- Refresh token endpoint
- Documents API (for receipts)

---

## Appendix: Complete Endpoint Inventory

### Authentication (1 endpoint)
- ✅ `POST /v1/auth/signin`
- ❌ `POST /v1/auth/refresh` (missing)
- ❌ `POST /v1/auth/signout` (missing)

### Projects (7 endpoints)
- ✅ `GET /v1/projects`
- ✅ `GET /v1/projects/{projectId}`
- ✅ `POST /v1/projects`
- ✅ `PUT /v1/projects/{projectId}`
- ✅ `PUT /v1/projects/{projectId}/status`
- ✅ `GET /v1/projects/types`
- ✅ `GET /v1/projects/statuses`

### Owners (2 endpoints)
- ✅ `GET /v1/projects/owners`
- ✅ `POST /v1/projects/owners/bulk`
- ❌ `PUT /v1/projects/owners/{ownerId}` (missing)
- ❌ `DELETE /v1/projects/owners/{ownerId}` (missing)

### Contracts (4 endpoints)
- ✅ `GET /v1/projects/contracts`
- ✅ `POST /v1/projects/contracts`
- ✅ `GET /v1/projects/contracts/types`
- ✅ `GET /v1/projects/contracts/payment-periods`
- ❌ `PUT /v1/projects/contracts/{contractId}` (missing)
- ❌ `DELETE /v1/projects/contracts/{contractId}` (missing)

### Tasks (0 endpoints)
- ❌ All task endpoints missing

### Expenses (0 endpoints)
- ❌ All expense endpoints missing

### Documents (0 endpoints)
- ❌ All document endpoints missing

### Resources (0 endpoints)
- ❌ All resource endpoints missing

### Reports (0 endpoints)
- ❌ All report endpoints missing

**Total Available:** 14 endpoints  
**Total Missing for MVP:** ~25+ endpoints