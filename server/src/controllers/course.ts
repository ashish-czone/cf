import { Course, CourseDocument } from "../models/Course";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class CourseController extends Crud<CourseDocument>{

    constructor(app: Application) { 
        super(Course, "courses");
    }
    
    _create = (req: Request): DeepPartial<CourseDocument> => {
        return {
            url: req.body.url,
            uploadDate: req.body.uploadDate
        };
    }

    _update = (req: Request): DeepPartial<CourseDocument> => {
        return {
            url: req.body.url,
            uploadDate: req.body.uploadDate
        };
    }

}

