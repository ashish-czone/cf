import { Batch, BatchDocument } from "../models/Batch";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class BatchesController extends Crud<BatchDocument>{

    constructor(app: Application) { 
        super(Batch, "batches");
    }
    
    _create = (req: Request): DeepPartial<BatchDocument> => {
        return {
            startDate: req.body.startDate,
            days: req.body.days,
            price: req.body.price,
            coures: req.body.coures
        };
    }

    _update = (req: Request): DeepPartial<BatchDocument> => {
        return {
            startDate: req.body.startDate,
            days: req.body.days,
            price: req.body.price,
            coures: req.body.coures
        };
    }

}

