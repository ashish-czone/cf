import { Review, ReviewDocument } from "../models/Review";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class ReviewsController extends Crud<ReviewDocument>{

    constructor(app: Application) { 
        super(Review, "reviews");
    }
    
    _create = (req: Request): DeepPartial<ReviewDocument> => {
        return {
            rating: req.body.rating,
            comment: req.body.comment,
            date: req.body.date
        };
    }

    _update = (req: Request): DeepPartial<ReviewDocument> => {
        return {
            rating: req.body.rating,
            comment: req.body.comment,
            date: req.body.date
        };
    }

}

