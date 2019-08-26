import mongoose from "mongoose";

export type NotificationDocument = mongoose.Document & {
    title: string;
    description: string;
    date: Date;
    media: [];
};

const NotificationSchema = new mongoose.Schema({
    title: String,
    description: String,
    media: Array,
    date: Date,
}, { timestamps: true });


export const Notification = mongoose.model<NotificationDocument>("Notification", NotificationSchema);
