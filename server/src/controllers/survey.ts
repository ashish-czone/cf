import { Survey, SurveyDocument } from "../models/Survey";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class SurveysController extends Crud<SurveyDocument>{

    constructor(app: Application) { 
        super(Survey, "survey");
    }

 
}

