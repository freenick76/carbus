unit work_vidpravki;

interface
 uses  System.SysUtils,Vcl.Dialogs, System.Classes,my_lib,zmini,System.Generics.Collections,MemDS, DBAccess, MyAccess, Data.DB,Winapi.Messages;

type
  TVidpravka = record
    // Integer
    Id,  p_del, vidterm, id_user_v,
    id_user_ed, id_pidrozdil, zabr, pomis, proved: Integer;
    povern, zibr, id_user_zibr, zamina, pidtv_zamin,
    pidtv_borg, id_user_pidtv_povern, dosilka, stan_povern, nalojka: Integer;
    pidtv_nalojki, spis, id_user_spis,  k_n,
     kuryer, vid_povern, id_misce_zberigannya: Integer;
    kil_pr, zabrano_p, pr_zayavki,
    aktual_z,  perekup, zn_kom, util: Integer;
    f_er,  pidtv_povern_ker, arhiv, avto_skald,
    id_user_vidpravki, id_kontr, kil_form_order, pr_new_mash,id_pidpriemec,mis: Integer;
    tijden, pr_ed, postiyniy, druk_povern,druk_chek,k_t_misc,
    vmist_poshta,yur_osoba,id_povern,vipl, form_poshta, sklad, vidpravka,man: Integer;
    // Double
    summa, zavd, borg, znijka, sum_povern,k_t,
    dolar, dano_borg, summa_doc, sum_doc_dolar, pidtv_dlya_oplati: Double;
    // Date
    data, data_v,data_znijki, data_ed, data_pr, data_povern,data_v_p, data_zayavki,data_vipl,data_kuryer,data_util,data_sklad,
     date_zibr, data_pidtv_povern, data_naloj, data_vidpravki,data_spis,data_man,data_form_order, data_kom,data_zab: TDate;
    d_t_vidpravki:TDateTime;
     // Time
    time_v, time_ed,time_zibr, time_pidtv_povern,time_pr, time_spis: TTime;
     // String
    k_n2,kartka,avto,posta, naspunkt, oblast, prizv, mobtel, primitka, prodav, avto2, nd, prim2,nomer_chek: string;
    pidrozdil, zapch,  post, viddil,  adres,name_misce_zberigannya,  zayavka, primitka_poshta: string;
    primitka_zb,  data_pog_povern,  resume_vozrat, primitka_pakuvalnika, rayon,  vidpr: string;
    resume_povern, user_zibr, bud, kv, status_poshta, refnd, SettlementTypeDescription, pr_znijki: string;
  end;

  TClVidpravka=class
    private
    alias:TMyConnection;
   public
    vidpr_r:Tvidpravka;
    id_vidpr:integer;
    q:TMyQuery;
    procedure SetVidpravkaParams;
    procedure LoadVidpravkaFromQuery;
    procedure InsertVidpravka;
    procedure UpdateVidpravka;
    procedure LoadQuery(id_vidpravki:integer);
    constructor create(status,id_vidpravki:integer;connect:TmyConnection);
    destructor Destroy; override;
  end;
 implementation

 destructor TclVidpravka.Destroy;
 begin
  freeandnil(q);
  freeandnil(alias);
  inherited;
 end;

 constructor TclVidpravka.create(status,id_vidpravki:integer;connect:TmyConnection);
 begin
   inherited Create;
   q:=TmyQuery.Create(nil);
   alias:=CreateWorkerConnection(connect);
   q.Connection:=alias;
   if status=1 then id_vidpravki:=0 ;
   if status=2 then id_vidpr:=id_vidpravki;
   loadQuery(id_vidpr);
   loadvidpravkafromquery;
 end;

procedure TclVidpravka.LoadQuery(id_vidpravki:integer);
begin
  with q do begin
    if active  then close;
    sql.Clear;
    sql.Add('select * from vidpravki where id=:0');
    params[0].AsInteger:=id_vidpravki;
    open;
  end;
end;

