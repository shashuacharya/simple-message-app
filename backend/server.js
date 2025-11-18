const express = require("express");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

app.post("/api/message", (req, res) => {
  const { message } = req.body;
  res.json({ reply: `Server received: ${message}` });
});

app.get("/", (req, res) => {
  res.send("Backend is running...");
});

app.listen(5000, () => {
  console.log("Server running on http://localhost:5000");
});
