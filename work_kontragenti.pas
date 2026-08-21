unit work_kontragenti;

interface
 uses  System.SysUtils,Vcl.Dialogs, System.Classes,my_lib,zmini,System.Generics.Collections,MemDS, DBAccess, MyAccess, Data.DB,Winapi.Messages;
 type
  TKontragent = record
    // Integer
    id,  pl_pdv, p_del, lich_elektro,  lich_voda   : Integer;

   flag_f, id_grupa, yur_osoba, vlasna,
    id_platnik, id_kontr, black, postiyniy, privat: Integer;

    // Date
     date_v, date_zm: TDate;

    // Time
    chas_v, chas_zm: TTime;

    // String
    osoba,nazva, ipn, edrpou, adres1, adres2,mag,
    svidotstvo, telephone1, telephone2, korotkanazva, direktor: string;

     kod_1c_u,kod_1c, kod_1c_f, buhgalter, diyalnist, bank, pasport, vidano,
    rahunok, MFO, mobtel, priz, nasp: string;

   data_vn, data_redag,active, obl, mt, prim, rayon, iban,
    FirstName, MiddleName, LastName, ref: string;
  end;

   TClKontragenti=class
   private
      alias:TMyConnection;
   public
    q:TMyQuery;
    Kontragent:TKontragent;
    id_kontr:integer;
    procedure SetKontragentParams;
    procedure LoadKontragentFromQuery;
    procedure InsertKontragent;
    procedure Updatekontragent;
    function  findename(nazva: string):boolean;
    function  findephone(phone:string;i:integer=0):boolean;
    procedure  LoadQuery;
    constructor create(status,id_kontragenta:integer;connect:TmyConnection);
    destructor Destroy; override;
  end;



 implementation

 destructor Tclkontragenti.Destroy;
 begin
  freeandnil(q);
  freeandnil(alias);
  inherited;
 end;

 constructor Tclkontragenti.create(status,id_kontragenta:integer;connect:TmyConnection);
 begin
   inherited Create;
   q:=TmyQuery.Create(nil);
   alias:=CreateWorkerConnection(connect);
   q.Connection:=alias;
   if status=1 then id_kontr:=0 ;
   if status=2 then id_kontr:=id_kontragenta;
   loadQuery;
   loadkontragentfromquery;
   q.close;
 end;

function Tclkontragenti.findephone(phone:string;i:integer=0):boolean;
begin
    result:=false;
       with q do begin
         if active then close;
         sql.Clear;
         sql.Add('select * from kontragenti where p_del=0 and mobtel like :0');
         if i=0 then
          params[0].AsString:=phone+'%'
         else
          params[0].AsString:=phone;
         open;
      end;
    if q.RecordCount<2 then result:=true;
end;


function Tclkontragenti.findename(nazva: string):boolean;
begin
  result:=false;
  with q do begin
    if active  then close;
    sql.Clear;
    sql.Add('select * from kontragenti where p_del=0 and nazva=:0');
    params[0].AsString:=nazva;
    open;
  end;
 if q.RecordCount=1 then result:=true;
end;

procedure Tclkontragenti.LoadQuery;
begin
  with q do begin
    if active  then close;
    sql.Clear;
    sql.Add('select * from kontragenti where id=:0');
    params[0].AsInteger:=id_kontr;
    open;
  end;
end;


