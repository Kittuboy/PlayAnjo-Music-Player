const express = require("express")
const router = express.Router()
const {login,me} = require("../controllers/authController")
const { OAuth2Client } = require("google-auth-library")
const User = require("../models/User")

const client = new OAuth2Client(process.env.GOOGLE_CLIENT_ID)

router.post("/google", async (req, res) => {

  try {

    const { idToken, name, email, photo } = req.body

    const ticket = await client.verifyIdToken({
      idToken: idToken,
      audience: process.env.GOOGLE_CLIENT_ID
    })

    const payload = ticket.getPayload()

    if (!payload) {
      return res.status(401).json({ message: "Invalid token" })
    }

    let user = await User.findOne({ email })

    if (!user) {

      user = await User.create({
        name,
        email,
        photo
      })

    }

    req.session.userId = user._id

    res.json({
      success: true,
      message: "Login Success",
      user
    })

  } catch (err) {

    res.status(500).json({
      success: false,
      error: err.message
    })

  }

})






module.exports = router
module.exports = router