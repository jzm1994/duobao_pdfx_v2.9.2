export class CreateRendererException extends Error {
  public readonly originalError?: Error;
  
  constructor(message: string, cause?: Error) {
    super(message);
    this.name = 'CreateRendererException';
    this.originalError = cause;
  }
}

export class PdfDocumentException extends Error {
  public readonly originalError?: Error;
  
  constructor(message: string, cause?: Error) {
    super(message);
    this.name = 'PdfDocumentException';
    this.originalError = cause;
  }
}

export class PdfPageException extends Error {
  public readonly originalError?: Error;
  
  constructor(message: string, cause?: Error) {
    super(message);
    this.name = 'PdfPageException';
    this.originalError = cause;
  }
}