import mongoose from "mongoose";

export type ParticipantDocument = mongoose.Document & {
    title: string;
};

const ParticipantSchema = new mongoose.Schema({
    title: String
}, { timestamps: true , strict: false});


export const Participant = mongoose.model<ParticipantDocument>("Participant", ParticipantSchema);