procedure TclVidpravka.LoadVidpravkaFromQuery;
begin
  // Integer
  vidpr_r.Id := Q.FieldByName('Id').AsInteger;
  vidpr_r.avto := Q.FieldByName('avto').AsString;
  vidpr_r.p_del := Q.FieldByName('p_del').AsInteger;
  vidpr_r.vidterm := Q.FieldByName('vidterm').AsInteger;
  vidpr_r.id_user_v := Q.FieldByName('id_user_v').AsInteger;
  vidpr_r.id_user_ed := Q.FieldByName('id_user_ed').AsInteger;
  vidpr_r.id_pidrozdil := Q.FieldByName('id_pidrozdil').AsInteger;
  vidpr_r.zabr := Q.FieldByName('zabr').AsInteger;
  vidpr_r.pomis := Q.FieldByName('pomis').AsInteger;
  vidpr_r.proved := Q.FieldByName('proved').AsInteger;

  vidpr_r.povern := Q.FieldByName('povern').AsInteger;
  vidpr_r.zibr := Q.FieldByName('zibr').AsInteger;
  vidpr_r.id_user_zibr := Q.FieldByName('id_user_zibr').AsInteger;
  vidpr_r.zamina := Q.FieldByName('zamina').AsInteger;
  vidpr_r.pidtv_zamin := Q.FieldByName('pidtv_zamin').AsInteger;
  vidpr_r.pidtv_borg := Q.FieldByName('pidtv_borg').AsInteger;
  vidpr_r.id_user_pidtv_povern := Q.FieldByName('id_user_pidtv_povern').AsInteger;
  vidpr_r.dosilka := Q.FieldByName('dosilka').AsInteger;
  vidpr_r.stan_povern := Q.FieldByName('stan_povern').AsInteger;
  vidpr_r.nalojka := Q.FieldByName('nalojka').AsInteger;

  vidpr_r.pidtv_nalojki := Q.FieldByName('pidtv_nalojki').AsInteger;
  vidpr_r.spis := Q.FieldByName('spis').AsInteger;
  vidpr_r.id_user_spis := Q.FieldByName('id_user_spis').AsInteger;
  vidpr_r.kartka := Q.FieldByName('kartka').AsString;
  vidpr_r.k_n := Q.FieldByName('k_n').AsInteger;
  vidpr_r.k_n2 := Q.FieldByName('k_n2').AsString;
  vidpr_r.kuryer := Q.FieldByName('kuryer').AsInteger;
  vidpr_r.vid_povern := Q.FieldByName('vid_povern').AsInteger;
  vidpr_r.id_misce_zberigannya := Q.FieldByName('id_misce_zberigannya').AsInteger;
  vidpr_r.pr_znijki := Q.FieldByName('pr_znijki').AsString;

  vidpr_r.kil_pr := Q.FieldByName('kil_pr').AsInteger;
  vidpr_r.zabrano_p := Q.FieldByName('zabrano_p').AsInteger;
  vidpr_r.pr_zayavki := Q.FieldByName('pr_zayavki').AsInteger;
  vidpr_r.aktual_z := Q.FieldByName('aktual_z').AsInteger;
  vidpr_r.user_zibr := Q.FieldByName('user_zibr').AsString;
  vidpr_r.perekup := Q.FieldByName('perekup').AsInteger;
  vidpr_r.zn_kom := Q.FieldByName('zn_kom').AsInteger;
  vidpr_r.util := Q.FieldByName('util').AsInteger;

  vidpr_r.f_er := Q.FieldByName('f_er').AsInteger;
  vidpr_r.resume_povern := Q.FieldByName('resume_povern').AsString;
  vidpr_r.pidtv_povern_ker := Q.FieldByName('pidtv_povern_ker').AsInteger;
  vidpr_r.arhiv := Q.FieldByName('arhiv').AsInteger;
  vidpr_r.avto_skald := Q.FieldByName('avto_skald').AsInteger;
  vidpr_r.id_user_vidpravki := Q.FieldByName('id_user_vidpravki').AsInteger;
  vidpr_r.id_kontr := Q.FieldByName('id_kontr').AsInteger;
  vidpr_r.kil_form_order := Q.FieldByName('kil_form_order').AsInteger;
  vidpr_r.pr_new_mash := Q.FieldByName('pr_new_mash').AsInteger;
  vidpr_r.id_pidpriemec := Q.FieldByName('id_pidpriemec').AsInteger;
  vidpr_r.mis := Q.FieldByName('mis').AsInteger;

  vidpr_r.tijden := Q.FieldByName('tijden').AsInteger;
  vidpr_r.pr_ed := Q.FieldByName('pr_ed').AsInteger;
  vidpr_r.postiyniy := Q.FieldByName('postiyniy').AsInteger;
  vidpr_r.druk_povern := Q.FieldByName('druk_povern').AsInteger;
  vidpr_r.druk_chek := Q.FieldByName('druk_chek').AsInteger;
  vidpr_r.k_t_misc := Q.FieldByName('k_t_misc').AsInteger;
  vidpr_r.vmist_poshta := Q.FieldByName('vmist_poshta').AsInteger;
  vidpr_r.yur_osoba := Q.FieldByName('yur_osoba').AsInteger;
  vidpr_r.id_povern := Q.FieldByName('id_povern').AsInteger;
  vidpr_r.vipl := Q.FieldByName('vipl').AsInteger;
  vidpr_r.form_poshta := Q.FieldByName('form_poshta').AsInteger;
  vidpr_r.sklad := Q.FieldByName('sklad').AsInteger;
  vidpr_r.vidpravka := Q.FieldByName('vidpravka').AsInteger;
  vidpr_r.man := Q.FieldByName('man').AsInteger;

  // Double
  vidpr_r.summa := Q.FieldByName('summa').AsFloat;
  vidpr_r.zavd := Q.FieldByName('zavd').AsFloat;
  vidpr_r.borg := Q.FieldByName('borg').AsFloat;
  vidpr_r.znijka := Q.FieldByName('znijka').AsFloat;
  vidpr_r.sum_povern := Q.FieldByName('sum_povern').AsFloat;
  vidpr_r.k_t := Q.FieldByName('k_t').AsFloat;
  vidpr_r.dolar := Q.FieldByName('dolar').AsFloat;
  vidpr_r.dano_borg := Q.FieldByName('dano_borg').AsFloat;
  vidpr_r.summa_doc := Q.FieldByName('summa_doc').AsFloat;
  vidpr_r.sum_doc_dolar := Q.FieldByName('sum_doc_dolar').AsFloat;
  vidpr_r.pidtv_dlya_oplati := Q.FieldByName('pidtv_dlya_oplati').AsFloat;

  // Date
  vidpr_r.data := Q.FieldByName('data').AsDateTime;
  vidpr_r.data_v := Q.FieldByName('data_v').AsDateTime;
  vidpr_r.data_znijki := Q.FieldByName('data_znijki').AsDateTime;
  vidpr_r.data_ed := Q.FieldByName('data_ed').AsDateTime;
  vidpr_r.data_pr := Q.FieldByName('data_pr').AsDateTime;
  vidpr_r.data_povern := Q.FieldByName('data_povern').AsDateTime;
  vidpr_r.data_v_p := Q.FieldByName('data_v_p').AsDateTime;
  vidpr_r.data_zayavki := Q.FieldByName('data_zayavki').AsDateTime;
  vidpr_r.data_vipl := Q.FieldByName('data_vipl').AsDateTime;
  vidpr_r.data_kuryer := Q.FieldByName('data_kuryer').AsDateTime;
  vidpr_r.data_util := Q.FieldByName('data_util').AsDateTime;
  vidpr_r.data_sklad := Q.FieldByName('data_sklad').AsDateTime;
  vidpr_r.date_zibr := Q.FieldByName('date_zibr').AsDateTime;
  vidpr_r.data_pidtv_povern := Q.FieldByName('data_pidtv_povern').AsDateTime;
  vidpr_r.data_naloj := Q.FieldByName('data_naloj').AsDateTime;
  vidpr_r.data_vidpravki := Q.FieldByName('data_vidpravki').AsDateTime;
  vidpr_r.data_spis := Q.FieldByName('data_spis').AsDateTime;
  vidpr_r.data_man := Q.FieldByName('data_man').AsDateTime;
  vidpr_r.data_form_order := Q.FieldByName('data_form_order').AsDateTime;
  vidpr_r.data_kom := Q.FieldByName('data_kom').AsDateTime;
  vidpr_r.data_zab := Q.FieldByName('data_zab').AsDateTime;

  vidpr_r.d_t_vidpravki := Q.FieldByName('d_t_vidpravki').AsDateTime;

  // Time
  vidpr_r.time_v := Q.FieldByName('time_v').AsDateTime;
  vidpr_r.time_ed := Q.FieldByName('time_ed').AsDateTime;
  vidpr_r.time_zibr := Q.FieldByName('time_zibr').AsDateTime;
  vidpr_r.time_pidtv_povern := Q.FieldByName('time_pidtv_povern').AsDateTime;
  vidpr_r.time_pr := Q.FieldByName('time_pr').AsDateTime;
  vidpr_r.time_spis := Q.FieldByName('time_spis').AsDateTime;

  // String
  vidpr_r.posta := Q.FieldByName('posta').AsString;
  vidpr_r.naspunkt := Q.FieldByName('naspunkt').AsString;
  vidpr_r.oblast := Q.FieldByName('oblast').AsString;
  vidpr_r.prizv := Q.FieldByName('prizv').AsString;
  vidpr_r.mobtel := Q.FieldByName('mobtel').AsString;
  vidpr_r.primitka := Q.FieldByName('primitka').AsString;
  vidpr_r.prodav := Q.FieldByName('prodav').AsString;
  vidpr_r.avto2 := Q.FieldByName('avto2').AsString;
  vidpr_r.nd := Q.FieldByName('nd').AsString;
  vidpr_r.prim2 := Q.FieldByName('prim2').AsString;
  vidpr_r.nomer_chek := Q.FieldByName('nomer_chek').AsString;

  vidpr_r.pidrozdil := Q.FieldByName('pidrozdil').AsString;
  vidpr_r.zapch := Q.FieldByName('zapch').AsString;
  vidpr_r.post := Q.FieldByName('post').AsString;
  vidpr_r.viddil := Q.FieldByName('viddil').AsString;
  vidpr_r.adres := Q.FieldByName('adres').AsString;
  vidpr_r.name_misce_zberigannya := Q.FieldByName('name_misce_zberigannya').AsString;
  vidpr_r.zayavka := Q.FieldByName('zayavka').AsString;
  vidpr_r.primitka_poshta := Q.FieldByName('primitka_poshta').AsString;

  vidpr_r.primitka_zb := Q.FieldByName('primitka_zb').AsString;
  vidpr_r.data_pog_povern := Q.FieldByName('data_pog_povern').AsString;
  vidpr_r.resume_vozrat := Q.FieldByName('resume_vozrat').AsString;
  vidpr_r.primitka_pakuvalnika := Q.FieldByName('primitka_pakuvalnika').AsString;
  vidpr_r.rayon := Q.FieldByName('rayon').AsString;
  vidpr_r.vidpr := Q.FieldByName('vidpr').AsString;

  vidpr_r.bud := Q.FieldByName('bud').AsString;
  vidpr_r.kv := Q.FieldByName('kv').AsString;
  vidpr_r.status_poshta := Q.FieldByName('status_poshta').AsString;
  vidpr_r.refnd := Q.FieldByName('refnd').AsString;
  vidpr_r.SettlementTypeDescription := Q.FieldByName('SettlementTypeDescription').AsString;
