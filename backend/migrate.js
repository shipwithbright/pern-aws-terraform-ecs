const fs = require('fs');
const path = require('path');
const pool = require('./config/database');

(async () => {
  try {
    const sql = fs.readFileSync(path.join(__dirname, 'config', 'database.sql'), 'utf8');
    await pool.query(sql);
    console.log('Schema applied');
  } catch (err) {
    console.error(err);
    process.exit(1);
  } finally {
    await pool.end();
  }
})();
