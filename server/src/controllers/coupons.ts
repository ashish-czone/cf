import { Coupon, CouponDocument } from "../models/Coupon";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from './crud';
import { Application } from "express-serve-static-core";

export default class CouponsController extends Crud<CouponDocument>{

    

    constructor(app:Application) { 
        super(Coupon, 'coupons');
    }
    
    _create = (req: Request) : DeepPartial<CouponDocument> => {
        return {
            amount: req.body.amount, 
            validUntil: req.body.validUntil,
            select: req.body.select,
            dateRange: req.body.dateRange,
            file: req.body.file,
        }
    }

    _update = (req: Request) : DeepPartial<CouponDocument> => {
        return {
            amount: req.body.amount, 
            validUntil: req.body.validUntil,
            select: req.body.select,
            dateRange: req.body.dateRange,
            file: req.body.file,
        }
    }

    public intializeRoutes() {
        //  console.log('coupons*****************'+this._path);
        // console.log('param',this.getParamName())
        this.router.get('/'+this._path, this.authController.authenticateJWT, this.index);
        this.router.post("/"+this._path, this.create);
        this.router.get("/"+this._path+"/:"+this.getParamName(), this.show);
        this.router.delete("/"+this._path+"/:"+this.getParamName(), this.delete);
        this.router.put("/"+this._path+"/:"+this.getParamName(), this.update);
      }
}

