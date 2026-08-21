inherited fmruh_koshtiv: Tfmruh_koshtiv
  Caption = #1056#1091#1093' '#1082#1086#1096#1090#1110#1074
  ClientHeight = 617
  ClientWidth = 1108
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1124
  ExplicitHeight = 681
  TextHeight = 15
  inherited PC: TPageControl
    Top = 129
    Width = 1108
    Height = 398
    ExplicitTop = 129
    ExplicitWidth = 1106
    ExplicitHeight = 390
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 1100
      ExplicitHeight = 368
    end
  end
  inherited ToolBar1: TToolBar
    Width = 1108
    ExplicitWidth = 1106
    object ToolButton4: TToolButton
      Left = 115
      Top = 0
      Caption = 'ToolButton4'
      ImageIndex = 3
    end
    object ToolButton5: TToolButton
      Left = 138
      Top = 0
      Caption = 'ToolButton5'
      ImageIndex = 4
    end
  end
  inherited Panel1: TPanel
    Width = 1108
    Height = 100
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1106
    ExplicitHeight = 100
    object DBText1: TDBText
      Left = 5
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'p_f'
      DataSource = DataSource1
    end
    object DBText2: TDBText
      Left = 132
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'vid_ruhu'
      DataSource = DataSource1
    end
    object DBText3: TDBText
      Left = 323
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'pidpriemstva'
      DataSource = DataSource1
    end
    object DBText4: TDBText
      Left = 520
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'pidrozdili'
      DataSource = DataSource1
    end
    object DBText5: TDBText
      Left = 760
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'data'
      DataSource = DataSource1
    end
    object DBText6: TDBText
      Left = 900
      Top = 2
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'banki'
      DataSource = DataSource1
    end
    object DBText7: TDBText
      Left = 4
      Top = 25
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'platnik_oderjuvach'
      DataSource = DataSource1
    end
    object DBText8: TDBText
      Left = 256
      Top = 25
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'statti'
      DataSource = DataSource1
    end
    object DBText9: TDBText
      Left = 650
      Top = 27
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'priznach_plat'
      DataSource = DataSource1
    end
    object DBText10: TDBText
      Left = 84
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'misyac'
      DataSource = DataSource1
    end
    object DBText11: TDBText
      Left = 1
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'tijden'
      DataSource = DataSource1
    end
    object DBText12: TDBText
      Left = 184
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'vpliv'
      DataSource = DataSource1
    end
    object DBText13: TDBText
      Left = 255
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'prior'
      DataSource = DataSource1
    end
    object DBText14: TDBText
      Left = 384
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'summa'
      DataSource = DataSource1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object DBText15: TDBText
      Left = 480
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'summa_dolar'
      DataSource = DataSource1
    end
    object DBText16: TDBText
      Left = 672
      Top = 50
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'zalishok'
      DataSource = DataSource1
    end
    object Залишок: TLabel
      Left = 568
      Top = 50
      Width = 51
      Height = 15
      Caption = #1047#1072#1083#1080#1096#1086#1082
    end
    object Label1: TLabel
      Left = 449
      Top = 50
      Width = 6
      Height = 15
      Caption = '$'
    end
  end
  inherited Panel2: TPanel
    Top = 527
    Width = 1108
    Height = 90
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 519
    ExplicitWidth = 1106
    ExplicitHeight = 90
    inherited StatusBar1: TStatusBar
      Top = 70
      Width = 1106
      ExplicitTop = 70
      ExplicitWidth = 1104
    end
  end
  inherited Panel3: TPanel
    Top = 129
    Width = 1108
    Height = 398
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 129
    ExplicitWidth = 1106
    ExplicitHeight = 390
    inherited Panel4: TPanel
      Height = 396
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 388
    end
    inherited Panel5: TPanel
      Width = 1105
      Height = 396
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1103
      ExplicitHeight = 388
      inherited PgC: TPageControl
        Width = 1103
        Height = 394
        ExplicitWidth = 1101
        ExplicitHeight = 386
        inherited TabSheet2: TTabSheet
          ExplicitWidth = 1095
          ExplicitHeight = 364
          inherited DBGrid1: TMyDBGrid
            Width = 1095
            Height = 364
            StyleName = 'Windows'
            Columns = <
              item
                Expanded = False
                FieldName = 'check'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vid_ruhu'
                Title.Caption = #1042#1080#1076' '#1088#1091#1093#1091
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Id'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data'
                Title.Caption = #1044#1072#1090#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'forma'
                Title.Caption = #1060#1086#1088#1084#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'banki'
                Title.Caption = #1041#1072#1085#1082
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 150
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'pidrozdili'
                Title.Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'statti'
                Title.Caption = #1057#1090#1072#1090#1090#1103
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'platnik_oderjuvach'
                Title.Caption = #1055#1083#1072#1090#1085#1080#1082'/'#1054#1076#1077#1088#1078#1091#1074#1072#1095
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'priznach_plat'
                Title.Caption = #1055#1088#1080#1079#1085#1072#1095#1077#1085#1085#1103' '#1087#1083#1072#1090#1077#1078#1091
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vidpovidal'
                Title.Caption = #1042#1110#1076#1087#1086#1074#1110#1076#1072#1083#1100#1085#1080#1081
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa'
                Title.Caption = #1057#1091#1084#1072' '#1075#1088#1085'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa_dolar'
                Title.Caption = #1057#1091#1084#1072' $'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'grupa'
                Title.Caption = #1043#1088#1091#1087#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'pidpriemstva'
                Title.Caption = #1055#1110#1076#1087#1088#1080#1108#1084#1089#1090#1074#1086
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'misyac'
                Title.Caption = #1052#1110#1089#1103#1094#1100
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'tijden'
                Title.Caption = #1058#1080#1078#1076#1077#1085#1100
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'kontragent'
                Title.Caption = #1050#1086#1085#1090#1088#1072#1075#1077#1085#1090
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'zalishok'
                Title.Caption = #1047#1072#1083#1080#1096#1086#1082
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vpliv'
                Title.Caption = #1042#1087#1083#1080#1074
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end>
          end
        end
      end
    end
  end
  inherited ActionList1: TActionList
    Left = 424
    Top = 344
  end
  inherited ImageList1: TImageList
    Left = 216
    Top = 304
  end
  inherited PopupMenu1: TPopupMenu
    Top = 334
  end
  inherited MainMenu1: TMainMenu
    Left = 56
    Top = 69
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      
        'select a.*,b.nazva as p_f,c.nazva as vid_ruhu,d.nazva as pidrozd' +
        'ili,e.nazva as pidpriemstva,'
      
        'f.nazva as platnik_oderjuvach,g.nazva as statti,g.vpliv,g.prior,' +
        'g.id_tab,i.nazva as priznach_plat,q.nazva as banki,'
      'l.nazva as grupa,n.nazva as vidpovidal,h.nazva as kontragent '
      
        'from plan_fakt b,vid_ruhu c,pidrozdili d,pidpriemstva e,platnik_' +
        'oderjuvach f,statti g, priznach_plat i,banki q,'
      'spr_ruh_grosh3 l, vidpovidal n,ruh_koshtiv a '
      'left join kontragenti h on a.id_kontr=h.id'
      
        'where a.p_del=0 and b.p_del=0 and c.p_del=0 and d.p_del=0 and e.' +
        'p_del=0 and f.p_del=0 and g.p_del=0 and '
      'i.p_del=0 and n.p_del=0 and '
      
        'a.id_plan_fakt=b.id and a.id_vid_ruhu=c.id and a.id_pidrozdili=d' +
        '.id '
      
        'and a.id_p_vo=e.id and a.id_platnik_oderjuvach=f.id and a.id_sta' +
        'tti=g.id and '
      
        'a.id_priznach_plat=i.id and a.id_banki=q.id and g.id_level3=l.id' +
        ' and n.id=a.id_vidpovidal and a.id=1')
    object Query1Id: TLongWordField [0]
      FieldName = 'Id'
    end
    object Query1id_plan_fakt: TShortintField [1]
      FieldName = 'id_plan_fakt'
    end
    object Query1id_vid_ruhu: TShortintField [2]
      FieldName = 'id_vid_ruhu'
    end
    object Query1forma: TShortintField [3]
      FieldName = 'forma'
    end
    object Query1id_pidrozdili: TShortintField [4]
      FieldName = 'id_pidrozdili'
    end
    object Query1id_p_vo: TShortintField [5]
      FieldName = 'id_p_vo'
    end
    object Query1id_platnik_oderjuvach: TIntegerField [6]
      FieldName = 'id_platnik_oderjuvach'
    end
    object Query1id_statti: TIntegerField [7]
      FieldName = 'id_statti'
    end
    object Query1id_priznach_plat: TIntegerField [8]
      FieldName = 'id_priznach_plat'
    end
    object Query1summa: TFloatField [9]
      FieldName = 'summa'
    end
    object Query1tijden: TStringField [10]
      FieldName = 'tijden'
      Size = 10
    end
    object Query1misyac: TStringField [11]
      FieldName = 'misyac'
      Size = 10
    end
    object Query1data: TDateField [12]
      FieldName = 'data'
    end
    object Query1p_del: TShortintField [13]
      FieldName = 'p_del'
    end
    object Query1id_banki: TSmallintField [14]
      FieldName = 'id_banki'
    end
    object Query1flag: TShortintField [15]
      FieldName = 'flag'
    end
    object Query1id_user_vn: TShortintField [16]
      FieldName = 'id_user_vn'
    end
    object Query1data_vn: TDateField [17]
      FieldName = 'data_vn'
    end
    object Query1data_zm: TDateField [18]
      FieldName = 'data_zm'
    end
    object Query1id_user_zm: TShortintField [19]
      FieldName = 'id_user_zm'
    end
    object Query1time_vn: TTimeField [20]
      FieldName = 'time_vn'
    end
    object Query1time_zm: TTimeField [21]
      FieldName = 'time_zm'
    end
    object Query1id_vidpovidal: TSmallintField [22]
      FieldName = 'id_vidpovidal'
    end
    object Query1zalishok: TFloatField [23]
      FieldName = 'zalishok'
    end
    object Query1summa_dolar: TFloatField [24]
      FieldName = 'summa_dolar'
    end
    object Query1id_kontr: TIntegerField [25]
      FieldName = 'id_kontr'
    end
    object Query1id_rahunok: TSmallintField [26]
      FieldName = 'id_rahunok'
    end
    object Query1rahunok: TStringField [27]
      FieldName = 'rahunok'
      Size = 10
    end
    object Query1id_rahunok_r: TSmallintField [28]
      FieldName = 'id_rahunok_r'
    end
    object Query1rahunok_r: TStringField [29]
      FieldName = 'rahunok_r'
      Size = 10
    end
    object Query1id_obyedn: TIntegerField [30]
      FieldName = 'id_obyedn'
    end
    object Query1p_f: TStringField [31]
      FieldName = 'p_f'
      Size = 5
    end
    object Query1vid_ruhu: TStringField [32]
      FieldName = 'vid_ruhu'
    end
    object Query1pidrozdili: TStringField [33]
      FieldName = 'pidrozdili'
      Size = 40
    end
    object Query1pidpriemstva: TStringField [34]
      FieldName = 'pidpriemstva'
      Size = 30
    end
    object Query1platnik_oderjuvach: TStringField [35]
      FieldName = 'platnik_oderjuvach'
      Size = 200
    end
    object Query1statti: TStringField [36]
      FieldName = 'statti'
      Size = 80
    end
    object Query1vpliv: TStringField [37]
      FieldName = 'vpliv'
      Size = 10
    end
    object Query1prior: TStringField [38]
      FieldName = 'prior'
      Size = 5
    end
    object Query1id_tab: TShortintField [39]
      FieldName = 'id_tab'
    end
    object Query1priznach_plat: TStringField [40]
      FieldName = 'priznach_plat'
      Size = 255
    end
    object Query1banki: TStringField [41]
      FieldName = 'banki'
      Size = 100
    end
    object Query1grupa: TStringField [42]
      FieldName = 'grupa'
      Size = 60
    end
    object Query1vidpovidal: TStringField [43]
      FieldName = 'vidpovidal'
      Size = 60
    end
    object Query1kontragent: TStringField [44]
      FieldName = 'kontragent'
      Size = 80
    end
  end
end
