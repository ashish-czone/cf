import { Credit, CreditDocument } from "../models/Credit";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class CreditController extends Crud<CreditDocument>{

    constructor(app: Application) { 
        super(Credit, "credits");
    }
    
    _create = (req: Request): DeepPartial<CreditDocument> => {
        return {
            student: req.body.student,
            date: req.body.date,
            amount: req.body.amount,
            txnType: req.body.txnType
        };
    }

    _update = (req: Request): DeepPartial<CreditDocument> => {
        return {
            student: req.body.student,
            date: req.body.date,
            amount: req.body.amount,
            txnType: req.body.txnType
        };
    }

}