end;

 procedure TClVidpravka.SetVidpravkaParams;
begin
  // Integer
  Q.ParamByName('Id').AsInteger := vidpr_r.Id;
  Q.ParamByName('avto').AsString := vidpr_r.avto;
  Q.ParamByName('p_del').AsInteger := vidpr_r.p_del;
  Q.ParamByName('vidterm').AsInteger := vidpr_r.vidterm;
  Q.ParamByName('id_user_v').AsInteger := vidpr_r.id_user_v;
  Q.ParamByName('id_user_ed').AsInteger := vidpr_r.id_user_ed;
  Q.ParamByName('id_pidrozdil').AsInteger := vidpr_r.id_pidrozdil;
  Q.ParamByName('zabr').AsInteger := vidpr_r.zabr;
  Q.ParamByName('pomis').AsInteger := vidpr_r.pomis;
  Q.ParamByName('proved').AsInteger := vidpr_r.proved;

  Q.ParamByName('povern').AsInteger := vidpr_r.povern;
  Q.ParamByName('zibr').AsInteger := vidpr_r.zibr;
  Q.ParamByName('id_user_zibr').AsInteger := vidpr_r.id_user_zibr;
  Q.ParamByName('zamina').AsInteger := vidpr_r.zamina;
  Q.ParamByName('pidtv_zamin').AsInteger := vidpr_r.pidtv_zamin;
  Q.ParamByName('pidtv_borg').AsInteger := vidpr_r.pidtv_borg;
  Q.ParamByName('id_user_pidtv_povern').AsInteger := vidpr_r.id_user_pidtv_povern;
  Q.ParamByName('dosilka').AsInteger := vidpr_r.dosilka;
  Q.ParamByName('stan_povern').AsInteger := vidpr_r.stan_povern;
  Q.ParamByName('nalojka').AsInteger := vidpr_r.nalojka;

  Q.ParamByName('pidtv_nalojki').AsInteger := vidpr_r.pidtv_nalojki;
  Q.ParamByName('spis').AsInteger := vidpr_r.spis;
  Q.ParamByName('id_user_spis').AsInteger := vidpr_r.id_user_spis;
  Q.ParamByName('kartka').AsString := vidpr_r.kartka;
  Q.ParamByName('k_n').AsInteger := vidpr_r.k_n;
  Q.ParamByName('k_n2').AsString := vidpr_r.k_n2;
  Q.ParamByName('kuryer').AsInteger := vidpr_r.kuryer;
  Q.ParamByName('vid_povern').AsInteger := vidpr_r.vid_povern;
  Q.ParamByName('id_misce_zberigannya').AsInteger := vidpr_r.id_misce_zberigannya;
  Q.ParamByName('pr_znijki').AsString := vidpr_r.pr_znijki;

  Q.ParamByName('kil_pr').AsInteger := vidpr_r.kil_pr;
  Q.ParamByName('zabrano_p').AsInteger := vidpr_r.zabrano_p;
  Q.ParamByName('pr_zayavki').AsInteger := vidpr_r.pr_zayavki;
  Q.ParamByName('aktual_z').AsInteger := vidpr_r.aktual_z;
  Q.ParamByName('user_zibr').AsString := vidpr_r.user_zibr;
  Q.ParamByName('perekup').AsInteger := vidpr_r.perekup;
  Q.ParamByName('zn_kom').AsInteger := vidpr_r.zn_kom;
  Q.ParamByName('util').AsInteger := vidpr_r.util;

  Q.ParamByName('f_er').AsInteger := vidpr_r.f_er;
  Q.ParamByName('resume_povern').AsString := vidpr_r.resume_povern;
  Q.ParamByName('pidtv_povern_ker').AsInteger := vidpr_r.pidtv_povern_ker;
  Q.ParamByName('arhiv').AsInteger := vidpr_r.arhiv;
  Q.ParamByName('avto_skald').AsInteger := vidpr_r.avto_skald;
  Q.ParamByName('id_user_vidpravki').AsInteger := vidpr_r.id_user_vidpravki;
  Q.ParamByName('id_kontr').AsInteger := vidpr_r.id_kontr;
  Q.ParamByName('kil_form_order').AsInteger := vidpr_r.kil_form_order;
  Q.ParamByName('pr_new_mash').AsInteger := vidpr_r.pr_new_mash;
  Q.ParamByName('id_pidpriemec').AsInteger := vidpr_r.id_pidpriemec;
  Q.ParamByName('mis').AsInteger := vidpr_r.mis;

  Q.ParamByName('tijden').AsInteger := vidpr_r.tijden;
  Q.ParamByName('pr_ed').AsInteger := vidpr_r.pr_ed;
  Q.ParamByName('postiyniy').AsInteger := vidpr_r.postiyniy;
  Q.ParamByName('druk_povern').AsInteger := vidpr_r.druk_povern;
  Q.ParamByName('druk_chek').AsInteger := vidpr_r.druk_chek;
  Q.ParamByName('k_t_misc').AsInteger := vidpr_r.k_t_misc;
  Q.ParamByName('vmist_poshta').AsInteger := vidpr_r.vmist_poshta;
  Q.ParamByName('yur_osoba').AsInteger := vidpr_r.yur_osoba;
  Q.ParamByName('id_povern').AsInteger := vidpr_r.id_povern;
  Q.ParamByName('vipl').AsInteger := vidpr_r.vipl;
  Q.ParamByName('form_poshta').AsInteger := vidpr_r.form_poshta;
  Q.ParamByName('sklad').AsInteger := vidpr_r.sklad;
  Q.ParamByName('vidpravka').AsInteger := vidpr_r.vidpravka;
  Q.ParamByName('man').AsInteger := vidpr_r.man;

  // Double
  Q.ParamByName('summa').AsFloat := vidpr_r.summa;
  Q.ParamByName('zavd').AsFloat := vidpr_r.zavd;
  Q.ParamByName('borg').AsFloat := vidpr_r.borg;
  Q.ParamByName('znijka').AsFloat := vidpr_r.znijka;
  Q.ParamByName('sum_povern').AsFloat := vidpr_r.sum_povern;
  Q.ParamByName('k_t').AsFloat := vidpr_r.k_t;
  Q.ParamByName('dolar').AsFloat := vidpr_r.dolar;
  Q.ParamByName('dano_borg').AsFloat := vidpr_r.dano_borg;
  Q.ParamByName('summa_doc').AsFloat := vidpr_r.summa_doc;
  Q.ParamByName('sum_doc_dolar').AsFloat := vidpr_r.sum_doc_dolar;
  Q.ParamByName('pidtv_dlya_oplati').AsFloat := vidpr_r.pidtv_dlya_oplati;

  // Date
  Q.ParamByName('data').AsDate := vidpr_r.data;
  Q.ParamByName('data_v').AsDate := vidpr_r.data_v;
  Q.ParamByName('data_znijki').AsDate := vidpr_r.data_znijki;
  Q.ParamByName('data_ed').AsDate := vidpr_r.data_ed;
  Q.ParamByName('data_pr').AsDate := vidpr_r.data_pr;
  Q.ParamByName('data_povern').AsDate := vidpr_r.data_povern;
  Q.ParamByName('data_v_p').AsDate := vidpr_r.data_v_p;
  Q.ParamByName('data_zayavki').AsDate := vidpr_r.data_zayavki;
  Q.ParamByName('data_vipl').AsDate := vidpr_r.data_vipl;
  Q.ParamByName('data_kuryer').AsDate := vidpr_r.data_kuryer;
  Q.ParamByName('data_util').AsDate := vidpr_r.data_util;
  Q.ParamByName('data_sklad').AsDate := vidpr_r.data_sklad;
  Q.ParamByName('date_zibr').AsDate := vidpr_r.date_zibr;
  Q.ParamByName('data_pidtv_povern').AsDate := vidpr_r.data_pidtv_povern;
  Q.ParamByName('data_naloj').AsDate := vidpr_r.data_naloj;
  Q.ParamByName('data_vidpravki').AsDate := vidpr_r.data_vidpravki;
  Q.ParamByName('data_spis').AsDate := vidpr_r.data_spis;
  Q.ParamByName('data_man').AsDate := vidpr_r.data_man;
  Q.ParamByName('data_form_order').AsDate := vidpr_r.data_form_order;
  Q.ParamByName('data_kom').AsDate := vidpr_r.data_kom;
  Q.ParamByName('data_zab').AsDate := vidpr_r.data_zab;

  Q.ParamByName('d_t_vidpravki').AsDateTime := vidpr_r.d_t_vidpravki;

  // Time
  Q.ParamByName('time_v').AsTime := vidpr_r.time_v;
  Q.ParamByName('time_ed').AsTime := vidpr_r.time_ed;
  Q.ParamByName('time_zibr').AsTime := vidpr_r.time_zibr;
  Q.ParamByName('time_pidtv_povern').AsTime := vidpr_r.time_pidtv_povern;
  Q.ParamByName('time_pr').AsTime := vidpr_r.time_pr;
  Q.ParamByName('time_spis').AsTime := vidpr_r.time_spis;

  // String
  Q.ParamByName('posta').AsString := vidpr_r.posta;
  Q.ParamByName('naspunkt').AsString := vidpr_r.naspunkt;
  Q.ParamByName('oblast').AsString := vidpr_r.oblast;
  Q.ParamByName('prizv').AsString := vidpr_r.prizv;
  Q.ParamByName('mobtel').AsString := vidpr_r.mobtel;
  Q.ParamByName('primitka').AsString := vidpr_r.primitka;
  Q.ParamByName('prodav').AsString := vidpr_r.prodav;
  Q.ParamByName('avto2').AsString := vidpr_r.avto2;
  Q.ParamByName('nd').AsString := vidpr_r.nd;
  Q.ParamByName('prim2').AsString := vidpr_r.prim2;
  Q.ParamByName('nomer_chek').AsString := vidpr_r.nomer_chek;

  Q.ParamByName('pidrozdil').AsString := vidpr_r.pidrozdil;
  Q.ParamByName('zapch').AsString := vidpr_r.zapch;
  Q.ParamByName('post').AsString := vidpr_r.post;
  Q.ParamByName('viddil').AsString := vidpr_r.viddil;
  Q.ParamByName('adres').AsString := vidpr_r.adres;
  Q.ParamByName('name_misce_zberigannya').AsString := vidpr_r.name_misce_zberigannya;
  Q.ParamByName('zayavka').AsString := vidpr_r.zayavka;
  Q.ParamByName('primitka_poshta').AsString := vidpr_r.primitka_poshta;

  Q.ParamByName('primitka_zb').AsString := vidpr_r.primitka_zb;
  Q.ParamByName('data_pog_povern').AsString := vidpr_r.data_pog_povern;
  Q.ParamByName('resume_vozrat').AsString := vidpr_r.resume_vozrat;
  Q.ParamByName('primitka_pakuvalnika').AsString := vidpr_r.primitka_pakuvalnika;
  Q.ParamByName('rayon').AsString := vidpr_r.rayon;
  Q.ParamByName('vidpr').AsString := vidpr_r.vidpr;

  Q.ParamByName('bud').AsString := vidpr_r.bud;
  Q.ParamByName('kv').AsString := vidpr_r.kv;
  Q.ParamByName('status_poshta').AsString := vidpr_r.status_poshta;
  Q.ParamByName('refnd').AsString := vidpr_r.refnd;
  Q.ParamByName('SettlementTypeDescription').AsString := vidpr_r.SettlementTypeDescription;
