import { Coupon, CouponDocument } from "../models/Coupon";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";

export default class CouponsController extends Crud<CouponDocument>{

    

    constructor(app: Application) { 
        super(Coupon, "coupons");
    }
    
  

    public intializeRoutes() {
        //  console.log('coupons*****************'+this._path);
        // console.log('param',this.getParamName())
        this.router.get("/"+this._path, this.index);
        this.router.post("/"+this._path, this.create);
        this.router.get("/"+this._path+"/:"+this.getParamName(), this.show);
        this.router.delete("/"+this._path+"/:"+this.getParamName(), this.delete);
        this.router.put("/"+this._path+"/:"+this.getParamName(), this.update);
    }
}

