unit base_tree_grid_old;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ComCtrls,
  System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList, Data.DB,
      MemDS, DBAccess, MyAccess, System.Generics.Collections,
  Vcl.Grids, Vcl.DBGrids, Vcl.Menus, MyDBGrid,my_lib,zmini;

  type
  Tfmbase_tree_grid_old = class(TForm)
    ActionList1: TActionList;
    ImageList1: TImageList;
    PageControl1: TPageControl;
    ToolBar1: TToolBar;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    insert_act: TAction;
    edit_act: TAction;
    delete_act: TAction;
    PopupMenu1: TPopupMenu;
    clear_list: TAction;
    pomititi: TAction;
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
    shrift: TAction;
    StatusBar1: TStatusBar;
    DBGrid1: TMyDBGrid;
    inversiya: TAction;
    Query1: TMyQuery;
    DataSource1: TMyDataSource;
    refresh: TAction;
    toexcel: TAction;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    Query1check: TIntegerField;
    Poshuk: TAction;
    N7: TMenuItem;
    Panel4: TPanel;
    TreeView1: TTreeView;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure clear_listExecute(Sender: TObject);
    procedure pomititiExecute(Sender: TObject);
    procedure inversiyaExecute(Sender: TObject);
    procedure toexcelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure ToolButton6Click(Sender: TObject);
    procedure PoshukExecute(Sender: TObject);
    procedure delete_actExecute(Sender: TObject);

  private
    desc:integer;
    { Private declarations }

  public
     public
    flag_l:boolean;
    flag_chek:integer;
    index_list:integer;
    Value,pr,plus_minus:integer;
      constructor create(Owner: TComponent;sprav:TR_sprav;zap:string);
 //   procedure AppMessage(var Msg: TMsg; var Handled: Boolean);
    { Public declarations }
  protected
        flag:boolean;
        R_sprav:TR_sprav;
        zapit:string;

  //  procedure WMSYSCOMMAND(var Msg: TWMSYSCOMMAND); message WM_SYSCOMMAND;
 //   procedure WMACTIVATEAPP(var Msg: TWMACTIVATEAPP); message WM_ACTIVATEAPP;
   end;
  var
  fmbase_tree_grid_old: Tfmbase_tree_grid_old;
   pr_zakr:integer;
implementation

uses dbmodul,poshuk_dov;
{$R *.dfm}
 {$R-}



{ procedure TFmbase_class.AppMessage(var Msg: TMsg; var Handled: Boolean);
var
   i: SmallInt;
begin
 if Msg.message = WM_MOUSEWHEEL then
     begin
      Msg.message := WM_KEYDOWN;
      Msg.lParam := 0;
      i := HiWord(Msg.wParam);
         if i > 0 then
            Msg.wParam := VK_UP
         else
            Msg.wParam := VK_DOWN;
     Handled := False;
     end;
  end;    }
 constructor Tfmbase_tree_grid_old.create(Owner: TComponent;sprav:TR_sprav;zap:string);
 begin
    inherited Create(Owner);
  r_sprav:=sprav;
  zapit:=zap;
 end;

  procedure Tfmbase_tree_grid_old.PoshukExecute(Sender: TObject);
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


procedure Tfmbase_tree_grid_old.clear_listExecute(Sender: TObject);
begin
    dbgrid1.ClearSelection;
end;

procedure Tfmbase_tree_grid_old.DBGrid1TitleClick(Column: TColumn);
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

procedure Tfmbase_tree_grid_old.delete_actExecute(Sender: TObject);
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
      if del_zap(_alias,r_sprav.spr,query1.FieldByName('id').AsInteger) then
      q_open(query1,'id',id_new);
   end;

end;

procedure Tfmbase_tree_grid_old.FormClose(Sender: TObject; var Action: TCloseAction);
begin
action:=cafree;
end;

procedure Tfmbase_tree_grid_old.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     vid_grid(dbgrid1,r_sprav.spr,'formi',_alias,RUser.id_user);
end;

procedure Tfmbase_tree_grid_old.FormCreate(Sender: TObject);
begin
  //  Application.OnMessage := Fmbase_class.AppMessage;
//ListSelect:=TList.Create;
end;

procedure Tfmbase_tree_grid_old.FormDestroy(Sender: TObject);
begin
       if pr_zakr=0 then
//ListSelect.Destroy;
end;

procedure Tfmbase_tree_grid_old.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key=vk_escape then  Tfmbase_class(sender).Close;
end;

procedure Tfmbase_tree_grid_old.FormShow(Sender: TObject);
begin
    dbgrid1.SelectedField:=dbgrid1.Columns.Grid.Fields[1] ;
    column_grid(dbgrid1,r_sprav.spr,'formi',_alias,RUser.id_user);
end;

procedure Tfmbase_tree_grid_old.inversiyaExecute(Sender: TObject);
begin
 dbgrid1.InvertSelection;
end;

procedure Tfmbase_tree_grid_old.pomititiExecute(Sender: TObject);
begin
     dbgrid1.SelectAll;
end;



procedure Tfmbase_tree_grid_old.toexcelExecute(Sender: TObject);
begin
 to_excel_g(query1,dbgrid1,datasource1,1,1);
end;

procedure Tfmbase_tree_grid_old.ToolButton6Click(Sender: TObject);
begin

end;

{procedure TFmbase_class.WMACTIVATEAPP(var Msg: TWMACTIVATEAPP);
 begin
 //Если приложение в свернутом состоянии,
   //то разворачиваем в нормальное
   if IsIconic(Application.Handle) then
     ShowWindow(Application.Handle, SW_RESTORE);
  inherited;
 end;      }


{procedure TFmbase_class.WMSYSCOMMAND(var Msg: TWMSYSCOMMAND);
 begin
 //Если сообщение "свернуть",
   // то сворачиваем главную форму приложения
   if Msg.CmdType = SC_MINIMIZE then
    ShowWindow(Application.Handle, SW_MINIMIZE)
   else
     inherited;
 end;   }



{procedure Tfmbase_class.shriftExecute(Sender: TObject);
 var
FontDialog1: TFontDialog  ;
 begin
  FontDialog1.Font := DBGrid1.Font;   // инициализируем текущим шрифтом
  if FontDialog1.Execute then
    DBGrid1.Font := FontDialog1.Font;
end;    }

end.