end;

procedure TclVidpravka.InsertVidpravka;
begin
  Q.SQL.Text :=
    'insert into vidpravki (' +
    'Id,avto,p_del,vidterm,id_user_v,id_user_ed,id_pidrozdil,zabr,pomis,proved,' +
    'povern,zibr,id_user_zibr,zamina,pidtv_zamin,pidtv_borg,id_user_pidtv_povern,dosilka,stan_povern,nalojka,' +
    'pidtv_nalojki,spis,id_user_spis,kartka,k_n,k_n2,kuryer,vid_povern,id_misce_zberigannya,pr_znijki,' +
    'kil_pr,zabrano_p,pr_zayavki,aktual_z,user_zibr,perekup,zn_kom,util,' +
    'f_er,resume_povern,pidtv_povern_ker,arhiv,avto_skald,id_user_vidpravki,id_kontr,kil_form_order,pr_new_mash,id_pidpriemec,mis,' +
    'tijden,pr_ed,postiyniy,druk_povern,druk_chek,k_t_misc,vmist_poshta,yur_osoba,id_povern,vipl,form_poshta,sklad,vidpravka,man,' +
    'summa,zavd,borg,znijka,sum_povern,k_t,dolar,dano_borg,summa_doc,sum_doc_dolar,pidtv_dlya_oplati,' +
    'data,data_v,data_znijki,data_ed,data_pr,data_povern,data_v_p,data_zayavki,data_vipl,data_kuryer,data_util,data_sklad,' +
    'date_zibr,data_pidtv_povern,data_naloj,data_vidpravki,data_spis,data_man,data_form_order,data_kom,data_zab,d_t_vidpravki,' +
    'time_v,time_ed,time_zibr,time_pidtv_povern,time_pr,time_spis,' +
    'posta,naspunkt,oblast,prizv,mobtel,primitka,prodav,avto2,nd,prim2,nomer_chek,' +
    'pidrozdil,zapch,post,viddil,adres,name_misce_zberigannya,zayavka,primitka_poshta,' +
    'primitka_zb,data_pog_povern,resume_vozrat,primitka_pakuvalnika,rayon,vidpr,' +
    'bud,kv,status_poshta,refnd,SettlementTypeDescription' +
    ') values (' +
    ':Id,:avto,:p_del,:vidterm,:id_user_v,:id_user_ed,:id_pidrozdil,:zabr,:pomis,:proved,' +
    ':povern,:zibr,:id_user_zibr,:zamina,:pidtv_zamin,:pidtv_borg,:id_user_pidtv_povern,:dosilka,:stan_povern,:nalojka,' +
    ':pidtv_nalojki,:spis,:id_user_spis,:kartka,:k_n,:k_n2,:kuryer,:vid_povern,:id_misce_zberigannya,:pr_znijki,' +
    ':kil_pr,:zabrano_p,:pr_zayavki,:aktual_z,:user_zibr,:perekup,:zn_kom,:util,' +
    ':f_er,:resume_povern,:pidtv_povern_ker,:arhiv,:avto_skald,:id_user_vidpravki,:id_kontr,:kil_form_order,:pr_new_mash,:id_pidpriemec,:mis,' +
    ':tijden,:pr_ed,:postiyniy,:druk_povern,:druk_chek,:k_t_misc,:vmist_poshta,:yur_osoba,:id_povern,:vipl,:form_poshta,:sklad,:vidpravka,:man,' +
    ':summa,:zavd,:borg,:znijka,:sum_povern,:k_t,:dolar,:dano_borg,:summa_doc,:sum_doc_dolar,:pidtv_dlya_oplati,' +
    ':data,:data_v,:data_znijki,:data_ed,:data_pr,:data_povern,:data_v_p,:data_zayavki,:data_vipl,:data_kuryer,:data_util,:data_sklad,' +
    ':date_zibr,:data_pidtv_povern,:data_naloj,:data_vidpravki,:data_spis,:data_man,:data_form_order,:data_kom,:data_zab,:d_t_vidpravki,' +
    ':time_v,:time_ed,:time_zibr,:time_pidtv_povern,:time_pr,:time_spis,' +
    ':posta,:naspunkt,:oblast,:prizv,:mobtel,:primitka,:prodav,:avto2,:nd,:prim2,:nomer_chek,' +
    ':pidrozdil,:zapch,:post,:viddil,:adres,:name_misce_zberigannya,:zayavka,:primitka_poshta,' +
    ':primitka_zb,:data_pog_povern,:resume_vozrat,:primitka_pakuvalnika,:rayon,:vidpr,' +
    ':bud,:kv,:status_poshta,:refnd,:SettlementTypeDescription' +
    ')';

  SetVidpravkaParams;
  Q.Execute;
  id_vidpr:=q.InsertId;
