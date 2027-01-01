STOCKROOM AI AGENT — VERCEL DEPLOYMENT GUIDE (ROMAN URDU)
========================================================

IMPORTANT: Is project ko Vercel par 2 alag Vercel projects ke taur par deploy karna hai:
1) Frontend: React + Vite (repository ka root folder)
2) Backend: Python Flask API (repository ka backend folder)
Dono same GitHub repository se deploy honge.

DATABASE:
- Local development mein DATABASE_URL khaali ho to SQLite use hota hai.
- Vercel par DATABASE_URL set karne se hosted PostgreSQL use hota hai.
- Vercel par SQLite file ko permanent data store ke taur par use NA karein.

PART A — ZIP EXTRACT
--------------------
1. StockRoom_Vercel_Deploy.zip ko Downloads mein extract karein.
2. Extracted StockRoom_Vercel folder open karein.
3. backend/.env, .env.local, API keys, passwords ya database files GitHub par upload na karein.

PART B — NEON POSTGRES DATABASE BANAYEIN
---------------------------------------
1. https://neon.com/ open karein aur account banayein / sign in karein.
2. Create project select karein.
3. Project ka naam StockRoom rakh sakte hain.
4. Region mein available nearest region select karein.
5. Project banne ke baad Connect button open karein.
6. Connection pooling ON rakhein (pooled connection string serverless ke liye recommended hai).
7. PostgreSQL connection string copy karein. Ismein database username/password hota hai; ise private rakhein.
8. Is URL ko baad mein Vercel ke backend project mein DATABASE_URL naam se add karna hai.

PART C — GITHUB PAR PROJECT UPLOAD
----------------------------------
Recommended easy method: GitHub Desktop. Is tareeqe mein command line use nahi karni.

1. https://github.com/ par account banayein / sign in karein.
2. https://desktop.github.com/ se GitHub Desktop install karein.
3. GitHub Desktop open karein aur Sign in to GitHub.com karein.
4. File > New Repository select karein.
5. Name: StockRoom-AI-Agent
6. Local Path: Downloads folder select karein (StockRoom_Vercel folder nahi, uska parent Downloads).
7. "Initialize this repository with a README" ko unchecked rakhein. Git ignore = None rehne dein.
8. Create Repository click karein. GitHub Desktop ek naya folder banayega: Downloads\StockRoom-AI-Agent.
9. Windows File Explorer mein dono folders kholein:
   - Downloads\StockRoom_Vercel (downloaded/extracted project)
   - Downloads\StockRoom-AI-Agent (GitHub Desktop ne banaya)
10. StockRoom_Vercel ke andar ki tamam files aur folders copy karein aur StockRoom-AI-Agent mein paste karein. Project ke root mein package.json, src, backend, index.html hone chahiye.
11. Hidden files copy karne ke liye File Explorer > View > Show > Hidden items ON karein. `.gitignore` bhi copy karein. StockRoom-AI-Agent folder ka `.git` folder delete ya replace NA karein.
12. GitHub Desktop par wapas aayein. Changes list dikhni chahiye.
13. Summary box mein `Add StockRoom AI Agent project` likhein, phir Commit to main click karein.
14. Publish repository click karein.
15. Keep this code private checked rakhein, phir Publish Repository click karein.
16. GitHub repository page par confirm karein ke package.json, src/ aur backend/ visible hain.
SECURITY CHECK:
- backend/.env file upload NA karein.
- GROQ_API_KEY aur DATABASE_URL kabhi source code mein paste NA karein.
- .gitignore backend/.env aur database file ko ignore karta hai.

