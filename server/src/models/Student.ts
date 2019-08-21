import mongoose from "mongoose";
import bcrypt from "bcrypt-nodejs";
import crypto from "crypto";

export type StudentDocument = mongoose.Document & {
    name: String,
    email: String,
    password: string;
};


const StudentSchema = new mongoose.Schema({
    name : String,
    email: { type: String, unique: true },
    password: String,
}, { timestamps: true });

/**
 * Password hash middleware
 */
StudentSchema.pre("save", function save(next) {
    const student = this as StudentDocument;
    if (!student.isModified("password")) { return next(); }
    bcrypt.genSalt(10, (err, salt) => {
        if (err) { return next(err); }
        bcrypt.hash(student.password, salt, undefined, (err: mongoose.Error, hash) => {
            if (err) { return next(err); }
            student.password = hash;
            next();
        });
    });
});


/**
 * Helper method for getting user's gravatar.
 */
StudentSchema.methods.gravatar = function (size: number = 200) {
    if (!this.email) {
        return `https://gravatar.com/avatar/?s=${size}&d=retro`;
    }
    const md5 = crypto.createHash("md5").update(this.email).digest("hex");
    return `https://gravatar.com/avatar/${md5}?s=${size}&d=retro`;
};

export const Student = mongoose.model<StudentDocument>("Student", StudentSchema);