procedure TClKontragenti.LoadkontragentFromQuery;
begin
  // Integer
  kontragent.id := Q.FieldByName('id').AsInteger;
  kontragent.osoba := Q.FieldByName('osoba').AsString;
  kontragent.pl_pdv := Q.FieldByName('pl_pdv').AsInteger;
  kontragent.p_del := Q.FieldByName('p_del').AsInteger;
  kontragent.lich_elektro := Q.FieldByName('lich_elektro').AsInteger;
  kontragent.lich_voda := Q.FieldByName('lich_voda').AsInteger;
  kontragent.active := Q.FieldByName('active').AsString;
  kontragent.kod_1c := Q.FieldByName('kod_1c').AsString;
  kontragent.kod_1c_f := Q.FieldByName('kod_1c_f').AsString;
  kontragent.mag := Q.FieldByName('mag').AsString;

  kontragent.kod_1c_u := Q.FieldByName('kod_1c_u').AsString;
  kontragent.flag_f := Q.FieldByName('flag_f').AsInteger;
  kontragent.id_grupa := Q.FieldByName('id_grupa').AsInteger;
  kontragent.yur_osoba := Q.FieldByName('yur_osoba').AsInteger;
  kontragent.vlasna := Q.FieldByName('vlasna').AsInteger;
  kontragent.id_platnik := Q.FieldByName('id_platnik').AsInteger;
  kontragent.id_kontr := Q.FieldByName('id_kontr').AsInteger;
  kontragent.black := Q.FieldByName('black').AsInteger;
  kontragent.postiyniy := Q.FieldByName('postiyniy').AsInteger;
  kontragent.privat := Q.FieldByName('privat').AsInteger;

  // Date
  kontragent.data_vn := Q.FieldByName('data_vn').AsString;
  kontragent.data_redag := Q.FieldByName('data_redag').AsString;
  kontragent.date_v := Q.FieldByName('date_v').AsDateTime;
  kontragent.date_zm := Q.FieldByName('date_zm').AsDateTime;

  // Time
  kontragent.chas_v := Q.FieldByName('chas_v').AsDateTime;
  kontragent.chas_zm := Q.FieldByName('chas_zm').AsDateTime;

  // String
  kontragent.nazva := Q.FieldByName('nazva').AsString;
  kontragent.ipn := Q.FieldByName('ipn').AsString;
  kontragent.edrpou := Q.FieldByName('edrpou').AsString;
  kontragent.adres1 := Q.FieldByName('adres1').AsString;
  kontragent.adres2 := Q.FieldByName('adres2').AsString;
  kontragent.svidotstvo := Q.FieldByName('svidotstvo').AsString;
  kontragent.telephone1 := Q.FieldByName('telephone1').AsString;
  kontragent.telephone2 := Q.FieldByName('telephone2').AsString;
  kontragent.korotkanazva := Q.FieldByName('korotkanazva').AsString;
  kontragent.direktor := Q.FieldByName('direktor').AsString;

  kontragent.buhgalter := Q.FieldByName('buhgalter').AsString;
  kontragent.diyalnist := Q.FieldByName('diyalnist').AsString;
  kontragent.bank := Q.FieldByName('bank').AsString;
  kontragent.pasport := Q.FieldByName('pasport').AsString;
  kontragent.vidano := Q.FieldByName('vidano').AsString;
  kontragent.rahunok := Q.FieldByName('rahunok').AsString;
  kontragent.MFO := Q.FieldByName('MFO').AsString;
  kontragent.mobtel := Q.FieldByName('mobtel').AsString;
  kontragent.priz := Q.FieldByName('priz').AsString;
  kontragent.nasp := Q.FieldByName('nasp').AsString;

  kontragent.obl := Q.FieldByName('obl').AsString;
  kontragent.mt := Q.FieldByName('mt').AsString;
  kontragent.prim := Q.FieldByName('prim').AsString;
  kontragent.rayon := Q.FieldByName('rayon').AsString;
  kontragent.iban := Q.FieldByName('iban').AsString;
  kontragent.FirstName := Q.FieldByName('FirstName').AsString;
  kontragent.MiddleName := Q.FieldByName('MiddleName').AsString;
  kontragent.LastName := Q.FieldByName('LastName').AsString;
  kontragent.ref := Q.FieldByName('ref').AsString;
end;

