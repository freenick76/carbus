object fmbase_class: Tfmbase_class
  Left = 0
  Top = 0
  Align = alClient
  AutoSize = True
  Caption = 'fmbase_class'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 70
    Width = 624
    Height = 311
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 40
    ExplicitTop = 104
    ExplicitWidth = 289
    ExplicitHeight = 193
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 422
    Width = 624
    Height = 19
    Panels = <>
    ExplicitLeft = 192
    ExplicitTop = 408
    ExplicitWidth = 0
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 624
    Height = 29
    Caption = 'ToolBar1'
    TabOrder = 2
    ExplicitLeft = 160
    ExplicitTop = 48
    ExplicitWidth = 150
  end
  object Panel1: TPanel
    Left = 0
    Top = 29
    Width = 624
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitLeft = 136
    ExplicitTop = 88
    ExplicitWidth = 185
  end
  object Panel2: TPanel
    Left = 0
    Top = 381
    Width = 624
    Height = 41
    Align = alBottom
    TabOrder = 4
    ExplicitLeft = 184
    ExplicitTop = 368
    ExplicitWidth = 185
  end
  object Panel3: TPanel
    Left = 0
    Top = 70
    Width = 624
    Height = 311
    Align = alClient
    TabOrder = 5
    ExplicitLeft = 232
    ExplicitTop = 224
    ExplicitWidth = 185
    ExplicitHeight = 41
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 622
      Height = 309
      Align = alClient
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
  end
  object ActionList1: TActionList
    Left = 440
    Top = 144
    object insert_act: TAction
      Caption = #1057#1090#1074#1086#1088#1080#1090#1080
      Hint = #1057#1090#1074#1086#1088#1080#1090#1080
      ShortCut = 113
    end
    object edit_act: TAction
      Caption = #1056#1077#1076#1072#1075#1091#1074#1072#1090#1080
      Hint = #1056#1077#1076#1072#1075#1091#1074#1072#1090#1080
      ShortCut = 115
    end
    object delete_act: TAction
      Caption = #1042#1080#1076#1072#1083#1080#1090#1080
      Hint = #1042#1080#1076#1072#1083#1080#1090#1080
      ShortCut = 119
    end
  end
  object ImageList1: TImageList
    Left = 328
    Top = 144
  end
  object PopupMenu1: TPopupMenu
    Left = 488
    Top = 270
  end
  object FDQuery1: TFDQuery
    Left = 256
    Top = 118
    object FDQuery1check: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'check'
      Calculated = True
    end
  end
end
