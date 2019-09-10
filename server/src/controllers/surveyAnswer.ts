import { SurveyAnswer, SurveyAnswerDocument } from "../models/SurveyAnswer";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class SurveysController extends Crud<SurveyAnswerDocument>{

    constructor(app: Application) { 
        super(SurveyAnswer, "surveyanswer");
    }

    _create = (req: Request): DeepPartial<SurveyAnswerDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<SurveyAnswerDocument> => {
        return req.body;
    }  

}

