@echo off
echo 🚀 AccessiScan Database Setup
echo ================================

echo 📦 Installing dependencies...
npm install

echo 🗄️ Initializing database...
node -e "
const sqlite3 = require('sqlite3').verbose();
const db = new sqlite3.Database('./accessiscan.db', (err) => {
  if (err) {
    console.error('Error opening database:', err.message);
    process.exit(1);
  }
  console.log('✅ Database created successfully');
  db.close();
});
"

echo ✅ Setup complete!
echo.
echo To start the server, run: npm start
echo Then open: http://localhost:3000
echo.
pause