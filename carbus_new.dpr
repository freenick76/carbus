program carbus_new;

uses
  Vcl.Forms,
  dbmodul in 'dbmodul.pas' {fmdbmodul: TDataModule},
  zmini in 'zmini.pas',
  zaprosi in 'zaprosi.pas',
  osform in 'osform.pas' {fmosform},
  my_lib in 'my_lib.pas',
  ruh_koshtiv in 'ruh_koshtiv.pas' {fmruh_koshtiv},
  pasw in 'pasw.pas' {fmpasw},
  mydbgrid in 'mydbgrid.pas',
  userclass in 'userclass.pas',
  sprav in 'sprav.pas' {fmsprav},
  v_zap_d in 'v_zap_d.pas' {fmv_zap_d},
  pidrozdili in 'pidrozdili.pas' {fmpidrozdili},
  posh in 'posh.pas' {Fmposh},
  poshuk_dov in 'poshuk_dov.pas' {Fmposhuk_dov},
  kontragenti in 'kontragenti.pas' {fmkontragenti},
  mashini in 'mashini.pas' {fmmashini},
  base_tree_grid in 'base_tree_grid.pas' {fmbase_tree_grid},
  vidpravki in 'vidpravki.pas' {fmvidpravki},
  v_vidpravki in 'v_vidpravki.pas' {fmv_vidpravki},
  v_zap in 'v_zap.pas' {fmv_zap},
  v_yur_os in 'v_yur_os.pas' {fmv_yur_os},
  vidpr in 'vidpr.pas' {fmvidpr},
  gr_lib in 'gr_lib.pas',
  work_vidpravki in 'work_vidpravki.pas',
  poshtaclass in 'poshtaclass.pas',
  work_kontragenti in 'work_kontragenti.pas',
  work_poshta in 'work_poshta.pas',
  uAccessManager in 'uAccessManager.pas',
  moduli in 'moduli.pas' {fmmoduli},
  base_class in 'base_class.pas' {fmbase_class},
  roli in 'roli.pas' {fmroles},
  moduli_query in 'moduli_query.pas' {fmmoduli_query},
  module_field_manager in 'module_field_manager.pas',
  v_module_fields_caption in 'v_module_fields_caption.pas' {fmv_module_fields_caption};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfmdbmodul, fmdbmodul);
  Application.CreateForm(Tfmosform, fmosform);
 // Application.CreateForm(Tfmv_module_fields_caption, fmv_module_fields_caption);
  // Application.CreateForm(Tfmmoduli_query, fmmoduli_query);
  // Application.CreateForm(Tfmmoduli, fmmoduli);
 // Application.CreateForm(Tfmroles, fmroles);
  Application.Run;
end.
