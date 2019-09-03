import mongoose from "mongoose";

export type ParticipantDocument = mongoose.Document & {
    title: string;
    rsvp: String;
};

const ParticipantSchema = new mongoose.Schema({
    title: String,
    rsvp: String,
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
    // eventId: { type: mongoose.Schema.Types.ObjectId, ref: 'Event' },
}, { timestamps: true , strict: false});


export const Participant = mongoose.model<ParticipantDocument>("Participant", ParticipantSchema);
