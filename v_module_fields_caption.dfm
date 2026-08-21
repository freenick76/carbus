object fmv_module_fields_caption: Tfmv_module_fields_caption
  Left = 0
  Top = 0
  AutoSize = True
  Caption = #1042#1074#1077#1076#1077#1085#1085#1103' '#1079#1072#1075#1086#1083#1086#1074#1082#1091
  ClientHeight = 121
  ClientWidth = 513
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object Label1: TLabel
    Left = 194
    Top = 1
    Width = 34
    Height = 15
    Caption = 'Label1'
  end
  object Label2: TLabel
    Left = 194
    Top = 27
    Width = 34
    Height = 15
    Caption = 'Label2'
  end
  object ComboBox1: TComboBox
    Left = 0
    Top = 0
    Width = 145
    Height = 23
    TabOrder = 0
    Text = 'ComboBox1'
    Items.Strings = (
      'UK'
      'RU'
      'Ger'
      'EN')
  end
  object Edit1: TEdit
    Left = 0
    Top = 48
    Width = 513
    Height = 23
    TabOrder = 1
    Text = 'Edit1'
  end
  object Button1: TButton
    Left = 153
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Ok'
    TabOrder = 2
  end
  object Button2: TButton
    Left = 296
    Top = 96
    Width = 75
    Height = 25
    Caption = #1042#1080#1093#1110#1076
    TabOrder = 3
    OnClick = Button2Click
  end
end
