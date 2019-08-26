import mongoose from "mongoose";

export type CourseDocument = mongoose.Document & {
    url: string;
    uploadDate: Date;
};

const CourseSchema = new mongoose.Schema({
    url: String,
    uploadDate: Date
}, { timestamps: true });


export const Course = mongoose.model<CourseDocument>("Course", CourseSchema);
