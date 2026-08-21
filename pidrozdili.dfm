inherited fmpidrozdili: Tfmpidrozdili
  Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083#1080
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited PageControl1: TPageControl
    ExplicitWidth = 1085
    ExplicitHeight = 438
  end
  inherited ToolBar1: TToolBar
    ExplicitWidth = 1085
  end
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1085
  end
  inherited Panel2: TPanel
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 508
    ExplicitWidth = 1085
    inherited StatusBar1: TStatusBar
      ExplicitWidth = 1083
    end
  end
  inherited Panel3: TPanel
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1085
    ExplicitHeight = 438
    inherited DBGrid1: TMyDBGrid
      Columns = <
        item
          Expanded = False
          FieldName = 'check'
          Title.Color = clBlack
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Id'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nazva'
          Title.Caption = #1053#1072#1079#1074#1072
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'viddil'
          Title.Caption = #1042#1110#1076#1076#1110#1083
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'misce_zberigannya'
          Title.Caption = #1052#1110#1089#1094#1077' '#1079#1085#1072#1093#1086#1076#1078#1077#1085#1085#1103
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'pidpriemstvo'
          Title.Caption = #1055#1110#1076#1087#1088#1080#1108#1084#1089#1090#1074#1086
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'kerivnik'
          Title.Caption = #1050#1077#1088#1110#1074#1085#1080#1082
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nazva_zvit_mash'
          Title.Caption = #1053#1072#1079#1074#1072' '#1074' '#1079#1074#1110#1090#1110
          Visible = True
        end>
    end
   end
  inherited Query1: TMyQuery
    SQL.Strings = (
      
        'select a.*,b.nazva as viddil,c.nazva as misce_zberigannya,d.nazv' +
        'a as pidpriemstvo '
      'from pidrozdili a '
      'join viddili b on a.id_viddili=b.id '
      'join misce_zberigannya c on a.id_misce_zberigannya=c.id'
      'join pidpriemstva d on a.id_pidpriemstva=d.id'
      'where a.p_del=0 and b.p_del=0')
    object Query1Id: TShortintField
      FieldName = 'Id'
    end
    object Query1id_viddili: TSmallintField
      FieldName = 'id_viddili'
    end
    object Query1nazva: TStringField
      FieldName = 'nazva'
      Size = 40
    end
    object Query1p_del: TShortintField
      FieldName = 'p_del'
    end
    object Query1kerivnik: TStringField
      FieldName = 'kerivnik'
      Size = 30
    end
    object Query1prodaj: TShortintField
      FieldName = 'prodaj'
    end
    object Query1nazva_zvit_mash: TStringField
      FieldName = 'nazva_zvit_mash'
      Size = 50
    end
    object Query1id_misce_zberigannya: TShortintField
      FieldName = 'id_misce_zberigannya'
    end
    object Query1id_pidpriemstva: TShortintField
      FieldName = 'id_pidpriemstva'
    end
    object Query1viddil: TStringField
      FieldName = 'viddil'
      Size = 40
    end
    object Query1pidpriemstvo: TStringField
      FieldName = 'pidpriemstvo'
      Size = 30
    end
    object Query1misce_zberigannya: TStringField
      FieldName = 'misce_zberigannya'
      Size = 30
    end
  end
end
