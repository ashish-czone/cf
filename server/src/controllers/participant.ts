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
            res.json({data: await this._model.find({eventId: req.query.eventId}).exec()});
        });
        super.intializeRoutes();
    }
}

