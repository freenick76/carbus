unit v_zap;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,my_lib, Data.DB, MemDS,
  DBAccess, MyAccess,zmini,System.Generics.Collections;

type
  Tfmv_zap = class(TForm)
    Edit1: TEdit;
    btnSave: TButton;
    btnEsc: TButton;
    procedure btnEscClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
     zapis:TRzap;
     id:integer;
     tab:string;
     TabFields: TDictionary<string, Variant>;
     FCon:TMyConnection;
    { Private declarations }
  public
    rec:string;
    property RZap:TRzap read zapis write zapis;
    procedure vniz(key:word);
    procedure vixid(ed:tedit);
    procedure new_rec(tab,pole:string;znach:string;flag_uniq:integer=0;show_mes:integer=0); overload;
    procedure new_rec(tab:string; Fields: TDictionary<string, Variant>);overload;
    procedure new_rec_i(tab,pole:string;znach:integer;flag_uniq:integer=0;show_mes:integer=0);
    procedure edit_zap_s(tab,pole:string;znach:string;id:integer;flag_uniq:integer=0;show_mes:integer=0);
    procedure edit_zap_i(tab,pole:string;znach:integer;id:integer;flag_uniq:integer=0;show_mes:integer=0);
    procedure edit_zap_d(tab,pole:string;znach:double;id:integer);
    procedure edit_zap_date(tab,pole:string;znach:Tdatetime;id:integer);
    procedure edit_zap_dt(tab,pole:string;znach:TDatetime;id:integer;dt:integer=0);
    procedure edit_zap_time(tab,pole:string;znach:TDatetime;id:integer);
    procedure onov(query1:tmyquery;tab:string;id_dov:integer);
    constructor create(AOwner: TComponent; zap_con:TMyConnection);overload;
    destructor Destroy; override;

    published
      MyQuery1:TMyQuery;

    { Public declarations }
  end;

var
  fmv_zap: Tfmv_zap;

implementation

{$R *.dfm}

constructor tfmv_zap.create(AOwner: TComponent;zap_con: TMyConnection);
begin
inherited Create(AOwner);
 FCon:=CreateWorkerConnection(zap_con);
 MyQuery1:=TMyQuery.Create(nil);
 MyQuery1.Connection:=Fcon;
end;

destructor tfmv_zap.Destroy;
 begin
  freeandnil(Fcon);
  freeandnil(MyQuery1);
  inherited;
 end;


procedure tfmv_zap.new_rec(tab,pole:string;znach:string;flag_uniq:integer=0;show_mes:integer=0);
begin
  zapis.id:=v_zap_s(Fcon,tab,pole,znach,flag_uniq,show_mes);
end;

procedure tfmv_zap.new_rec(tab:string; Fields: TDictionary<string, Variant>);
begin
 id:=InsertUniversal(tab,tabfields,Fcon);
end;


procedure tfmv_zap.new_rec_i(tab,pole:string;znach:integer;flag_uniq:integer=0;show_mes:integer=0);
begin
     zapis.id:=v_zap_i(Fcon,tab,pole,znach,flag_uniq,show_mes);
end;

procedure tfmv_zap.edit_zap_s(tab,pole:string;znach:string;id:integer;flag_uniq:integer=0;show_mes:integer=0);
begin
 ed_zap(Fcon,tab,pole,znach,id,flag_uniq,show_mes);
end;

procedure tfmv_zap.edit_zap_i(tab,pole:string;znach:integer;id:integer;flag_uniq:integer=0;show_mes:integer=0);
begin
 ed_zap(Fcon,tab,pole,znach,id,flag_uniq,show_mes);
end;

procedure tfmv_zap.edit_zap_d(tab,pole:string;znach:double;id:integer);
begin
  ed_zap(Fcon,tab,pole,znach,id);
end;

procedure tfmv_zap.edit_zap_date(tab,pole:string;znach:Tdatetime;id:integer);
begin
  ed_zap_date(Fcon,tab,pole,znach,id);
end;


procedure tfmv_zap.edit_zap_dt(tab,pole:string;znach:TDatetime;id:integer;dt:integer=0);
begin
 ed_zap_dt_string(Fcon,tab,pole,znach,id,dt);
end;

procedure tfmv_zap.edit_zap_time(tab,pole:string;znach:TDatetime;id:integer);
begin
 ed_zap_time(Fcon,tab,pole,znach,id);
end;


procedure tfmv_zap.onov(query1:tMyquery;tab:string;id_dov:integer);
begin
  obnova(query1,tab,id_dov);
end;

procedure tfmv_zap.vixid(ed:tedit);
begin
 ed.text:=zam(ed.text);
 if  prov_ch(ed.text) = false then
     ActiveControl:=ed;
end;

procedure tfmv_zap.vniz(key:word);
 begin
   if key=vk_down then
      selectnext(ActiveControl,true,true);

  if key=vk_up then
    selectnext(activecontrol,false,true);

  if key=vk_return then
     selectnext(activecontrol,true,true);
 end;

procedure Tfmv_zap.btnEscClick(Sender: TObject);
begin
close;
end;

procedure Tfmv_zap.FormClose(Sender: TObject; var Action: TCloseAction);
begin
action:=cafree;
end;



procedure Tfmv_zap.FormCreate(Sender: TObject);
begin
TabFields:=TDictionary<string,variant>.Create;
end;

procedure Tfmv_zap.FormDestroy(Sender: TObject);
begin
TabFields.Free;
end;

procedure Tfmv_zap.FormShow(Sender: TObject);
var i:integer;
begin
if rec='new' then begin
   for i := 0 to (self.ComponentCount-1) do begin
        if (self.Components[i] is TEdit) then
         (self.Components[i] as tEdit).Text:='';
       if  (self.Components[i] is TCombobox) then
         (self.Components[i] as tCombobox).Text:='';
      if  (self.Components[i] is TCheckBox) then
        (self.Components[i] as tcheckbox) .enabled:=false;
     end;

end;
end;

end.
