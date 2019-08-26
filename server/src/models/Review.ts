import mongoose from "mongoose";

export type ReviewDocument = mongoose.Document & {
    rating: number;
    comment: string;
    date: Date;
};

const ReviewSchema = new mongoose.Schema({
    rating : Number,
    comment: String,
    date: {type: Date, default: Date.now},
}, { timestamps: true });


export const Review = mongoose.model<ReviewDocument>("Review", ReviewSchema);
