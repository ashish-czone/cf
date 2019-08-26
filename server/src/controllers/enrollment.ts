import { Enrollment, EnrollmentDocument } from "../models/Enrollment";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class EnrollmentsController extends Crud<EnrollmentDocument>{

    constructor(app: Application) { 
        super(Enrollment, "enrollment");
    }
    
    _create = (req: Request): DeepPartial<EnrollmentDocument> => {
        return {
            student: req.body.student,
            batch: req.body.batch,
            payment: req.body.payment
        };
    }

    _update = (req: Request): DeepPartial<EnrollmentDocument> => {
        return {
            student: req.body.student,
            batch: req.body.batch,
            payment: req.body.payment
        };
    }

}

