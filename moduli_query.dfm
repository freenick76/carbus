object fmmoduli_query: Tfmmoduli_query
  Left = 0
  Top = 0
  Caption = #1047#1072#1087#1080#1090#1080' '#1076#1083#1103' '#1084#1086#1076#1091#1083#1110#1074
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object pan: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 233
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = -5
    object Label1: TLabel
      Left = 16
      Top = 5
      Width = 41
      Height = 23
      Caption = 'Code'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 16
      Top = 53
      Width = 44
      Height = 23
      Caption = 'name'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 100
      Width = 76
      Height = 23
      Caption = 'formclass'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 100
      Top = 5
      Width = 409
      Height = 23
      TabOrder = 0
      Text = 'Edit1'
    end
    object Edit2: TEdit
      Left = 100
      Top = 50
      Width = 409
      Height = 23
      TabOrder = 1
      Text = 'Edit1'
    end
    object Edit3: TEdit
      Left = 100
      Top = 103
      Width = 409
      Height = 23
      TabOrder = 2
      Text = 'Edit1'
    end
    object CheckBox1: TCheckBox
      Left = 16
      Top = 168
      Width = 193
      Height = 17
      Caption = #1053#1077#1072#1082#1090#1080#1074#1085#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 233
    Width = 624
    Height = 143
    Align = alClient
    Caption = 'pan'
    TabOrder = 1
    ExplicitLeft = 72
    ExplicitTop = 136
    ExplicitWidth = 185
    ExplicitHeight = 41
    object Memo1: TMemo
      Left = 1
      Top = 1
      Width = 622
      Height = 141
      Align = alClient
      Lines.Strings = (
        'Memo1')
      TabOrder = 0
      ExplicitLeft = 2
      ExplicitTop = -4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 376
    Width = 624
    Height = 65
    Align = alBottom
    TabOrder = 2
    object Button1: TButton
      Left = 232
      Top = 24
      Width = 75
      Height = 25
      Caption = #1054#1082
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 344
      Top = 24
      Width = 75
      Height = 25
      Caption = #1042#1080#1093#1110#1076
      TabOrder = 1
      OnClick = Button2Click
    end
  end
end
