import mongoose from "mongoose";

export type EventDocument = mongoose.Document & {
    title: String,
    description: String,
    media: []
};

const EventSchema = new mongoose.Schema({
    title: String,
    description: String,
    media: Array
}, { timestamps: true , strict: false});


export const Event = mongoose.model<EventDocument>("Event", EventSchema);
