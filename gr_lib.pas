unit gr_lib;

interface
uses Windows,jpeg, Classes, Graphics, DB, SysUtils,my_lib,System.Win.ComObj,variants,ExtCtrls,MemDS, DBAccess, MyAccess;

  type
  TBytes = array of Byte;

  function GetStreamImgType(Stream: TStream): TClass;
  procedure LoadProperImage(Stream: TStream; Picture: TPicture);
  function LoadPictureFromBLOB(Picture: TPicture; Field: TBlobField): boolean;
//    function LoadPictureFromBLOB(Picture: TPicture; Field: TBlobField): boolean;overload;
//  procedure SavePictureToBlob(Picture: TPicture; Field: TBlobField);
function SavePictureToBlob(Picture: TPicture):TStream;
procedure SavePictureToBlob1(Picture: TPicture; Field: TBlobField);
procedure doLoadImage(Field: TBlobField;Picture: TPicture);
procedure doLoadImage1(Field: TBlobField;shlyah:string);
function LoadParamsFromBLOB(Field: TBlobField): tstream;
function LoadPictureFromhttp(Picture: TPicture; Stream: TStream): boolean;
//procedure get_foto(url:string;var mem: TMemoryStream) ;
//procedure DownloadJPG(url:string;im:TImage);
function GetJpegFileSize(const FileName: string): Int64;
procedure smallsize(filename:string;procent:integer);
Procedure ReSizeJpeg(var jpg:TJpegImage; p_div:integer);
function GetColorDepth(const FileName: string): Integer;
procedure doLoadImage2(stm: tstream;shlyah:string);
function GetBlobField(AQuery: TMyQuery; const FieldName: string): TBlobField;
implementation


 function GetBlobField(AQuery: TMyQuery; const FieldName: string): TBlobField;
begin
  Result := TBlobField(AQuery.FieldByName(FieldName));
end;
function GetColorDepth(const FileName: string): Integer;
var
  JpegImage: TJpegImage;
begin
  JpegImage := TJpegImage.Create;
  try
    JpegImage.LoadFromFile(FileName);

    // Определяем цветовую глубину на основе количества компонентов
    case JpegImage.PixelFormat of
      jf24bit: Result := 24; // 3 компонента по 8 бит (RGB)
      jf8bit: Result := 32; // 4 компонента по 8 бит (RGBA)
      else Result := 0; // Неподдерживаемый формат или 0 бит
    end;
  finally
    JpegImage.Free;
  end;
end;

Procedure ReSizeJpeg(var jpg:TJpegImage; p_div:integer);
var
 bmp,sbmp:Tbitmap;
 oldWidth,oldHeigth:integer;
begin
 bmp:=Tbitmap.create;
 bmp.assign(jpg);
 oldwidth:= bmp.Width;
 oldHeigth:=bmp.Height;
 sbmp:=Tbitmap.create;
 sbmp.width:=oldWidth div p_div;
 sbmp.Height:=oldHeigth div p_div;
 sbmp.pixelFormat:=pf24bit;
 SetStretchBltMode(sbmp.canvas.handle,4);
 StretchBlt(sbmp.canvas.handle,0,0,sbmp.width,sbmp.Height,bmp.canvas.handle,0,0,bmp.width,bmp.height,SRCCOPY);
 jpg.assign(sbmp);
// jpg.CompressionQuality := 50;
// jpg.compress;
 sbmp.free;
 bmp.free;
end;

function GetJpegFileSize(const FileName: string): Int64;
var
  Stream: TFileStream;
begin
  Result := -1;
  try
    Stream := TFileStream.Create(FileName, fmOpenRead);
    try
      Result := Stream.Size;
    finally
      Stream.Free;
    end;
  except
  end;
end;

procedure smallsize(filename:string;procent:integer);
var
 jpeg: TJpegImage;
 bmp: TBitmap;
begin
   try
     jpeg := TJpegImage.Create;
     bmp := TBitmap.Create;
       jpeg.LoadFromFile(FileName);
       bmp.Assign(jpeg);
       jpeg.Assign(bmp);
       jpeg.CompressionQuality := procent;
       jpeg.Compress;
       jpeg.SaveToFile ( FileName );

   finally
    jpeg.Free;
    bmp.Free;
  end;
end;

function GetStreamImgType(Stream: TStream): TClass;
var
  StreamPos: int64;
  ImgSign: string;
begin
  StreamPos := Stream.Position;
  try

     Result := Jpeg.TJPEGImage;
  finally
    Stream.Position := StreamPos;
  end;
end;

procedure LoadProperImage(Stream: TStream; Picture: TPicture);
var
  Img: TGraphic;
  StreamPos: int64;
begin
 // StreamPos := Stream.Position;
  Img := TGraphicClass(GetStreamImgType(Stream)).Create;
  try
    Stream.Position := 0;
    Img.LoadFromStream(Stream);
    Picture.Graphic := Img;
  finally
   freeandnil(Img);

  end;
end;

function LoadPictureFromBLOB(Picture: TPicture; Field: TBlobField): boolean;
var
  Stream: TStream;
begin
  Result := False;
  if not Field.isNULL then
  begin
    Stream := TMemoryStream.Create;

    try
      Field.SaveToStream(Stream);
      Stream.Position := 0;
      LoadProperImage(Stream, Picture);
      Result := True;
    finally
      Stream.Free;
    end;
  end;
