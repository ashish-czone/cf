import { Categorie, CategorieDocument } from "../models/Categorie";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class ReviewsController extends Crud<CategorieDocument>{

    constructor(app: Application) { 
        super(Categorie, "categories");
    }
    
    _create = (req: Request): DeepPartial<CategorieDocument> => {
        return {
            title: req.body.title,
            media: req.body.media
        };
    }

    _update = (req: Request): DeepPartial<CategorieDocument> => {
        return {
            title: req.body.title,
            media: req.body.media
        };
    }

}

