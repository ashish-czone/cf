import { Notification, NotificationDocument } from "../models/Notification";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class NotificationsController extends Crud<NotificationDocument>{

    constructor(app: Application) { 
        super(Notification, "notifications");
    }
    
    _create = (req: Request): DeepPartial<NotificationDocument> => {
        return {
            title: req.body.title,
            description: req.body.description,
            date: req.body.date,
            media: req.body.media
        };
    }

    _update = (req: Request): DeepPartial<NotificationDocument> => {
        return {
            title: req.body.title,
            description: req.body.description,
            date: req.body.date,
            media: req.body.media
        };
    }

}

