const express = require("express");
const app = express();

//Read data coming from normal HTML forms. Put that data inside req.body.
app.use(express.urlencoded({ extended: true }));

// set the view engine to ejs
app.set("view engine", "ejs");
app.set("views", "src/views");
// use res.render to load up an ejs view file

// index page
app.get("/signup", function (req, res) {
  res.render("auth/signup");
});

app.post("/signup", function (req, res) {
  console.log(req.body);
  res.send("Signup form submitted. Check your terminal.");
});

app.listen(8080, () => console.log("Server is listening on port 8080"));
