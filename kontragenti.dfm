inherited fmkontragenti: Tfmkontragenti
  Caption = 'fmkontragenti'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel2: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel3: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited Panel4: TPanel
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited Panel5: TPanel
      StyleElements = [seFont, seClient, seBorder]
      inherited DBGrid1: TMyDBGrid
        Columns = <
          item
            Expanded = False
            FieldName = 'check'
            Title.Color = clBlack
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clBlack
            Title.Font.Height = -12
            Title.Font.Name = 'Segoe UI'
            Title.Font.Style = []
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'korotkanazva'
            Title.Caption = #1050#1086#1088#1086#1090#1082#1072' '#1085#1072#1079#1074#1072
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
            FieldName = 'telephone1'
            Title.Caption = #1058#1077#1083#1077#1092#1086#1085
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'adres1'
            Title.Caption = #1040#1076#1088#1077#1089#1072
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ipn'
            Title.Caption = #1030#1055#1053
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'edrpou'
            Title.Caption = #1028#1056#1044#1055#1054#1059
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'svidotstvo'
            Title.Caption = #1057#1074#1110#1076#1086#1094#1090#1074#1086
            Visible = True
          end>
      end
    end
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      'select * from kontragenti where id=1')
    object Query1id: TLongWordField
      FieldName = 'id'
    end
    object Query1nazva: TStringField
      FieldName = 'nazva'
      Size = 80
    end
    object Query1ipn: TStringField
      FieldName = 'ipn'
      Size = 12
    end
    object Query1osoba: TStringField
      FieldName = 'osoba'
      Size = 60
    end
    object Query1edrpou: TStringField
      FieldName = 'edrpou'
      Size = 12
    end
    object Query1pl_pdv: TByteField
      FieldName = 'pl_pdv'
    end
    object Query1data_vn: TStringField
      FieldName = 'data_vn'
      Size = 10
    end
    object Query1data_redag: TStringField
      FieldName = 'data_redag'
      Size = 10
    end
    object Query1adres1: TStringField
      FieldName = 'adres1'
      Size = 80
    end
    object Query1adres2: TStringField
      FieldName = 'adres2'
      Size = 80
    end
    object Query1svidotstvo: TStringField
      FieldName = 'svidotstvo'
      Size = 25
    end
    object Query1telephone1: TStringField
      FieldName = 'telephone1'
      Size = 30
    end
    object Query1telephone2: TStringField
      FieldName = 'telephone2'
      Size = 30
    end
    object Query1p_del: TByteField
      FieldName = 'p_del'
    end
    object Query1korotkanazva: TStringField
      FieldName = 'korotkanazva'
      Size = 10
    end
    object Query1lich_elektro: TByteField
      FieldName = 'lich_elektro'
    end
    object Query1lich_voda: TByteField
      FieldName = 'lich_voda'
    end
    object Query1active: TStringField
      FieldName = 'active'
      FixedChar = True
      Size = 1
    end
    object Query1direktor: TStringField
      FieldName = 'direktor'
      Size = 40
    end
    object Query1buhgalter: TStringField
      FieldName = 'buhgalter'
      Size = 40
    end
    object Query1diyalnist: TStringField
      FieldName = 'diyalnist'
      Size = 60
    end
    object Query1bank: TStringField
      FieldName = 'bank'
      Size = 40
    end
    object Query1pasport: TStringField
      FieldName = 'pasport'
      Size = 12
    end
    object Query1vidano: TStringField
      FieldName = 'vidano'
      Size = 100
    end
    object Query1rahunok: TStringField
      FieldName = 'rahunok'
      Size = 30
    end
    object Query1MFO: TStringField
      FieldName = 'MFO'
      Size = 6
    end
    object Query1kod_1c: TStringField
      FieldName = 'kod_1c'
      Size = 6
    end
    object Query1kod_1c_f: TStringField
      FieldName = 'kod_1c_f'
      Size = 6
    end
    object Query1mag: TStringField
      FieldName = 'mag'
      Size = 30
    end
    object Query1kod_1c_u: TStringField
      FieldName = 'kod_1c_u'
      Size = 6
    end
    object Query1flag_f: TShortintField
      FieldName = 'flag_f'
    end
    object Query1date_v: TDateField
      FieldName = 'date_v'
    end
    object Query1chas_v: TTimeField
      FieldName = 'chas_v'
    end
    object Query1date_zm: TDateField
      FieldName = 'date_zm'
    end
    object Query1chas_zm: TTimeField
      FieldName = 'chas_zm'
    end
    object Query1id_grupa: TShortintField
      FieldName = 'id_grupa'
    end
    object Query1yur_osoba: TShortintField
      FieldName = 'yur_osoba'
    end
    object Query1vlasna: TShortintField
      FieldName = 'vlasna'
    end
    object Query1id_platnik: TSmallintField
      FieldName = 'id_platnik'
    end
    object Query1id_kontr: TSmallintField
      FieldName = 'id_kontr'
    end
    object Query1mobtel: TStringField
      FieldName = 'mobtel'
      Size = 15
    end
    object Query1priz: TStringField
      FieldName = 'priz'
      Size = 100
    end
    object Query1nasp: TStringField
      FieldName = 'nasp'
      Size = 100
    end
    object Query1obl: TStringField
      FieldName = 'obl'
      Size = 255
    end
    object Query1mt: TFloatField
      FieldName = 'mt'
    end
    object Query1black: TShortintField
      FieldName = 'black'
    end
    object Query1prim: TStringField
      FieldName = 'prim'
      Size = 150
    end
    object Query1rayon: TStringField
      FieldName = 'rayon'
      Size = 50
    end
    object Query1postiyniy: TShortintField
      FieldName = 'postiyniy'
    end
    object Query1iban: TStringField
      FieldName = 'iban'
      Size = 30
    end
    object Query1FirstName: TStringField
      FieldName = 'FirstName'
      Size = 36
    end
    object Query1MiddleName: TStringField
      FieldName = 'MiddleName'
      Size = 36
    end
    object Query1LastName: TStringField
      FieldName = 'LastName'
      Size = 36
    end
    object Query1privat: TShortintField
      FieldName = 'privat'
    end
    object Query1ref: TStringField
      FieldName = 'ref'
      Size = 36
    end
  end
end
