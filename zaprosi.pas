unit zaprosi;

interface
uses     Winapi.Windows, Winapi.Messages,  System.SysUtils, System.Classes,
   Vcl.Graphics,Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ComCtrls,Data.DB,
   Vcl.DBGrids,MemDS, DBAccess, MyAccess,MyDBGrid,System.Generics.Collections,Winapi.ActiveX,
  System.SyncObjs,system.Variants,System.Win.ComObj,my_lib,zmini;

const zap_ruh_koshtiv='SELECT a.*, b.nazva AS p_f,c.nazva AS vid_ruhu, d.nazva AS pidrozdili, e.nazva AS pidpriemstva, f.nazva AS platnik_oderjuvach,g.nazva AS statti,'+
' g.vpliv, g.prior, g.id_tab, i.nazva AS priznach_plat,q.nazva AS banki,l.nazva AS grupa,  n.nazva AS vidpovidal,h.nazva AS kontragent'+
'  FROM ruh_koshtiv a JOIN plan_fakt b ON a.id_plan_fakt = b.id JOIN vid_ruhu c  ON a.id_vid_ruhu = c.id '+
' JOIN pidrozdili d  ON a.id_pidrozdili = d.id  JOIN pidpriemstva e  ON a.id_p_vo = e.id '+
' JOIN platnik_oderjuvach f ON a.id_platnik_oderjuvach = f.id JOIN statti g ON a.id_statti = g.id '+
' JOIN priznach_plat i ON a.id_priznach_plat = i.id JOIN banki q  ON a.id_banki = q.id  JOIN spr_ruh_grosh3 l ON g.id_level3 = l.id '+
' JOIN vidpovidal n ON n.id = a.id_vidpovidal LEFT JOIN kontragenti h  ON a.id_kontr = h.id '+
' WHERE  a.p_del = 0 AND  b.p_del = 0 AND c.p_del = 0 AND  d.p_del = 0 AND  e.p_del = 0 AND  f.p_del = 0 AND '+
' g.p_del = 0 AND i.p_del = 0 AND  n.p_del = 0';

const zap_pidrozdili='select a.*,b.nazva as viddil,c.nazva as misce_zberigannya,d.nazva as pidpriemstvo '+
                      ' from pidrozdili a '+
                      ' left join viddili b on a.id_viddili=b.id ' +
                      ' left join misce_zberigannya c on a.id_misce_zberigannya=c.id'+
                      ' left join pidpriemstva d on a.id_pidpriemstva=d.id '+
                      ' where a.p_del=0 ';

function poperedjennya_zborgovanosti(interval_str:string;d,user:string;data_start_bl:TdateTime):integer;
function poperedjennya_order(interval_str,d,user:string):integer;
//procedure perevirka_na_block(var block_:integer;user:TR_User;var l2:tlist<Integer>);
function perevirka_nd(d:tdatetime;var l:tlist<integer>;user:Tr_user):boolean;
procedure perevirka_proved(user:TR_user;var block_proved:integer);
function perevika_ttn(alias:Tmyconnection;nd:string;data:tdatetime;id_vidpravki:integer):boolean;
function zap_vidpr(id_doc:integer=0):string;
function zap_foto(kartka,pp:integer):string;
implementation

function zap_foto(kartka,pp:integer):string;
begin
 if pp<>0 then
 result:='select * from foto where id_kartki='+inttostr(kartka)+' and pn='+inttostr(pp)+' and p_del=0' else
 result:='select * from foto where id_kartki='+inttostr(kartka)+' and p_del=0';

end;


function zap_vidpr(id_doc:integer=0):string;
var zap:string;
begin
zap:='select a.*,b.nazva as zapch ,c.nazva as avto,d.nazva as pr_posl,e.nazva as tip_poslugi,f.nomer,f.nomer_sklad '+
        '  from  avto c ,zapch_v a '+
        '  left join zapch b on b.id =a.id_zapch '+
        '  left join pr_poslugi d on a.id_pr_poslugi=d.id and d.p_del=0 '+
        '  left join tip_poslugi e on a.id_tip_poslugi=e.id and e.p_del=0 '+
        '  left join kartki f on a.src<>0 and a.src=f.id '+
        '  where a.p_del=0 and b.p_del=0 and c.p_del=0 and c.p_del=0 and a.id_mashini=c.id ';
   if id_doc<>0 then
     zap:=zap+' and a.id_vidpravki='+inttostr(id_doc);
   result:=zap;
end;


function perevika_ttn(alias:Tmyconnection;nd:string;data:tdatetime;id_vidpravki:integer):boolean;
var q:tMyquery;
begin
  try
     q:=tMyquery.Create(nil);
     q.Connection:=alias;
     with q do begin
       if active then close;
       sql.Clear;
       sql.Add('select id from vidpravki where p_del=0 and data=:0 and nd=:1');
       params[0].AsDate:=data;
       params[1].AsString:=nd;
       open;
     end;
    if (q.RecordCount<>0) and (q.fieldbyname('id').asinteger<>id_vidpravki) then result:=true else result:=false;
  finally
   q.close;
   freeandnil(q);
  end;
