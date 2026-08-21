unit poshuk_dov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, posh, Vcl.StdCtrls,MyAccess,my_lib;

type
  TFmposhuk_dov = class(TFmposh)
    procedure Edit1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
   zapit:string;
   Query:TMyQuery;
   spr:TR_Sprav;
   field:string;
   { Private declarations }
  public
  constructor create(Owner: TComponent;zap,fld:string;q:TmyQuery;r_spr:TR_Sprav);
    { Public declarations }
  end;

var
  Fmposhuk_dov: TFmposhuk_dov;

implementation

{$R *.dfm}

constructor TFmposhuk_dov.create(Owner: TComponent; zap,fld: string;q:TmyQuery;r_spr:TR_Sprav);
begin
 inherited Create(Owner);
 zapit:=zap;
 query:=q;
 spr:=r_spr;
 field:=fld;
end;

procedure TFmposhuk_dov.Edit1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if   (spr.spr<>'avto') and (uppercase(field)<>'ID') then
     if length(edit1.text)<3 then exit;
  poshuk(query,zapit,edit1.text,1,1);
end;

end.
