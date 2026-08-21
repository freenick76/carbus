object fmdbmodul: Tfmdbmodul
  Height = 750
  Width = 1000
  PixelsPerInch = 120
  object MyCon: TMyConnection
    Database = 'germany19082026'
    Username = 'root'
    Server = 'localhost'
    Left = 88
    Top = 184
    EncryptedPassword = 'CEFFCDFFCCFFCBFFCAFF'
  end
  object QUser: TMyQuery
    Connection = MyCon
    Left = 272
    Top = 184
  end
  object dsuser: TMyDataSource
    DataSet = QUser
    Left = 416
    Top = 184
  end
  object Myfoto: TMyConnection
    Database = 'foto_g'
    Username = 'root'
    Server = 'localhost'
    Left = 88
    Top = 288
    EncryptedPassword = 'CEFFCDFFCCFFCBFFCAFF'
  end
end
