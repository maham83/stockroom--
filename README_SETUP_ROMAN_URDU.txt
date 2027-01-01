STOCKROOM AI AGENT - READY TO RUN
=================================

IS ZIP MEIN KYA HAI?
- Tumhara original StockRoom dashboard design (same sidebar, cards aur pages)
- Flask + SQLite backend; products aur stock transactions refresh ke baad bhi save rahenge
- Groq AI chat dashboard ke andar
- AI products list/search, add, product details update, stock in/out aur low-stock check kar sakta hai
- AI delete ke liye pehle confirmation button dikhata hai; tum confirm karogi tab delete hoga
- Groq API key backend/.env mein rahegi, browser/frontend mein nahi jayegi

ONE-TIME SETUP
1. ZIP ko extract karo. Folder ka naam/andar ka structure change mat karna.
2. Internet on rakho.
3. INSTALL.bat par double-click karo.
4. Setup backend/.env file Notepad mein kholega.
5. Groq Console se API key banao: https://console.groq.com/keys
6. backend/.env mein is line ko replace karo:
      GROQ_API_KEY=PASTE_YOUR_GROQ_API_KEY_HERE
   apni poori key se. Quotes ya spaces mat lagana.
7. File save karke Notepad close kar do.

DAILY START
- RUN_STOCKROOM.bat par double-click karo.
- Do black windows khulengi: Backend aur Dashboard.
- Dono windows open rehni chahiye.
- Browser mein http://localhost:5173 open karo.

GROQ CONNECTION TEST
- RUN_STOCKROOM.bat se app start hone ke baad TEST_GROQ.bat double-click karo.
- Agar success ho to Groq API key valid hai.
- Agar 401 aaye to fresh key banao, backend/.env mein replace karo, phir RUN_STOCKROOM.bat ki backend window band karke dobara start karo.
- Agar 429 aaye to Groq free-tier quota/rate limit hit hui hai; quota reset ka wait karo ya Groq Console usage check karo.

IMPORTANT
- API key kabhi kisi ko mat bhejna; screenshots mein bhi hide rakhna.
- API key ZIP ke andar include nahi hai. Tumhe apni key khud backend/.env mein dalni hai.
- Local product data backend/inventory.db mein save hota hai. Is file ka backup rakh sakti ho.
- Yeh local development version hai, internet par public business deployment ke liye nahi.
- Product deletion par AI pehle confirmation leta hai.

MANUAL TERMINAL START (agar BAT files use nahi karna chahti)
Terminal 1:
  cd backend
  venv\Scripts\activate
  python app.py

Terminal 2:
  npm run dev

Dashboard:
  http://localhost:5173
