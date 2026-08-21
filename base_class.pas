unit base_class;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ComCtrls,
  System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList, Data.DB,
  MemDS, DBAccess, MyAccess, System.Generics.Collections,
  Vcl.Grids, Vcl.DBGrids, Vcl.Menus, MyDBGrid,my_lib,zmini;

  type
  Tfmbase_class = class(TForm)
    ActionList1: TActionList;
    ImageList1: TImageList;
    PC: TPageControl;
    ToolBar1: TToolBar;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    insert_act: TAction;
    edit_act: TAction;
    delete_act: TAction;
    PopupMenu1: TPopupMenu;
    clear_list_act: TAction;
    check_list_act: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    font_act: TAction;
    StatusBar1: TStatusBar;
    invertion_act: TAction;
    Query1: TMyQuery;
    DataSource1: TMyDataSource;
    refresh_act: TAction;
    toexcel_act: TAction;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    Finde_act: TAction;
    N7: TMenuItem;
    Panel4: TPanel;
    Panel5: TPanel;
    TabSheet1: TTabSheet;
    PgC: TPageControl;
    TabSheet2: TTabSheet;
    DBGrid1: TMyDBGrid;
    invertionact1: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure clear_list_actExecute(Sender: TObject);
    procedure check_list_actExecute(Sender: TObject);
    procedure invertion_actExecute(Sender: TObject);
    procedure toexcel_actExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGrid1TitleClick(Column: TColumn);

    procedure Finde_actExecute(Sender: TObject);
    procedure delete_actExecute(Sender: TObject);
    procedure refresh_actExecute(Sender: TObject);

  private
    desc:integer;
    { Private declarations }

  public
     public
    flag_l:boolean;
    flag_chek:integer;
    index_list:integer;
    Value,pr,plus_minus:integer;
    constructor create(Owner: TComponent;sprav:TR_sprav;zap:string;alias_con:TmyConnection);
    destructor Destroy; override;

    { Public declarations }
  protected
        flag:boolean;
        R_sprav:TR_sprav;
        zapit:string;
        Fcon:TMyConnection;
        procedure refresh_q(id:integer);
   end;
  var
  fmbase_class: Tfmbase_class;
  pr_zakr:integer;
implementation

uses dbmodul,poshuk_dov;
{$R *.dfm}
 {$R-}



 constructor Tfmbase_class.create(Owner: TComponent;sprav:TR_sprav;zap:string;alias_con:TMyConnection);
 begin
  inherited Create(Owner);
  Fcon:=CreateWorkerConnection(alias_con);
  query1.Connection:=Fcon;
  r_sprav:=sprav;
  zapit:=zap;
  self.Caption:=r_sprav.caption;
 end;

 destructor Tfmbase_class.Destroy;
 begin
   freeandnil(Fcon);
  inherited;
 end;

  procedure Tfmbase_class.Finde_actExecute(Sender: TObject);
 var zap,field:string;
 begin
  inherited;
 field:=dbgrid1.SelectedField.FieldName;

  zap:=zapit+' and '+field+' like :0';
  if not assigned(fmposhuk_dov) then begin
    fmposhuk_dov := Tfmposhuk_dov.Create(self,zap,field,query1,r_sprav);
  try
    fmposhuk_dov.ShowModal;
  finally
    fmposhuk_dov.Free;
    fmposhuk_dov:=nil;
 end;
 end;

end;

procedure Tfmbase_class.refresh_q(id:integer);
var id_:integer;
begin
   with query1 do begin
      close;
      open;
     locate('id',id,[]);
   end;
end;
procedure Tfmbase_class.refresh_actExecute(Sender: TObject);
begin
  refresh_q(query1.FieldByName('id').AsInteger);
end;

procedure Tfmbase_class.clear_list_actExecute(Sender: TObject);
begin
    dbgrid1.ClearSelection;
end;

procedure Tfmbase_class.DBGrid1TitleClick(Column: TColumn);
var zap:string;
   i,i1:integer;
begin
   if Column.Field.FieldName='check' then exit;
zap:=query1.SQL.Text;
i:=pos('order',zap);
if i>0 then
zap:=copy(zap,1,i-1);
i1:=query1.FieldByName('id').AsInteger;
  zap:=zap+' order by '+Column.Field.FieldName;
  if desc=0 then begin
     zap:=zap+' asc';
     desc:=1;
  end else begin
     zap:=zap+' desc';
     desc:=0;
  end;
  with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add(zap);
    open;
  end;
end;

procedure Tfmbase_class.delete_actExecute(Sender: TObject);
var id,id_new:integer;
 begin
  inherited;
   if prov_del(_alias,r_sprav.tab_chek,r_sprav.pole_chek,'На запис є посилання!!!',query1.FieldByName('id').AsInteger)
   then
     exit
   else
   begin
     query1.DisableControls;
     id:=query1.FieldByName('id').AsInteger;
     if not query1.bof
     then
       query1.Prior
     else
       query1.Next;
      id_new:=query1.FieldByName('id').AsInteger;
      if del_zap(_alias,r_sprav.spr,id) then
      q_open(query1,'id',id_new);
      query1.EnableControls;
   end;

end;

procedure Tfmbase_class.FormClose(Sender: TObject; var Action: TCloseAction);
begin
action:=cafree;
end;

procedure Tfmbase_class.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     vid_grid(dbgrid1,r_sprav.spr,'formi',_alias,RUser.id_user);
end;

procedure Tfmbase_class.FormDestroy(Sender: TObject);
begin
       if pr_zakr=0 then
end;

procedure Tfmbase_class.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key=vk_escape then  //Tfmbase_class(sender).
    Close;
end;

procedure Tfmbase_class.FormShow(Sender: TObject);
begin
    dbgrid1.SelectedField:=dbgrid1.Columns.Grid.Fields[1] ;
    column_grid(dbgrid1,r_sprav.spr,'formi',_alias,RUser.id_user);
end;

procedure Tfmbase_class.invertion_actExecute(Sender: TObject);
begin
 dbgrid1.InvertSelection;
end;

procedure Tfmbase_class.check_list_actExecute(Sender: TObject);
begin
     dbgrid1.SelectAll;
end;



procedure Tfmbase_class.toexcel_actExecute(Sender: TObject);
begin
 to_excel_g(query1,dbgrid1,datasource1,1,1);
end;




end.


