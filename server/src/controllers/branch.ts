import { Branch, BranchDocument } from "../models/Branch";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class BranchesController extends Crud<BranchDocument>{

    constructor(app: Application) { 
        super(Branch, "branches");
    }
    
    _create = (req: Request): DeepPartial<BranchDocument> => {
        return {
            location: req.body.location
        };
    }

    _update = (req: Request): DeepPartial<BranchDocument> => {
        return {
            location: req.body.location
        };
    }

}

