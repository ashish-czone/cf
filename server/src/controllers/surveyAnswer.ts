import { SurveyAnswer, SurveyAnswerDocument } from "../models/SurveyAnswer";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class SurveysController extends Crud<SurveyAnswerDocument>{

    constructor(app: Application) { 
        super(SurveyAnswer, "surveyanswer");
    }

}

