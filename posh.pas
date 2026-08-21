unit posh;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, MyAccess;

type
  TFmposh = class(TForm)
    Edit1: TEdit;
    procedure Edit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    procedure  poshuk(var query_p:TMyQuery; zap,znach:string;procent:integer=1;kil_params:integer=1;tochnist:integer=1);
   { Public declarations }
  end;

var
  Fmposh: TFmposh;

implementation

{$R *.dfm}

procedure  Tfmposh.poshuk(  var query_p:TMyQuery;zap,znach:string;procent:integer=1;kil_params:integer=1;tochnist:integer=1);

 begin
    with query_p do begin
      if active then close;
      sql.Clear;
      sql.Add(zap);
      if tochnist=1 then begin
        if kil_params=1 then begin
          if procent=1 then
             params[0].AsString:='%'+znach+'%';
          if procent=2 then
             params[0].AsString:='%'+znach;
          if procent=3 then
             params[0].AsString:=znach+'%';
        end;
        if kil_params=2 then begin
           if procent=1 then begin
             params[0].AsString:='%'+znach+'%';
             params[1].AsString:='%'+znach+'%';
           end;
           if procent=2 then begin
              params[0].AsString:='%'+znach;
              params[1].AsString:='%'+znach;
           end;
          if procent=3 then begin
            params[0].AsString:=znach+'%';
            params[1].AsString:=znach+'%';
          end;
        end;
        if kil_params=3 then begin
          if procent=1 then begin
             params[0].AsString:='%'+znach+'%';
             params[1].AsString:='%'+znach+'%';
             params[2].AsString:='%'+znach+'%';
          end;
          if procent=2 then begin
            params[0].AsString:='%'+znach;
            params[1].AsString:='%'+znach;
            params[2].AsString:='%'+znach;
          end;
          if procent=3 then begin
             params[0].AsString:=znach+'%';
             params[1].AsString:=znach+'%';
            params[2].AsString:=znach+'%';
          end;

        end;
      end else begin
        if kil_params=1 then
           params[0].AsString:=znach;
        if kil_params=2 then
        begin
           params[0].AsString:=znach;
           params[1].AsString:=znach;
        end;
        if kil_params=3 then
        begin
          params[0].AsString:=znach;
          params[1].AsString:=znach;
          params[2].AsString:=znach;
        end;

      end;
      open;
    end;
 end;

procedure TFmposh.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key=vk_escape then  Close;
end;

procedure TFmposh.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
if key=#13 then close;
end;

end.
