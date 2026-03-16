require("dotenv").config()

const express = require("express")
const cors = require("cors")
const mongoose = require("mongoose")
const session = require("express-session")

const authRoutes = require("./routes/auth")
const musicRoutes = require("./routes/music")

const app = express()

app.use(cors({
  origin: true,
  credentials: true
}))

app.use(express.json())

app.use(session({
  secret: process.env.SESSION_SECRET,
  resave: false,
  saveUninitialized: false,
  cookie:{
    secure:false,
    httpOnly:true
  }
}))

/// MongoDB Connect
mongoose.connect(process.env.MONGO_URI)
.then(()=>console.log("MongoDB Connected"))

/// Routes
app.use("/auth", authRoutes)
app.use("/music", musicRoutes)

app.listen(process.env.PORT, () => {
  console.log("Server running on port", process.env.PORT)
})