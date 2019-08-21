import mongoose from "mongoose";

export type BranchDocument = mongoose.Document & {
    location: String,
};


const BranchSchema = new mongoose.Schema({
    location: String
}, { timestamps: true });


export const Branch = mongoose.model<BranchDocument>("Branch", BranchSchema);
