object fmv_module_fields_caption: Tfmv_module_fields_caption
  Left = 0
  Top = 0
  AutoSize = True
  Caption = #1042#1074#1077#1076#1077#1085#1085#1103' '#1079#1072#1075#1086#1083#1086#1074#1082#1091
  ClientHeight = 228
  ClientWidth = 513
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 194
    Top = 1
    Width = 53
    Height = 23
    Caption = 'Label1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 195
    Top = 38
    Width = 53
    Height = 23
    Caption = 'Label2'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ComboBox1: TComboBox
    Left = 0
    Top = 0
    Width = 145
    Height = 23
    TabOrder = 0
    Items.Strings = (
      'UK'
      'RU'
      'Ger'
      'EN')
  end
  object Edit1: TEdit
    Left = 0
    Top = 158
    Width = 513
    Height = 23
    TabOrder = 1
  end
  object Button1: TButton
    Left = 153
    Top = 203
    Width = 75
    Height = 25
    Caption = 'Ok'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 296
    Top = 203
    Width = 75
    Height = 25
    Caption = #1042#1080#1093#1110#1076
    TabOrder = 3
    OnClick = Button2Click
  end
  object ComboBox2: TComboBox
    Left = 194
    Top = 80
    Width = 145
    Height = 23
    TabOrder = 4
    Items.Strings = (
      'ftInteger'
      'ftString'
      'ftFloat'
      'ftDate')
  end
  object RG: TRadioGroup
    Left = 3
    Top = 29
    Width = 185
    Height = 105
    Items.Strings = (
      'fkCalculated'
      'fkLookup'
      'fkData')
    TabOrder = 5
  end
end
