unit base_tree_grid;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.ToolWin,my_lib,zmini;


 type
  Tfmbase_tree_grid = class(Tfmbase_class)
    Tree: TTreeView;
    QTree: TMyQuery;
    QVetki: TMyQuery;
    procedure TreeChange(Sender: TObject; Node: TTreeNode);
  private
    drevo:TRTree;
    flag_l:boolean;
    vetka:string;
    index_list:integer;
//    id_v_r:integer;
    id_v_riven,id_rod, id_vetki:integer;


   procedure open_tree(q: tMyquery;tabname,polename:string;znach:integer);
   procedure del_node;
   function proverka_vidal(const id_vetki:integer):boolean;

   procedure ExpandLevel( Node : TTreeNode);
   Procedure RebuildTreeCompanies;
   procedure poisk_vetki(id_vetki:integer);
    { Private declarations }
  public
    base_name,baza_tree,id_name: string;
    procedure tree_open(zap:string);
    procedure TreeExpanding(Sender: TObject; Node: TTreeNode;
      var AllowExpansion: Boolean);
    { Public declarations }


  end;

var
  fmbase_tree_grid: Tfmbase_tree_grid;

implementation

{$R *.dfm}

 function Tfmbase_tree_grid.proverka_vidal(const id_vetki:integer):boolean;
 var q:tMyquery;
 begin
   q:=tMyquery.Create(nil);
   q.Connection:=_alias;
   with q do begin
     q.SQL.Add('select * from '+base_name+ ' where id_rod=:0 and p_del=0');
     params[0].AsInteger:=id_vetki;
     open;
   end;
   if q.RecordCount>0 then result:=false else
   result:=true;
   q.close;
   freeandnil(q);
 end;




procedure Tfmbase_tree_grid.open_tree(q: tMyquery;tabname,polename:string;znach:integer);
var zap:string;
begin
zap:='select * from '+tabname+' where '+polename+' =:0 and p_del=0';
with q do begin
   if active then close;
   sql.Clear;
   sql.Add(zap);
   params[0].asinteger:=znach;
   open;
end;
end;

procedure Tfmbase_tree_grid.del_node;
var i:integer;
begin
  if proverka_vidal(id_vetki) then begin
   if del_zap(_alias,base_name,id_vetki) then begin
       i:=id_rod;
       RebuildTreeCompanies;
      // tree.Items[0].Expand(false);
       poisk_vetki(i);
    end;
  end else
  showmessage('У гілки є дочерні');
end;

 procedure Tfmbase_tree_grid.poisk_vetki(id_vetki:integer);
 var   noddy:TTreeNode;
      searching,Allow  : Boolean;
 begin
 Tree.Items.BeginUpdate;

             noddy := tree.items[0];
             searching := true;
             while (searching) and (noddy <> nil) do
             begin
             if integer(noddy.Data) = id_vetki then
             begin
               searching := false;
               tree.selected := noddy;
               tree.setfocus;
              end
              else begin
                if noddy.HasChildren then  Tree.OnExpanding(Tree ,noddy, Allow);
                noddy := noddy.getnext;
              end;
           end;
           Tree.Items.endUpdate;
end;


procedure Tfmbase_tree_grid.tree_open(zap:string);
begin
  with qtree do begin
      sql.Add(zap);
      params[0].asinteger:=0;
      open;
  end;
end;

procedure Tfmbase_tree_grid.ExpandLevel( Node : TTreeNode);
Var ID , i   : Integer;
    TreeNode : TTreeNode;
Begin
    // Для самого верхнего уровня выбрать только тех,
    // кто не имеет родителей.
    IF Node = nil Then ID:=0
    Else ID:=Integer(Node.Data);

    qtree.Close;
    qTree.params[0].AsInteger:=ID;
    qTree.Open;

    Tree.Items.BeginUpdate;

    For i:=1 To qTree.RecordCount Do
    Begin
       TreeNode:=Tree.Items.AddChildObject(Node ,
                                  qtree.FieldByName('Nazva').AsString ,
                                  Pointer(qtree.FieldByName('ID').AsInteger));

      // TreeNode.ImageIndex:=1;
       //TreeNode.SelectedIndex:=0;
       Tree.Items.AddChildObject(TreeNode , '' , nil);

       qtree.Next;
    End;

    Tree.Items.EndUpdate;

End;




procedure Tfmbase_tree_grid.TreeChange(Sender: TObject; Node: TTreeNode);
 Var ID_: Integer;
begin
  { IF TTreeView(Sender).Selected <> nil Then
   Begin
       ID_:=Integer(TTreeView(Sender).Selected.Data);
       qtree.close;
       qtree.params[0].AsInteger:=ID_;
       qtree.Open;
       id_vetki:= Integer(TTreeView(Sender).Selected.Data);
       openq(qvetki,drevo.baza_tree,id_vetki);
       id_v_riven:=qvetki.fieldbyname('v_riven').asinteger;
       id_rod:=qvetki.fieldbyname('id_rod').asinteger;
    end;     }

end;

procedure Tfmbase_tree_grid.TreeExpanding(Sender: TObject; Node: TTreeNode;
  var AllowExpansion: Boolean);
begin
 IF Node = nil Then Exit;
  IF Node.getFirstChild.Data = nil
  Then Begin
          Node.DeleteChildren;
          ExpandLevel(Node);
       End;
  end;



Procedure Tfmbase_tree_grid.RebuildTreeCompanies;
Begin
    Tree.Items.Clear;
//    ExpandLevel(nil);
End;

end.
