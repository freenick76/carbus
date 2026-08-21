unit sprav;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.ToolWin,zmini,my_lib;

type
  Tfmsprav = class(Tfmbase_class)
    Query1id: TIntegerField;
    Query1nazva: TStringField;
    Query1p_del: TIntegerField;
    procedure insert_actExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edit_actExecute(Sender: TObject);
    procedure refreshExecute(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);


  private

      dov:TRzap;
      zapit:string;
      dblclick:integer;
      procedure onovlennya(query1:tmyquery;tab:string;id_dov:integer);
    { Private declarations }
  public
   constructor create(Owner: TComponent;sprav:TR_sprav;zap:string;dblcl:integer);
    { Public declarations }
  end;

var
  fmsprav: Tfmsprav;

implementation

uses  osform,v_zap_d,dbmodul;

{$R *.dfm}

 constructor tfmsprav.create(Owner: TComponent;sprav:TR_sprav;zap:string;dblcl:integer);
 begin
   inherited Create(Owner,sprav,zap,fmdbmodul.MyCon);
   dblclick:=dblcl;
 end;


 procedure tfmsprav.onovlennya(query1:tMyquery;tab:string;id_dov:integer);
begin
  obnova(query1,tab,id_dov);
end;






procedure Tfmsprav.refreshExecute(Sender: TObject);
begin
  inherited;
     obnova(query1,r_sprav.spr);
end;

procedure Tfmsprav.DBGrid1DblClick(Sender: TObject);
begin
  inherited;
if dblclick=1 then close;
end;

procedure Tfmsprav.edit_actExecute(Sender: TObject);
 var
 fmv_zap_d_local:Tfmv_zap_d;
 begin
  inherited;
    try
     read_dov(dov,r_sprav.spr,r_sprav.caption,query1);
     fmv_zap_d_local := Tfmv_zap_d.Create(fmsprav,dov,fmdbmodul.MyCon);
     fmv_zap_d_local.Show;
     fmv_zap_d_local.OnDovSaved :=
     procedure(lr:TRzap;isedit:boolean)
     begin
        if isedit then onovlennya(query1,r_sprav.spr,lr.id);
     end;
     except
       if assigned(fmv_zap_d_local) then
       freeandnil(fmv_zap_d_local);
    end;

end;

procedure Tfmsprav.FormShow(Sender: TObject);
begin
  inherited;
  fmsprav.Caption:=r_sprav.caption;
end;

procedure Tfmsprav.insert_actExecute(Sender: TObject);
 var
 fmv_zap_d_local:Tfmv_zap_d;
 begin
  inherited;
    try
     set_dov_new(dov,r_sprav.spr,r_sprav.caption);
     fmv_zap_d_local := Tfmv_zap_d.Create(self,dov,fmdbmodul.MyCon);
     fmv_zap_d_local.Show;
     fmv_zap_d_local.OnDovSaved :=
     procedure(lr:TRzap;isedit:boolean)
     begin
        if isedit then onovlennya(query1,r_sprav.spr,lr.id);
     end;
    except
       if assigned(fmv_zap_d_local)
       then
        freeandnil(fmv_zap_d_local);
    end;
end;

end.
