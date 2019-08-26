import mongoose from "mongoose";

export type CategorieDocument = mongoose.Document & {
    title: string;
    media: [];
};

const CategorieSchema = new mongoose.Schema({
    title : String,
    media: Array
}, { timestamps: true });


export const Categorie = mongoose.model<CategorieDocument>("Categorie", CategorieSchema);
