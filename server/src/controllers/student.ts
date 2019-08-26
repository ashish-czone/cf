import { Student, StudentDocument } from "../models/Student";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class StudentController extends Crud<StudentDocument>{

    constructor(app: Application) { 
        super(Student, "students");
    }
    
    _create = (req: Request): DeepPartial<StudentDocument> => {
        return {
            name: req.body.name,
            email: req.body.email,
            password: req.body.password
        };
    }

    _update = (req: Request): DeepPartial<StudentDocument> => {
        return {
            name: req.body.name,
            email: req.body.email,
            password: req.body.password
        };
    }

}

