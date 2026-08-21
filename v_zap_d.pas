unit v_zap_d;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, v_zap, Vcl.StdCtrls, Data.DB, MemDS,
  DBAccess, MyAccess,zmini,my_lib;

  type
   TOnDovSaved = reference to procedure(lr:TRzap;isedit:boolean);

type
  Tfmv_zap_d = class(Tfmv_zap)
    Label1: TLabel;
    procedure btnSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnEscClick(Sender: TObject);
  private
    FOnDovSaved: TOnDovSaved;
    { Private declarations }
  public
     constructor create(Owner: TComponent;dovidnik:TRZap;Dcon:TmyConnection);
     property OnDovSaved: TOnDovSaved read FOnDovSaved write FOnDovSaved;

    { Public declarations }
  end;

var
  fmv_zap_d: Tfmv_zap_d;

implementation

{$R *.dfm}


procedure Tfmv_zap_d.btnEscClick(Sender: TObject);
begin
  inherited;
try
   if Assigned(FOnDovSaved) then
    FOnDovSaved(rzap,false);
except
   on E: Exception do begin
     showmessage('Помилка!!!'+e.Message);
   end;
end;
end;

procedure Tfmv_zap_d.btnSaveClick(Sender: TObject);
begin
  inherited;
  if rzap.rec='new' then begin
   new_rec(rzap.tab,'nazva',zam_ap(edit1.text));
  if rzap.rec='edit' then
   edit_zap_s(rzap.tab,rzap.pole,zam_ap(edit1.text),rzap.id);
  try
    if Assigned(FOnDovSaved) then
     FOnDovSaved(rzap,true);
  except
   on E: Exception do begin
     showmessage('Помилка!!!'+e.Message);
   end;
end;


  {  if rzap.tab='avto' then
     ed_zap(_alias,'avto','id_pidrozdil','id',pidr,id,1); }
  end;

  close;
end;

constructor tfmv_zap_d.create(Owner: TComponent;dovidnik:TRZap;Dcon:TmyConnection);
 begin
   inherited Create(Owner,DCon);
   rzap:=dovidnik;
 end;

procedure Tfmv_zap_d.FormShow(Sender: TObject);
begin
  inherited;
if  rzap.rec='new' then self.Caption:='Введення '+rzap.caption;
if  rzap.rec='edit' then self.Caption:='Редагування '+rzap.caption;
end;

end.
