import mongoose from "mongoose";

export type SurveyAnswerDocument = mongoose.Document & {
    answer: String;
};

const SurveyAnswerSchema = new mongoose.Schema({
    answer: String,
}, { timestamps: true , strict: false});


export const SurveyAnswer = mongoose.model<SurveyAnswerDocument>("SurveyAnswer", SurveyAnswerSchema);
