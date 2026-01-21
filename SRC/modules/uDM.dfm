object DM: TDM
  Height = 480
  Width = 640
  object adConexao: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=sql;Persist Security Info=True;User' +
      ' ID=sa;Initial Catalog=VendasOficial;Data Source=DESKTOP-HF2375H' +
      '\SQLEXPRESS'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 96
    Top = 128
  end
  object DT: TDataSource
    Left = 256
    Top = 128
  end
  object QU: TADOQuery
    Connection = adConexao
    Parameters = <>
    Left = 176
    Top = 128
  end
end
