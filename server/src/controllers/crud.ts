import { Request, Response, NextFunction, Router, Application } from "express";
import mongoose, { Mongoose } from "mongoose";
import { AuthController } from "../controllers/authController";


export abstract class Crud<T extends mongoose.Document> {

    public router = Router();

    public _model: mongoose.Model<T>;

    protected _path: string;
    

    public authController: AuthController;

    constructor(model: mongoose.Model<T>, path: string) {
        this._model = model;
        this._path = path;
        this.authController = new AuthController();
        this.intializeRoutes();
    }
    
    public setModel(model: mongoose.Model<T>){
        this._model = model;
    }

    protected getParamName(){
        return this._path+"Id";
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

  
    index = async (req: Request, res: Response) => {
        const page = (req.query.page > 0 ? req.query.page : 1) - 1;
        // const _id = req.query.item;
        const limit = 10;
        const options = {
            limit: limit,
            page: page,
            sortBy: req.query.sortBy,
            sortDir: req.query.sortDir,
            criteria: {}
        };
        
        try{        
            const criteria = options.criteria || {};
            const page = options.page || 0;
            const limit = options.limit || 10;
            const sortBy = options.sortBy || "created_at";
            const sortDir = options.sortDir || -1;

            const coupons: T[] = await this._model.find(criteria)
                .sort({ [sortBy]: sortDir })              
                .limit(limit)
                .skip(limit * page)
                .exec();
           
            res.json({data: coupons});
        } catch(err) {
            res.json(err);
        }
    }

    
    abstract _create(req: Request): mongoose.DeepPartial<T>;
    abstract _update(req: Request): mongoose.DeepPartial<T>;
    
    create = async (req: Request, res: Response) => {
        const coupon = new this._model(req.body);
        try{
            const coupons = await coupon.save();
            res.json(coupons);
        } catch(err) {
            res.json({error: err});
        }        
    };

    delete = async (req: Request, res: Response) => {
        try{
            const document: T = await this._model
                .findByIdAndDelete(req.params[this.getParamName()])
                .exec()
            ;
            res.json(document);
        } catch(err){
            res.json(err);
        }      
    };

    update = async(req: Request, res: Response, id: any) => {
        const documentData = this._update(req);
        try{
            const document: T = await this._model
                .findByIdAndUpdate(req.params[this.getParamName()], documentData)
                .exec()
            ;
            res.json(document);
        } catch(err){
            res.json(err);
        }        
    };

    show = async (req: Request, res: Response) => {
        try{
            const document: T = await this._model.findById(req.params[this.getParamName()]).exec();        
            res.json(document);
        } catch (error) {
            res.json(error);
        }
    }

}