import mongoose from "mongoose";

export type CfModelDocument = mongoose.Document & {};

const CfModelSchema = new mongoose.Schema({ any: {} }, { timestamps: true, strict: false });

export const CfModel = mongoose.model<CfModelDocument>("CfModel", CfModelSchema);
