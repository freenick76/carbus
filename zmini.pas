unit zmini;

interface
uses
 Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus,my_lib,MemDS, DBAccess, MyAccess,System.Generics.Collections;




 var
  Ruser:TR_User;
  RSystem_znach:TRSystem_znach;
  kurs:TRkurs;
   constalias:TRConstStatti;
  _alias:TMyConnection;
   _min_shef:currency;
  _id_p_vo_r,_pereglyad,_redag:integer;
  _pidpriemstva_r:string;
  _kilkist_perevirok,_block,_t_block,_block_system:integer;
  _last_date:TDateTime;
 //  _system_data,_data_kuryer, _time_proved,_data_vihid:TDateTime;
 // _ver,_user,_alais_nazva:string;
implementation

end.
