import mongoose from "mongoose";

export type CouponDocument = mongoose.Document & {
    amount: number;
    validUntil: Date;
    select: string;
    dateRange: [];
    file: string;
};

const CouponSchema = new mongoose.Schema({
    amount: {type: Number, default: 0},
    validUntil: Date,
    select: String,
    dateRange: Array,
    file: String
}, { timestamps: true });


export const Coupon = mongoose.model<CouponDocument>("Coupon", CouponSchema);