procedure TClKontragenti.SetKontragentParams;
begin
  // Integer
  Q.ParamByName('id').AsInteger := kontragent.id;
  Q.ParamByName('osoba').AsString := kontragent.osoba;
  Q.ParamByName('pl_pdv').AsInteger := kontragent.pl_pdv;
  Q.ParamByName('p_del').AsInteger := kontragent.p_del;
  Q.ParamByName('lich_elektro').AsInteger := kontragent.lich_elektro;
  Q.ParamByName('lich_voda').AsInteger := kontragent.lich_voda;
  Q.ParamByName('active').AsString := kontragent.active;
  Q.ParamByName('kod_1c').AsString := kontragent.kod_1c;
  Q.ParamByName('kod_1c_f').AsString := kontragent.kod_1c_f;
  Q.ParamByName('mag').AsString := kontragent.mag;

  Q.ParamByName('kod_1c_u').AsString := kontragent.kod_1c_u;
  Q.ParamByName('flag_f').AsInteger := kontragent.flag_f;
  Q.ParamByName('id_grupa').AsInteger := kontragent.id_grupa;
  Q.ParamByName('yur_osoba').AsInteger := kontragent.yur_osoba;
  Q.ParamByName('vlasna').AsInteger := kontragent.vlasna;
  Q.ParamByName('id_platnik').AsInteger := kontragent.id_platnik;
  Q.ParamByName('id_kontr').AsInteger := kontragent.id_kontr;
  Q.ParamByName('black').AsInteger := kontragent.black;
  Q.ParamByName('postiyniy').AsInteger := kontragent.postiyniy;
  Q.ParamByName('privat').AsInteger := kontragent.privat;

  // Date
  Q.ParamByName('data_vn').AsString := kontragent.data_vn;
  Q.ParamByName('data_redag').Asstring := kontragent.data_redag;
  Q.ParamByName('date_v').AsDate := kontragent.date_v;
  Q.ParamByName('date_zm').AsDate := kontragent.date_zm;

  // Time
  Q.ParamByName('chas_v').AsTime := kontragent.chas_v;
  Q.ParamByName('chas_zm').AsTime := kontragent.chas_zm;

  // String
  Q.ParamByName('nazva').AsString := kontragent.nazva;
  Q.ParamByName('ipn').AsString := kontragent.ipn;
  Q.ParamByName('edrpou').AsString := kontragent.edrpou;
  Q.ParamByName('adres1').AsString := kontragent.adres1;
  Q.ParamByName('adres2').AsString := kontragent.adres2;
  Q.ParamByName('svidotstvo').AsString := kontragent.svidotstvo;
  Q.ParamByName('telephone1').AsString := kontragent.telephone1;
  Q.ParamByName('telephone2').AsString := kontragent.telephone2;
  Q.ParamByName('korotkanazva').AsString := kontragent.korotkanazva;
  Q.ParamByName('direktor').AsString := kontragent.direktor;

  Q.ParamByName('buhgalter').AsString := kontragent.buhgalter;
  Q.ParamByName('diyalnist').AsString := kontragent.diyalnist;
  Q.ParamByName('bank').AsString := kontragent.bank;
  Q.ParamByName('pasport').AsString := kontragent.pasport;
  Q.ParamByName('vidano').AsString := kontragent.vidano;
  Q.ParamByName('rahunok').AsString := kontragent.rahunok;
  Q.ParamByName('MFO').AsString := kontragent.MFO;
  Q.ParamByName('mobtel').AsString := kontragent.mobtel;
  Q.ParamByName('priz').AsString := kontragent.priz;
  Q.ParamByName('nasp').AsString := kontragent.nasp;

  Q.ParamByName('obl').AsString := kontragent.obl;
  Q.ParamByName('mt').AsString := kontragent.mt;
  Q.ParamByName('prim').AsString := kontragent.prim;
  Q.ParamByName('rayon').AsString := kontragent.rayon;
  Q.ParamByName('iban').AsString := kontragent.iban;
  Q.ParamByName('FirstName').AsString := kontragent.FirstName;
  Q.ParamByName('MiddleName').AsString := kontragent.MiddleName;
  Q.ParamByName('LastName').AsString := kontragent.LastName;
  Q.ParamByName('ref').AsString := kontragent.ref;
