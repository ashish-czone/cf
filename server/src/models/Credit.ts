import mongoose from "mongoose";

export type CreditDocument = mongoose.Document & {
    student: string;
    date: Date;
    amount: number;
    txnType: string;
};

const CreditSchema = new mongoose.Schema({
    student: String,
    date: Date,
    amount: {type: Number, default: 0},
    txnType: String
}, { timestamps: true });


export const Credit = mongoose.model<CreditDocument>("Credit", CreditSchema);
