import { Notification, NotificationDocument } from "../models/Notification";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class NotificationsController extends Crud<NotificationDocument>{

    constructor(app: Application) { 
        super(Notification, "notifications");
    }
    


}

