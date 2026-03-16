const User = require("../models/User")

exports.login = async(req,res)=>{

const {name,email,photo} = req.body

let user = await User.findOne({email})

if(!user){

user = await User.create({
name,
email,
photo
})

}

req.session.userId = user._id

res.json({
message:"Login success",
user
})

}


exports.me = async(req,res)=>{

if(!req.session.userId){
return res.status(401).json({message:"Not logged in"})
}

const user = await User.findById(req.session.userId)

res.json(user)

}