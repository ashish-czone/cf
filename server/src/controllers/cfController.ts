import { CfModel, CfModelDocument } from "../models/CfModel";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";
import mongoose from "mongoose";

export default class CfController extends Crud<CfModelDocument>{

    constructor(app: Application) { 
        super(CfModel, "cfroute");
    }
    
    _create = (req: Request): DeepPartial<CfModelDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<CfModelDocument> => {
        return req.body;
    }

    public _setModel(table: string){
        const CfModelSchema = new mongoose.Schema({ any: {} }, { timestamps: true, strict: false });

        const model = mongoose.model<CfModelDocument>(table, CfModelSchema);
        super.setModel(model);
    }

    public intializeRoutes() {
        // console.log('param',this.getParamName())
        this.router.get("/gen/:table", (req: Request, res: Response) => {
            this._setModel(req.params.table);
            this.index(req, res);
        });
        this.router.post("/gen/:table", (req: Request, res: Response) => {
            this._setModel(req.params.table);
            this.create(req, res);
        });
        this.router.get("/:table/:id", this.show);
        this.router.delete("/:table/:id", this.delete);
        this.router.put("/:table/:id", this.update);
    }

}

