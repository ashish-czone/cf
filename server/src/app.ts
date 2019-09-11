import express from "express";
import compression from "compression";  // compresses requests
import session from "express-session";
import bodyParser from "body-parser";
import lusca from "lusca";
import dotenv from "dotenv";
import mongo from "connect-mongo";
import flash from "express-flash";
import path from "path";
import mongoose from "mongoose";
import passport from "passport";
import bluebird from "bluebird";
import { MONGODB_URI, SESSION_SECRET } from "./util/secrets";

const MongoStore = mongo(session);

// Controllers (route handlers)
import * as homeController from "./controllers/home";
import * as userController from "./controllers/user";
// import UsersController from './controllers/user';
import CouponsController from "./controllers/coupons";
import BranchesController from "./controllers/branch";
import BatchesController from "./controllers/batch";
import CourseController from  "./controllers/course";
import CreditController from "./controllers/credit";
import EnrollmentController from "./controllers/enrollment";
// import EventController from "./controllers/event";
import NotificationController from "./controllers/notification";
import ReviewController from "./controllers/review";
import CategorieController from "./controllers/categorie";
import StudentContoller from "./controllers/student";
import * as apiController from "./controllers/api";
import * as contactController from "./controllers/contact";

//CF controller
import EventController from "./controllers/event";
import ParticipantController from './controllers/participant';
import SurveyController from './controllers/survey';
import SurveyAnswerController from './controllers/surveyAnswer';


// API keys and Passport configuration
import * as passportConfig from "./config/passport";
import { Enrollment } from "./models/Enrollment";
import CfController from "./controllers/cfController";
const multer  = require("multer");
const cors = require("cors");

// Create Express server
const app = express();

app.use(
    cors({
        origin: ["http://localhost", "http://localhost:3000", "http://localhost:3001"],
        optionsSuccessStatus: 200, // some legacy browsers (IE11, various SmartTVs) choke on 204
        credentials: true
    })
);

// Connect to MongoDB
const mongoUrl = MONGODB_URI;
mongoose.Promise = bluebird;

mongoose.connect(mongoUrl, { useNewUrlParser: true} ).then(
    () => { /** ready to use. The `mongoose.connect()` promise resolves to undefined. */ },
).catch(err => {
    console.log("MongoDB connection error. Please make sure MongoDB is running. " + err);
    // process.exit();
});

// Express configuration
app.set("port", process.env.PORT || 3000);
app.set("views", path.join(__dirname, "../views"));
app.set("view engine", "pug");
app.use(compression());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(session({
    resave: true,
    saveUninitialized: true,
    secret: SESSION_SECRET,
    store: new MongoStore({
        url: mongoUrl,
        autoReconnect: true
    })
}));
app.use(passport.initialize());
app.use(passport.session());
app.use(flash());
app.use(lusca.xframe("SAMEORIGIN"));
app.use(lusca.xssProtection(true));
app.use((req, res, next) => {
    res.locals.user = req.user;
    next();
});
app.use((req, res, next) => {
    // After successful login, redirect back to the intended page
    if (!req.user &&
    req.path !== "/login" &&
    req.path !== "/signup" &&
    !req.path.match(/^\/auth/) &&
    !req.path.match(/\./)) {
        req.session.returnTo = req.path;
    } else if (req.user &&
    req.path == "/account") {
        req.session.returnTo = req.path;
    }
    next();
});

app.use(
    express.static(path.join(__dirname, "public"), { maxAge: 31557600000 })
);

/**
 * Primary app routes.
 */
//  app.get("/", homeController.index);
// app.get("/login", userController.getLogin);
// app.post("/login", userController.postLogin);
// app.get("/logout", userController.logout);
// app.get("/forgot", userController.getForgot);
// app.post("/forgot", userController.postForgot);
// app.get("/reset/:token", userController.getReset);
// app.post("/reset/:token", userController.postReset);
// app.get("/signup", userController.getSignup);
// app.post("/signup", userController.postSignup);
// app.get("/contact", contactController.getContact);
// app.post("/contact", contactController.postContact);
// app.get("/account", passportConfig.isAuthenticated, userController.getAccount);
// app.post("/account/profile", passportConfig.isAuthenticated, userController.postUpdateProfile);
// app.post("/account/password", passportConfig.isAuthenticated, userController.postUpdatePassword);
// app.post("/account/delete", passportConfig.isAuthenticated, userController.postDeleteAccount);
// app.get("/account/unlink/:provider", passportConfig.isAuthenticated, userController.getOauthUnlink);

/**
 * api routes
 */
app.post("/login", userController.postLogin);
app.get("/logout", userController.logout);
app.get(`/user/suggestions/:term`, userController.getUserSuggestions);
app.post("/signup",userController.postSignup);
app.post("/checkusername",userController.checkUserName);
app.post("/forgot", userController.postForgot);
app.post("/reset/:token", userController.postReset);

//fileupload
var storage =   multer.diskStorage({
    destination: function (req: any, file: any, callback: any) {
        callback(null, "src/public/images");
    },
    filename: function (req: any, file: any, callback: any) {
        let extension = file.originalname.split(".").pop();
        callback(null, file.fieldname + "-" + Date.now()+"."+extension);
    }
});

var upload = multer({ storage : storage}).single("image");

app.post("/upload",function(req,res){
    upload(req,res,function(err: any) {
        if(err) {
            return res.send({"msg": "Error uploading file."});
        }
        var response = {
            // url: 'http://localhost:3000/images/'+req.file.filename
        };
        res.send({"file": response});
    });
});

//user
// const usersController = new UsersController(app);
// app.use(usersController.router);

//Event
const eventsController = new EventController(app);
app.use(eventsController.router);

//
const participantsController = new ParticipantController(app);
app.use(participantsController.router);

const SurveysController = new SurveyController(app);
app.use(SurveysController.router);

const SurveysAnswerController = new SurveyAnswerController(app);
app.use(SurveysAnswerController.router);

const cfController = new CfController(app);
app.use(cfController.router);

//coupon
const couponsController = new CouponsController(app);
app.use(couponsController.router);

//Branch
const branchesController = new BranchesController(app);
app.use(branchesController.router);

//Batch
const batchesController = new BatchesController(app);
app.use(batchesController.router);

//Course
const coursesController = new CourseController(app);
app.use(coursesController.router);

//Course
const creditsController = new CreditController(app);
app.use(creditsController.router);

//Enrollment
const enrollmentsController = new EnrollmentController(app);
app.use(enrollmentsController.router);

//Notification
const notificationsController = new NotificationController(app);
app.use(notificationsController.router);

//Review
const reviewsController = new ReviewController(app);
app.use(reviewsController.router);

//Categorie
const categoriesController = new CategorieController(app);
app.use(categoriesController.router);

//Student
const studentsController = new StudentContoller(app);
app.use(studentsController.router);


/**
 * API examples routes.
 */
app.get("/api", apiController.getApi);
app.get("/api/facebook", passportConfig.isAuthenticated, passportConfig.isAuthorized, apiController.getFacebook);

/**
 * OAuth authentication routes. (Sign in)
 */
app.get("/auth/facebook", passport.authenticate("facebook", { scope: ["email", "public_profile"] }));
app.get("/auth/facebook/callback", passport.authenticate("facebook", { failureRedirect: "/login" }), (req, res) => {
    res.redirect(req.session.returnTo || "/");
});

export default app;
