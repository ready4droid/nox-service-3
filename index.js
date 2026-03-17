const express = require("express");
const app = express();
const PORT = process.env.PORT || 3003;

app.get("/health", (req, res) => res.json({ service: "service-3", status: "ok" }));

app.get("/data", (req, res) => res.json({ source: "service-3", value: 42 }));

app.listen(PORT, () => console.log(`service-3 listening on ${PORT}`));