end;


function poperedjennya_zborgovanosti(interval_str:string;d,user:string;data_start_bl:TdateTime):integer;
var zapros:string;
   q:tMyquery;
begin
  zapros:='select * from vidpravki where p_del=0 and zayavka=0 and dano_borg=0 and zabrano_p=0 and arhiv=0  and (borg>0) and util=0 and prodav="'+user+'" and data>="'+d_s(data_start_bl)+
  '" and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and  (((data+interval '+interval_str +' day<="'+d+'") and (data_zab is null)) or  (data_zab<="'+d+'")) ';
     q:=tMyquery.Create(nil);
     q.Connection:=_alias;
    with q do begin
         if active then close;
         sql.Clear;
         sql.Add(zapros);
         open;
         last;
        first;
     end;
   if q.RecordCount>0 then result:=1 else result:=0;
   q.close;
   freeandnil(q);

end;

function poperedjennya_order(interval_str,d,user:string):integer;
var zapros:string;
   q:tMyquery;
begin
     zapros:='select * from vidpravki where p_del=0 and zayavka=0 and stan_povern=1  and borg>0 and util=0 and prodav="'+user+'"' +
     ' and povern=1 and spis=0 and (data+interval '+interval_str +' day<="'+d+'") and kil_form_order=0 ';
     q:=tMyquery.Create(nil);
     q.Connection:=_alias;
     with q do begin
         if active then close;
         sql.Clear;
         sql.Add(zapros);
         open;
         last;
        first;
     end;
   if q.RecordCount>0 then result:=1 else result:=0;
   q.close;
   freeandnil(q);
end;


function perevirka_nd(d:tdatetime;var l:tlist<integer>;user:Tr_user):boolean;
var q1:tMyquery;
    zap:string;
begin
  q1:=tMyquery.Create(nil);
  q1.Connection:=_alias;
  zap:= 'select * from vidpravki where p_del=0 and zayavka=0  and dano_borg=0 and proved=0 and arhiv=0  and util=0 '+
  'and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+
  '" and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and  data<"'+d_s(d)+'" ';

  with q1 do begin
    sql.Add(zap);
    open;
  end;
   result:=false;
   while not q1.Eof do begin
     if ((trim(q1.FieldByName('nd').asstring)='') and (trim(q1.fieldbyname('post').asstring)='Íîâà ïîøòà')) or (q1.FieldByName('zibr').asinteger=0)
     or  (q1.FieldByName('vidpravka').asinteger=0) or ((q1.fieldbyname('pomis').asinteger=1) and (q1.FieldByName('post').asstring<>'Ïî ì³ñöþ' ))
      then begin
        l.Add(q1.fieldbyname('id').asinteger);
        result:=true;
       end;
      q1.Next;
    end;
  end;

 procedure perevirka_proved(user:TR_user;var block_proved:integer);
var day_t,z,d_s1,z1:string;
    d_t :tdatetime;
   query18,query19:tMyQuery;
   l:tlist<INTEGER>;
begin
 if (time()>strtotime('10:00')) and (time()<strtotime('18:30'))then
 begin
    if perevirka_nd(date(),l,user) then begin
       showmessage('Відбувається блокування!!! Не має номерів декларацій');
       ed_zap(_alias,'user','bl3',1,user.id_user,1) ;
       block_proved:=1;
       exit;
    end else
    begin
       ed_zap(_alias,'user','bl3',0,user.id_user,1) ;
       block_proved:=0;
    end;
  end;

  try
   query18:=tMyquery.Create(nil);
   query18.Connection:=_alias;
   query19:=tMyquery.Create(nil);
   query19.Connection:=_alias;
   d_t:=date()-1;
   day_t:=d_s(date());
   if get_day(d_t)='Нд' then    d_t:=d_t-1;
   d_s1:=d_s(d_t);
   z:='select * from vidpravki where p_del=0 and povern=0 and data<="'+d_s1+'" and prodav="'+user.user+
   '" and ((pomis=0 and proved=0) or (pomis=1 and borg=0 and proved=0)  or (pomis=1 and borg>0 and dano_borg=0 and zavd=0 ) or (pomis=1 and borg>0 and dano_borg=1 and zavd=0 and proved=0))  and zayavka=0 and data>="2022-08-01"'  ;
   with query18 do begin
     if active then close;
     sql.Clear;
     sql.Add(z);
     open;
   end;
   query18.last;
   if query18.RecordCount>0 then begin
      ed_zap(_alias,'user','bl2',1,user.id_user,1) ;
      block_proved:=1;
      showmessage('Є непроведені документи за минулий день, або непроплачені по місцю!');
   end else begin
      ed_zap(_alias,'user','bl2',0,user.id_user,1) ;
      block_proved:=0;
   end;
 finally
   query18.close;  query19.close;
   freeandnil(query18);
   freeandnil(query19);
 end;
end;

end.