PART D — PEHLE BACKEND VERCEL PAR DEPLOY KAREIN
-----------------------------------------------
1. https://vercel.com/new open karein aur GitHub se sign in karein.
2. Add New > Project select karein.
3. StockRoom-AI-Agent repository ke saamne Import click karein.
4. Project Name: stockroom-ai-backend (ya apna naam).
5. Root Directory ke saamne Edit click karein aur backend folder select karein.
6. Vercel ko Python/Flask detect karna chahiye. Framework Preset Flask/Python dikhay to use select karein; agar auto-detect ho to usay rehne dein.
7. Build Command aur Output Directory ko override na karein / blank rehne dein.
8. Environment Variables mein ye variables add karein (Production select karein; Preview chahiye to Preview bhi select karein):

   DATABASE_URL = Neon ka pooled PostgreSQL connection string
   GROQ_API_KEY = tumhari complete Groq API key
   GROQ_MODEL = openai/gpt-oss-20b
   CORS_ORIGINS = https://YOUR-FRONTEND-DOMAIN.vercel.app

   NOTE: Frontend domain abhi nahin bana, isliye CORS_ORIGINS ko filhaal placeholder chhor sakte hain. Frontend deploy hone ke baad actual URL se replace karna hoga. Agar form empty variable allow nahin karta to temporary https://example.com daal kar baad mein edit karein.

9. Deploy click karein.
10. Deployment successful hone par backend URL note karein, example:
    https://stockroom-ai-backend.vercel.app
11. Browser mein ye URLs test karein:
    https://YOUR-BACKEND-DOMAIN.vercel.app/
    https://YOUR-BACKEND-DOMAIN.vercel.app/api/health
    Health JSON mein backend=ok, database=true, database_type=postgresql aur groq_key_configured=true expected hain.

PART E — FRONTEND VERCEL PAR DEPLOY KAREIN
-----------------------------------------
1. Vercel Dashboard > Add New > Project.
2. Wahi StockRoom-AI-Agent GitHub repository dobara Import karein.
3. Project Name: stockroom-ai-frontend.
4. Root Directory repository ka root (./) rehne dein. backend folder select NA karein.
5. Framework Preset: Vite.
6. Build Command: npm run build.
7. Output Directory: dist.
8. Environment Variables mein add karein:

   VITE_API_BASE_URL = https://YOUR-BACKEND-DOMAIN.vercel.app

   /api end mein mat lagayein.
9. Deploy click karein.
10. Deployment se frontend URL note karein, example:
    https://stockroom-ai-frontend.vercel.app

PART F — BACKEND CORS KO FINAL FRONTEND URL DO
----------------------------------------------
1. Vercel Dashboard se stockroom-ai-backend project open karein.
2. Settings > Environment Variables open karein.
3. CORS_ORIGINS variable edit karein.
4. Value mein exact frontend origin paste karein, example:
   https://stockroom-ai-frontend.vercel.app
   Sirf origin likhein; ending slash ya /api add na karein.
5. Save karein.
6. Backend project > Deployments > latest deployment ke menu se Redeploy karein.
   Environment variable changes naye deployment par apply hote hain.

PART G — FINAL TEST
-------------------
1. Frontend URL open karein.
2. Dashboard cards aur product list load honi chahiye.
3. /api/health URL par database=true verify karein.
4. Products page se ek test product add karein.
5. Browser refresh karein; product ab bhi visible rehna chahiye (PostgreSQL persistence test).
6. AI chat mein likhein: "Show my inventory summary."
7. AI chat mein test karein: "Add a product named Demo Pen, category Office Supplies, price 50, quantity 10, reorder level 3."
8. Dashboard refresh karke verify karein.
9. Delete action confirmation ke baad hi karein.

IF DEPLOYMENT FAILS
-------------------
- Backend build fails: confirm Root Directory = backend and requirements.txt is inside that folder.
- Frontend blank / calls wrong host: confirm VITE_API_BASE_URL has backend origin only, then redeploy frontend.
- Browser says CORS: set CORS_ORIGINS to exact frontend https:// domain and redeploy backend.
- Health database=false: re-copy Neon pooled connection string to DATABASE_URL; ensure password and sslmode=require are present; redeploy backend.
- AI fails: check GROQ_API_KEY and GROQ_MODEL in backend Environment Variables; view backend Runtime Logs.
- After changing any Vercel environment variable, redeploy the related project.

IMPORTANT SECURITY / PROJECT LIMITATIONS
----------------------------------------
This is an academic demonstration app. The current app does not implement user login or per-user authorization. CORS is a browser policy, not authentication. Do not enter private business/customer data or use this public demo as a production business system until authentication, authorization, backups, monitoring and rate limiting are added. Keep the GitHub repository private and keep DATABASE_URL and GROQ_API_KEY only in Vercel backend Environment Variables.

The app seeds 24 sample products when the selected database is empty. This is expected for the first deployment.
