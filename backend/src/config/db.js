//This tells Node/Express how to connect to your PostgreSQL database.
const { Pool } = require("pg");
//Pool means Express can reuse database connections efficiently instead of opening a brand-new connection every time.

const pool = new Pool({
  user: "jobtracker_user",
  password: "jobtracker_password",
  host: "localhost",
  port: 5433,
  database: "jobtracker_db",
});

module.exports = pool;