end;

function LoadParamsFromBLOB(Field: TBlobField): tstream;
var
  Stream: TStream;
  StreamPos: int64;

begin
//  Result := False;
  if not Field.isNULL then
  begin
    Stream := TMemoryStream.Create;

    try
      Field.SaveToStream(Stream);
      Stream.Position := 0;
      result:=stream;

    finally
      Stream.Free;
    //  stream:=nil;
    end;
  end;
end;


function SavePictureToBlob(Picture: TPicture):TStream;
var
  Stream: TStream;
    i:longint;
    s:string;
  begin
  if Assigned(Picture.Graphic) then
    if not Picture.Graphic.Empty then
      begin
        Stream := TMemoryStream.Create;
        try
          Stream.Position := 0;
          Picture.Graphic.SaveToStream(Stream);
          Stream.Position := 0;
          result:=stream;
        except
          Stream.Free;
        end;
      end;
end;

{procedure DownloadJPG(url:string;im:TImage);
var
memStream: TMemoryStream;
begin
try
memStream := TMemoryStream.Create;
get_foto(url,memStream);
LoadPictureFromhttp(im.Picture,memStream);
finally
memStream.Free;
end;
end;   }

function LoadPictureFromhttp(Picture: TPicture; Stream: TStream): boolean;
begin
  Result := False;
   try
      LoadProperImage(Stream, Picture);
      Result := True;
     except
      result:=false;
   end;
 end;

procedure SavePictureToBlob1(Picture: TPicture; Field: TBlobField);
var
  Stream: TStream;
begin
  if not (Field.DataSet.State in [dsEdit, dsInsert]) then
    Field.DataSet.Edit;
  Field.Clear;
  if Assigned(Picture.Graphic) then
    if not Picture.Graphic.Empty then
      begin
        Stream := TMemoryStream.Create;
        try
          Picture.Graphic.SaveToStream(Stream);
          Stream.Position := 0;
          Field.LoadFromStream(Stream);
          field.DataSet.Post;
        finally
          Stream.Free;
        end;
      end;
end;

procedure doLoadImage(Field: TBlobField;Picture: TPicture);
var
  stm: TBlobStream;
  jpg: TJPEGImage;
begin
   stm := TBlobStream.Create( field, bmRead );
   try // finally
      jpg := jpeg.TJPEGImage.Create;
      try
         jpg.LoadFromStream( stm );
         Picture.BitMap.Assign( jpg );
      finally
         FreeAndNil(jpg)
      end; // finally
   finally
      stm.Free;
   end;
end;

procedure doLoadImage1(Field: TBlobField;shlyah:string);
var
  stm: TBlobStream;
  jpg: TJPEGImage;
begin
   stm := TBlobStream.Create( field, bmRead );
   try // finally
      jpg := jpeg.TJPEGImage.Create;
      try
         jpg.LoadFromStream( stm );
         jpg.SaveToFile(shlyah);
      finally
         FreeAndNil(jpg)
      end; // finally
   finally
      stm.Free;
   end;
end;

procedure doLoadImage2(stm: tstream;shlyah:string);
var
//  stm: TBlobStream;
  jpg: TJPEGImage;
begin
//   stm := TBlobStream.Create( field, bmRead );
   try // finally
      jpg := jpeg.TJPEGImage.Create;
      try
         jpg.LoadFromStream( stm );
         jpg.SaveToFile(shlyah);
      finally
         FreeAndNil(jpg)
      end; // finally
   finally
    //  stm.Free;
   end;
end;


{procedure get_foto(url:string;var mem: TMemoryStream) ;
var http: variant;
   Bytes: tbytes;
   ContentLength: integer;
begin
try
 http := CreateOleObject('WinHttp.WinHttpRequest.5.1');
 http.Open('get', url, false);
 http.SetRequestHeader('Content-Type','image/jpeg');
 http.Send;
  if http.Status = 200 then
   bytes:=http.ResponseBody;
    begin
      ContentLength := StrToIntDef(http.GetResponseHeader('Content-Length'), 0);
        if ContentLength > 0 then
        begin
          mem.WriteBuffer(bytes[0], ContentLength);
          mem.Position := 0;
        end  ;
  end;
 finally
   if VarIsNull(http) = False
   then VarClear(http);
   freeandnil(http);
 end;
 end;     }

{ procedure get_ftp(url:string;var mem: TMemoryStream) ;
var http: variant;
   Bytes: tbytes;
   ContentLength: integer;
begin
try
 http := CreateOleObject('WinHttp.WinHttpRequest.5.1');
 http.Open('get', url, false);
 http.SetRequestHeader('Content-Type','image/jpeg');
 http.Send;
  if http.Status = 200 then
   bytes:=http.ResponseBody;
    begin
      ContentLength := StrToIntDef(http.GetResponseHeader('Content-Length'), 0);
        if ContentLength > 0 then
        begin
          mem.WriteBuffer(bytes[0], ContentLength);
          mem.Position := 0;
        end  ;
  end;
 finally
   if VarIsNull(http) = False
   then VarClear(http);
   freeandnil(http);
 end;
 end;  }
end.

