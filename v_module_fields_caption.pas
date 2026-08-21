unit v_module_fields_caption;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,module_field_manager;

type
  Tfmv_module_fields_caption = class(TForm)
    ComboBox1: TComboBox;
    Edit1: TEdit;
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    Label2: TLabel;
    procedure Button2Click(Sender: TObject);
  private
    procedure write_caption;
    { Private declarations }
  public
   id_module_fields,id_modules:integer;
    { Public declarations }
  end;

var
  fmv_module_fields_caption: Tfmv_module_fields_caption;

implementation

{$R *.dfm}

uses dbmodul;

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

procedure Tfmv_module_fields_caption.Button2Click(Sender: TObject);
begin
close;
end;

end.
