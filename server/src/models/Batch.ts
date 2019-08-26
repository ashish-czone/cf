import mongoose from "mongoose";

export type BatchDocument = mongoose.Document & {
    startDate: Date;
    days: string;
    price: number;
    coures: string;
};

const BatchSchema = new mongoose.Schema({
    startDate: Date,
    days: String,
    price: {type: Number, default: 0},
    coures: String
}, { timestamps: true });


export const Batch = mongoose.model<BatchDocument>("Batch", BatchSchema);
