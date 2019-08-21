import { Event, EventDocument } from "../models/Event";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from './crud';
import { Application } from "express-serve-static-core";


export default class EventsController extends Crud<EventDocument>{

    constructor(app:Application) { 
        super(Event, 'events');
    }
    
    _create = (req: Request) : DeepPartial<EventDocument> => {
        return {
            title: req.body.title,
            description: req.body.description,
            media: req.body.media
        }
    }

    _update = (req: Request) : DeepPartial<EventDocument> => {
        return {
            title: req.body.title,
            description: req.body.description,
            media: req.body.media
        }
    }

}

