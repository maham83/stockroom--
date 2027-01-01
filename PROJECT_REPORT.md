# StockRoom AI Agent — Project Report

## 1. Project Overview

StockRoom AI Agent is a web-based inventory management system that combines a React dashboard, a Python Flask REST API, SQLite for local development or hosted PostgreSQL for deployment, and a Groq-hosted large language model. Users can manage product records and stock movements through the dashboard or by giving natural-language instructions to the AI assistant.

## 2. Problem Statement

Manual inventory tracking in notebooks or disconnected spreadsheets makes it difficult to maintain accurate quantities, track stock movement, and identify products that need restocking. StockRoom centralizes product data and transaction history and provides a conversational interface for common inventory tasks.

## 3. Objectives

- Maintain a central product catalogue.
- Add products and update product information.
- Record stock additions and removals.
- Prevent negative inventory and invalid stock movements.
- Identify low-stock and out-of-stock products.
- Display dashboard summaries and transaction history.
- Allow natural-language inventory operations through an AI agent.
- Store the Groq API key on the backend rather than in frontend source code.

## 4. Technology Stack

| Layer | Technology | Responsibility |
|---|---|---|
| Frontend | React, TypeScript, Vite, Tailwind CSS | Dashboard, forms, reports and AI chat UI |
| Backend | Python, Flask, Flask-CORS | REST API, validation and application logic |
| Database | SQLite locally; PostgreSQL (Neon) when deployed | Product and transaction records |
| AI | Groq API, `openai/gpt-oss-20b` | Natural-language understanding and tool calling |
| Configuration | `python-dotenv` | Load API keys and environment settings |

## 5. System Architecture

The browser-based React frontend sends HTTP requests to the Flask API. Flask validates the request, applies business rules, and reads or writes database records. Local development uses SQLite; the Vercel deployment uses hosted PostgreSQL through the `DATABASE_URL` environment variable. For conversational requests, Flask sends the user message and a restricted set of tool definitions to the Groq API. The model may request one of the approved backend tools; Flask validates and executes the operation, then returns the result to the chat UI. The frontend refreshes inventory data after successful changes.

```text
React Dashboard / AI Chat
          |
          | HTTP / JSON
          v
      Flask REST API
       /         \
      v           v
 SQLite / PostgreSQL DB      Groq API
 products      tool-calling
 transactions      |
      ^             |
      |------ approved tool result
```

## 6. Database Design

### Products

| Field | Type | Description |
|---|---|---|
| id | INTEGER, PK | Unique product identifier |
| name | TEXT, UNIQUE | Product name |
| category | TEXT | Product category |
| price | REAL | Unit price; must be non-negative |
| qty | INTEGER | Current available quantity; cannot be negative |
| reorder | INTEGER | Threshold used for low-stock alerts |
| created_at | TEXT | Record creation timestamp |

### Transactions

| Field | Type | Description |
|---|---|---|
| id | INTEGER, PK | Unique transaction identifier |
| product_id | INTEGER, FK | Related product |
| name | TEXT | Product name snapshot |
| type | TEXT | Addition or Removal |
| qty | INTEGER | Quantity moved; must be positive |
| date | TEXT | Transaction date |

One product can have many stock transactions. Deleting a product also deletes its related transaction history after user confirmation in the dashboard.

## 7. Main Features

1. **Dashboard:** Total products, available stock units, low-stock count, out-of-stock count, stock breakdown and recent activity.
2. **Product catalogue:** Add products and view saved product details.
3. **Stock management:** Record additions and removals and maintain transaction history.
4. **Low-stock alerts:** Identify products at or below their reorder level and products with zero quantity.
5. **Reports:** Review inventory status and historical stock movements.
6. **AI assistant:** List/search products, summarize inventory, add products, update product details, record stock movements and request product deletion.
7. **Deletion confirmation:** The AI cannot delete a product directly. The dashboard asks the user to confirm first.
8. **Persistence:** Product and transaction data are stored in `backend/inventory.db` and remain after browser refresh or application restart.

## 8. AI Tool-Calling Workflow

1. The user types a natural-language instruction in the StockRoom AI chat.
2. The frontend posts the message to `/api/chat`.
3. Flask sends the request to Groq with the allowed inventory tool definitions.
4. Groq returns a response or a request to call an approved function.
5. Flask validates the arguments and performs the operation using the same application functions as the REST API.
6. Flask sends the tool result back to the model for a user-friendly response.
7. If data changed, the frontend reloads product and transaction records from the backend.

The model is not given direct SQL access and cannot bypass backend validation.

## 9. API Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/api/health` | Backend and configuration health status |
| GET | `/api/products` | List/search products |
| POST | `/api/products` | Add a product |
| PATCH | `/api/products/<id>` | Update product details |
| DELETE | `/api/products/<id>` | Delete a product after confirmation in the UI |
| GET | `/api/transactions` | List stock transactions |
| POST | `/api/transactions` | Record stock addition/removal |
| GET | `/api/summary` | Get inventory totals |
| POST | `/api/chat` | Send a message to StockRoom AI |
| POST | `/api/test-groq` | Verify Groq API-key access |

## 10. Validation and Error Handling

- Product names cannot be empty and duplicate product names are rejected.
- Price, quantity and reorder level cannot be negative.
- Stock transaction quantity must be a positive whole number.
- Stock removal cannot exceed the current quantity.
- Missing products and invalid requests return explanatory HTTP errors.
- Groq authentication, connection and rate-limit errors are mapped to readable messages.
- The Groq key is read from `backend/.env` and is not stored in React code.

## 11. Installation and Execution

1. Install Node.js LTS and Python 3.10 or newer.
2. Extract the project ZIP.
3. Run `INSTALL.bat` once to install frontend and backend dependencies.
4. Add a valid Groq API key in `backend/.env`.
5. Run `RUN_STOCKROOM.bat` to start the Flask backend and React dashboard.
6. Open `http://localhost:5173` in a browser.

See `README.md` and `FIGMA_MAKE_BACKEND_GUIDE_ROMAN_URDU.txt` for detailed steps.

## 12. Testing Plan

- Check `/api/health` to verify the backend.
- Run the backend unit tests with `TEST_BACKEND.bat`.
- Run `TEST_GROQ.bat` to check Groq API-key access.
- Add a sample product and verify it appears in the catalogue.
- Record stock addition and confirm quantity increases.
- Attempt stock removal greater than available quantity and confirm it is rejected.
- Ask the AI for inventory totals and compare with dashboard figures.
- Ask the AI to add a product and confirm the dashboard updates.
- Ask the AI to delete a product and verify a confirmation step appears first.

## 13. Limitations and Future Improvements

The project supports local classroom demonstration with SQLite and online deployment with a hosted PostgreSQL database. For Vercel, deploy the React/Vite frontend and Flask backend as separate Vercel projects, and set `DATABASE_URL` to a Neon PostgreSQL pooled connection string. Vercel function filesystems are temporary, so SQLite is only for local development. The current academic demo does not implement user login or per-user authorization; before real multi-user or business use, add authentication/authorization, protected access, automated backups, audit logging, rate limiting, and operational monitoring.

Possible future improvements include barcode scanning, supplier management, purchase/sales modules, role-based access control, advanced audit logs, and scheduled low-stock notifications.

## 14. Conclusion

StockRoom AI Agent demonstrates how a conventional inventory management workflow can be combined with a tool-calling AI assistant. The React frontend provides a visual interface, Flask enforces inventory rules, SQLite/PostgreSQL preserves records depending on deployment, and Groq interprets user instructions. The result is a practical full-stack academic project with both manual and conversational inventory operations.