end;

procedure TClVidpravka.UpdateVidpravka;
begin
  Q.SQL.Text :=
    'update vidpravki set ' +

    'avto=:avto,p_del=:p_del,vidterm=:vidterm,id_user_v=:id_user_v,' +
    'id_user_ed=:id_user_ed,id_pidrozdil=:id_pidrozdil,zabr=:zabr,pomis=:pomis,proved=:proved,' +

    'povern=:povern,zibr=:zibr,id_user_zibr=:id_user_zibr,zamina=:zamina,pidtv_zamin=:pidtv_zamin,' +
    'pidtv_borg=:pidtv_borg,id_user_pidtv_povern=:id_user_pidtv_povern,dosilka=:dosilka,stan_povern=:stan_povern,nalojka=:nalojka,' +

    'pidtv_nalojki=:pidtv_nalojki,spis=:spis,id_user_spis=:id_user_spis,kartka=:kartka,k_n=:k_n,' +
    'k_n2=:k_n2,kuryer=:kuryer,vid_povern=:vid_povern,id_misce_zberigannya=:id_misce_zberigannya,pr_znijki=:pr_znijki,' +

    'kil_pr=:kil_pr,zabrano_p=:zabrano_p,pr_zayavki=:pr_zayavki,' +
    'aktual_z=:aktual_z,user_zibr=:user_zibr,perekup=:perekup,zn_kom=:zn_kom,util=:util,' +

    'f_er=:f_er,resume_povern=:resume_povern,pidtv_povern_ker=:pidtv_povern_ker,arhiv=:arhiv,avto_skald=:avto_skald,' +
    'id_user_vidpravki=:id_user_vidpravki,id_kontr=:id_kontr,kil_form_order=:kil_form_order,pr_new_mash=:pr_new_mash,' +
    'id_pidpriemec=:id_pidpriemec,mis=:mis,' +

    'tijden=:tijden,pr_ed=:pr_ed,postiyniy=:postiyniy,druk_povern=:druk_povern,druk_chek=:druk_chek,' +
    'k_t_misc=:k_t_misc,vmist_poshta=:vmist_poshta,yur_osoba=:yur_osoba,id_povern=:id_povern,vipl=:vipl,' +
    'form_poshta=:form_poshta,sklad=:sklad,vidpravka=:vidpravka,man=:man,' +

    'summa=:summa,zavd=:zavd,borg=:borg,znijka=:znijka,sum_povern=:sum_povern,k_t=:k_t,' +
    'dolar=:dolar,dano_borg=:dano_borg,summa_doc=:summa_doc,sum_doc_dolar=:sum_doc_dolar,pidtv_dlya_oplati=:pidtv_dlya_oplati,' +

    'data=:data,data_v=:data_v,data_znijki=:data_znijki,data_ed=:data_ed,data_pr=:data_pr,' +
    'data_povern=:data_povern,data_v_p=:data_v_p,data_zayavki=:data_zayavki,data_vipl=:data_vipl,' +
    'data_kuryer=:data_kuryer,data_util=:data_util,data_sklad=:data_sklad,' +
    'date_zibr=:date_zibr,data_pidtv_povern=:data_pidtv_povern,data_naloj=:data_naloj,' +
    'data_vidpravki=:data_vidpravki,data_spis=:data_spis,data_man=:data_man,data_form_order=:data_form_order,' +
    'data_kom=:data_kom,data_zab=:data_zab,d_t_vidpravki=:d_t_vidpravki,' +

    'time_v=:time_v,time_ed=:time_ed,time_zibr=:time_zibr,time_pidtv_povern=:time_pidtv_povern,' +
    'time_pr=:time_pr,time_spis=:time_spis,' +

    'posta=:posta,naspunkt=:naspunkt,oblast=:oblast,prizv=:prizv,mobtel=:mobtel,' +
    'primitka=:primitka,prodav=:prodav,avto2=:avto2,nd=:nd,prim2=:prim2,nomer_chek=:nomer_chek,' +

    'pidrozdil=:pidrozdil,zapch=:zapch,post=:post,viddil=:viddil,adres=:adres,' +
    'name_misce_zberigannya=:name_misce_zberigannya,zayavka=:zayavka,primitka_poshta=:primitka_poshta,' +

    'primitka_zb=:primitka_zb,data_pog_povern=:data_pog_povern,resume_vozrat=:resume_vozrat,' +
    'primitka_pakuvalnika=:primitka_pakuvalnika,rayon=:rayon,vidpr=:vidpr,' +

    'bud=:bud,kv=:kv,status_poshta=:status_poshta,refnd=:refnd,' +
    'SettlementTypeDescription=:SettlementTypeDescription ' +

    'where Id=:Id';

  SetVidpravkaParams;
  Q.Execute;
end;

end.
