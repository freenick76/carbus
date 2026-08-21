unit v_module_fields_caption;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,module_field_manager,
  Vcl.ExtCtrls;

type
  Tfmv_module_fields_caption = class(TForm)
    ComboBox1: TComboBox;
    Edit1: TEdit;
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    Label2: TLabel;
    ComboBox2: TComboBox;
    RG: TRadioGroup;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure write_caption;
    procedure write_calc;
    { Private declarations }
  public
   zapis,id_module_fields,id_modules,calc:integer;
    { Public declarations }
  end;

var
  fmv_module_fields_caption: Tfmv_module_fields_caption;

implementation

{$R *.dfm}

uses dbmodul;


procedure Tfmv_module_fields_caption.write_calc;
var
FM:TModuleFieldManager;
begin
 try
   FM := TModuleFieldManager.Create(fmdbmodul.MyCon,id_modules,'UK');
  if rg.ItemIndex=0 then
   fm.AddCalculatedField(edit1.Text,fm.get_fieldkind(combobox2.Text),true) ;
 finally
   fm.free;
 end;
end;


procedure Tfmv_module_fields_caption.write_caption;
var
FM:TModuleFieldManager;
begin
 try
   FM := TModuleFieldManager.Create(fmdbmodul.MyCon,id_modules,'UK');
   fm.SaveCaptionByField(label2.Caption,combobox1.Text,trim(edit1.Text));
 finally
   fm.free;
 end;
end;

procedure Tfmv_module_fields_caption.Button1Click(Sender: TObject);
begin
if calc=0 then
   write_caption;
if calc=1 then begin
   write_calc;
   zapis:=1;
end;
close;
end;

procedure Tfmv_module_fields_caption.Button2Click(Sender: TObject);
begin
close;
end;

procedure Tfmv_module_fields_caption.FormShow(Sender: TObject);
begin
activecontrol:=edit1;
end;

end.
