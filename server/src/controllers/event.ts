import { Event, EventDocument } from "../models/Event";
import {Participant} from "../models/Participant"
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import mongoose, { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";
import passport from 'passport'

export default class EventsController extends Crud<EventDocument>{

    constructor(app: Application) { 
        super(Event, "events");
        
    }
    
    _create = (req: Request): DeepPartial<EventDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<EventDocument> => {
        return req.body;
    }

    public intializeRoutes() {
        
        this.router.get("/events", passport.authenticate('jwt', { session: false }), async (req: Request, res: Response) => {
            const page = (req.query.page > 0 ? req.query.page : 1) - 1;
            // const _id = req.query.item;
            const limit = 10;
            const options = {
                limit: limit,
                page: page,
                sortBy: req.query.sortBy,
                sortDir: req.query.sortDir,
                criteria: {}
            };
            
            try{        
                const criteria = options.criteria || {};
                const page = options.page || 0;
                const limit = options.limit || 10;
                const sortBy = options.sortBy || "created_at";
                const sortDir = options.sortDir || -1;
    
                let coupons: EventDocument[] = await this._model.find(criteria)
                
                    .sort({ [sortBy]: sortDir })              
                    .limit(limit)
                    .skip(limit * page)
                    .exec();               
                    
                var response = await Promise.all(coupons.map(async (value) => {
                    var newValue = value.toJSON();
                    
                    newValue.participant = await Participant.findOne({
                        eventId: value.id,
                        userId: req.user.id
                    })
                    .exec();
                    
                    return newValue;
                }))                              
                
                res.json({data: response});   
            } catch(err) {
                res.json({error: err});
            }
        })
        super.intializeRoutes();        
    }    
}