end;

procedure TClKontragenti.InsertKontragent;
begin
  q.close;
  q.sql.Clear;
  Q.SQL.Text :=
    'insert into  kontragenti (' +
    'id,nazva,ipn,osoba,edrpou,pl_pdv,data_vn,data_redag,adres1,adres2,' +
    'svidotstvo,telephone1,telephone2,p_del,korotkanazva,lich_elektro,lich_voda,active,' +
    'direktor,buhgalter,diyalnist,bank,pasport,vidano,rahunok,MFO,kod_1c,kod_1c_f,' +
    'mag,kod_1c_u,flag_f,date_v,chas_v,date_zm,chas_zm,id_grupa,yur_osoba,vlasna,' +
    'id_platnik,id_kontr,mobtel,priz,nasp,obl,mt,black,prim,rayon,postiyniy,iban,' +
    'FirstName,MiddleName,LastName,privat,ref' +
    ') values (' +
    ':id,:nazva,:ipn,:osoba,:edrpou,:pl_pdv,:data_vn,:data_redag,:adres1,:adres2,' +
    ':svidotstvo,:telephone1,:telephone2,:p_del,:korotkanazva,:lich_elektro,:lich_voda,:active,' +
    ':direktor,:buhgalter,:diyalnist,:bank,:pasport,:vidano,:rahunok,:MFO,:kod_1c,:kod_1c_f,' +
    ':mag,:kod_1c_u,:flag_f,:date_v,:chas_v,:date_zm,:chas_zm,:id_grupa,:yur_osoba,:vlasna,' +
    ':id_platnik,:id_kontr,:mobtel,:priz,:nasp,:obl,:mt,:black,:prim,:rayon,:postiyniy,:iban,' +
    ':FirstName,:MiddleName,:LastName,:privat,:ref' +
    ')';

  SetKontragentParams;
  Q.Execute;
end;

procedure TClKontragenti.UpdateKontragent;
begin
  q.close;
  q.sql.Clear;
  Q.SQL.Text :=
    'update kontragenti set ' +
    'nazva=:nazva,ipn=:ipn,osoba=:osoba,edrpou=:edrpou,pl_pdv=:pl_pdv,' +
    'data_vn=:data_vn,data_redag=:data_redag,adres1=:adres1,adres2=:adres2,' +
    'svidotstvo=:svidotstvo,telephone1=:telephone1,telephone2=:telephone2,p_del=:p_del,' +
    'korotkanazva=:korotkanazva,lich_elektro=:lich_elektro,lich_voda=:lich_voda,active=:active,' +
    'direktor=:direktor,buhgalter=:buhgalter,diyalnist=:diyalnist,bank=:bank,' +
    'pasport=:pasport,vidano=:vidano,rahunok=:rahunok,MFO=:MFO,' +
    'kod_1c=:kod_1c,kod_1c_f=:kod_1c_f,mag=:mag,kod_1c_u=:kod_1c_u,flag_f=:flag_f,' +
    'date_v=:date_v,chas_v=:chas_v,date_zm=:date_zm,chas_zm=:chas_zm,' +
    'id_grupa=:id_grupa,yur_osoba=:yur_osoba,vlasna=:vlasna,id_platnik=:id_platnik,' +
    'id_kontr=:id_kontr,mobtel=:mobtel,priz=:priz,nasp=:nasp,obl=:obl,mt=:mt,' +
    'black=:black,prim=:prim,rayon=:rayon,postiyniy=:postiyniy,iban=:iban,' +
    'FirstName=:FirstName,MiddleName=:MiddleName,LastName=:LastName,privat=:privat,ref=:ref ' +
    'where id=:id';

  SetKontragentParams;
  Q.Execute;
  id_kontr:=q.InsertId;
end;
end.
