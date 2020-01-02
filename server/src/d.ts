declare module Express {
  export interface User {
    tokens: {accessToken: String}[];
    facebook: String;
    id?: String;
  }
}

declare module mongoose{

export interface DeepPartial{

}
}