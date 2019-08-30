import mongoose from "mongoose";

export type SurveyDocument = mongoose.Document & {
    question: String;
    answer: String;
};

const SurveySchema = new mongoose.Schema({
    question: String,
    answer: String,
}, { timestamps: true , strict: false});


export const Survey = mongoose.model<SurveyDocument>("Survey", SurveySchema);
