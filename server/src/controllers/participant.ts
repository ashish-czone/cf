import { Participant, ParticipantDocument } from "../models/Participant";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class ParticipantsController extends Crud<ParticipantDocument>{

    constructor(app: Application) { 
        super(Participant, "participants");
    }

    
    _create = (req: Request): DeepPartial<ParticipantDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<ParticipantDocument> => {
        return req.body;
    }

    public intializeRoutes() {
        
        this.router.get("/participants/event", async (req: Request, res: Response) => {
            res.json({data: await this._model
                .find({eventId: req.query.eventId})
                .populate('userId')
                //.populate('eventId')
            .exec()});
        });

        this.router.post("/participants/rsvp", async (req: Request, res: Response) => {
            const eventId = req.body.eventId;
            const userId = req.body.userId;
            try{
                var response = await this._model.findOne({eventId: eventId, userId: userId}).exec();
                
                if(response){
                    try{
                        
                        response.rsvp = req.body.rsvp;
                        await response.save();
                        res.json({data: response});
                    } catch(err){
                        res.json({error: err});
                    } 
                } else {
                    const participant = new this._model(req.body);
                    try{
                        const obj = await participant.save();
                        res.json({data: obj});
                    } catch(err) {
                        res.json({error: err});
                    }
                }

            } catch(err) {
                res.json({error: err});
            } 
            
        });
        super.intializeRoutes();
    }

    


}

