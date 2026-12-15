object dmFashionFlow: TdmFashionFlow
  OnDestroy = DataModuleDestroy
  Height = 750
  Width = 1000
  PixelsPerInch = 120
  object conFashionFlow: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=C:\Sc' +
      'hool\IT\PAT 2026 Final\Database\FashionFlow.mdb;Mode=Share Deny ' +
      'None;Persist Security Info=False;Jet OLEDB:System database="";Je' +
      't OLEDB:Registry Path="";Jet OLEDB:Database Password="";Jet OLED' +
      'B:Engine Type=5;Jet OLEDB:Database Locking Mode=1;Jet OLEDB:Glob' +
      'al Partial Bulk Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet O' +
      'LEDB:New Database Password="";Jet OLEDB:Create System Database=F' +
      'alse;Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don'#39't Copy Local' +
      'e on Compact=False;Jet OLEDB:Compact Without Replica Repair=Fals' +
      'e;Jet OLEDB:SFP=False'
    LoginPrompt = False
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 73
    Top = 353
  end
  object qryLogin: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 96
  end
  object qryProducts: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 176
  end
  object qryCollection: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 248
  end
  object srcProducts: TDataSource
    DataSet = qryProducts
    Left = 320
    Top = 176
  end
  object srcCollection: TDataSource
    DataSet = qryCollection
    Left = 320
    Top = 248
  end
  object qrySuppliers: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 320
  end
  object srcSuppliers: TDataSource
    DataSet = qrySuppliers
    Left = 320
    Top = 320
  end
  object qrySuppList: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 393
  end
  object srcSuppList: TDataSource
    DataSet = qrySuppList
    Left = 320
    Top = 393
  end
  object qryProduction: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 464
  end
  object srcProduction: TDataSource
    DataSet = qryProduction
    Left = 320
    Top = 464
  end
  object qryOrderForQC: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 536
  end
  object srcOrderForQC: TDataSource
    DataSet = qryOrderForQC
    Left = 320
    Top = 536
  end
  object qryQC: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 233
    Top = 608
  end
  object srcQC: TDataSource
    DataSet = qryQC
    Left = 320
    Top = 608
  end
  object qryQCMatrix: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 408
    Top = 608
  end
  object qryPricing: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 480
    Top = 360
  end
  object srcPricing: TDataSource
    DataSet = qryPricing
    Left = 568
    Top = 360
  end
  object qryPricingCheck: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 480
    Top = 433
  end
  object qryLogistics: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 480
    Top = 280
  end
  object srcLogistics: TDataSource
    DataSet = qryLogistics
    Left = 568
    Top = 280
  end
  object qryReport: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 480
    Top = 200
  end
  object srcReport: TDataSource
    DataSet = qryReport
    Left = 568
    Top = 200
  end
  object qryStats: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 640
    Top = 200
  end
  object qryKPI1: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 808
    Top = 400
  end
  object qryChartData: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 808
    Top = 656
  end
  object qryKPI2: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 808
    Top = 464
  end
  object qryKPI3: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 808
    Top = 528
  end
  object qryKPI4: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 808
    Top = 593
  end
  object srcDeliveries: TDataSource
    DataSet = qryDeliveries
    Left = 913
    Top = 313
  end
  object srcStores: TDataSource
    DataSet = qryStores
    Left = 913
    Top = 248
  end
  object qryStores: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 833
    Top = 248
  end
  object qryDeliveries: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 833
    Top = 313
  end
  object qryMaterials: TADOQuery
    Connection = conFashionFlow
    Parameters = <>
    Left = 696
    Top = 73
  end
  object srcMaterials: TDataSource
    DataSet = qryMaterials
    Left = 784
    Top = 73
  end
end
