import mongoose from "mongoose";

export type CreditDocument = mongoose.Document & {
    student: String,
    date: Date,
    amount: Number,
    txnType: String
};

const CreditSchema = new mongoose.Schema({
    student: String,
    date: Date,
    amount: {type: Number, default: 0},
    txnType: String
}, { timestamps: true });


export const Credit = mongoose.model<CreditDocument>("Credit", CreditSchema);
