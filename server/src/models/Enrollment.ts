import mongoose from "mongoose";

export type EnrollmentDocument = mongoose.Document & {
    student: String,
    batch: String,
    payment: Number,
};

const EnrollmentSchema = new mongoose.Schema({
    student: String,
    batch: String,
    payment: Number,
}, { timestamps: true });


export const Enrollment = mongoose.model<EnrollmentDocument>("Enrollment", EnrollmentSchema);
