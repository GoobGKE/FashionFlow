object frmDashboard: TfrmDashboard
  Left = 0
  Top = 0
  Caption = 'FashionFlow Dashboard'
  ClientHeight = 587
  ClientWidth = 1100
  Color = 15921904
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  TextHeight = 14
  object pnlTopBar: TPanel
    Left = 0
    Top = 0
    Width = 1100
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1098
    object lblSysName: TLabel
      Left = 16
      Top = 14
      Width = 169
      Height = 32
      Caption = 'FashionFlow'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -27
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblWelcome: TLabel
      Left = 683
      Top = 18
      Width = 117
      Height = 18
      Alignment = taRightJustify
      Caption = 'Welcome, admin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 12040118
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object btnLogout: TButton
      Left = 976
      Top = 13
      Width = 90
      Height = 28
      Hint = 'Log out and return to the login screen'
      Caption = 'Logout'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnLogoutClick
    end
  end
  object pnlSidebar: TPanel
    Left = 0
    Top = 52
    Width = 200
    Height = 513
    Align = alLeft
    BevelOuter = bvNone
    BorderStyle = bsSingle
    Color = 1710618
    ParentBackground = False
    TabOrder = 1
    ExplicitHeight = 505
    object lblNavHeader: TLabel
      Left = 14
      Top = 14
      Width = 60
      Height = 12
      Caption = 'NAVIGATION'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnNavProducts: TButton
      Left = 8
      Top = 40
      Width = 184
      Height = 44
      Hint = 'Manage garments, jewellery and wearables'
      Caption = 'Products && Collections'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnNavProductsClick
    end
    object btnNavSuppliers: TButton
      Left = 8
      Top = 92
      Width = 184
      Height = 44
      Hint = 'Manage supplier companies and contacts'
      Caption = 'Suppliers'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnNavSuppliersClick
    end
    object btnNavProduction: TButton
      Left = 8
      Top = 144
      Width = 184
      Height = 44
      Hint = 'Track manufacturing orders and deadlines'
      Caption = 'Production Orders'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnNavProductionClick
    end
    object btnNavQC: TButton
      Left = 8
      Top = 196
      Width = 184
      Height = 44
      Hint = 'Record and review quality inspections'
      Caption = 'Quality Control'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnNavQCClick
    end
    object btnNavPricing: TButton
      Left = 8
      Top = 248
      Width = 184
      Height = 44
      Hint = 'Manage costs and retail pricing'
      Caption = 'Costing && Pricing'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnNavPricingClick
    end
    object btnNavLogistics: TButton
      Left = 8
      Top = 300
      Width = 184
      Height = 44
      Hint = 'Track international shipments'
      Caption = 'Import / Export'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnNavLogisticsClick
    end
    object btnNavReports: TButton
      Left = 8
      Top = 352
      Width = 184
      Height = 44
      Hint = 'Charts, reports and data exports'
      Caption = 'Reports && Analytics'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = btnNavReportsClick
    end
    object btnUserMgnt: TButton
      Left = 10
      Top = 402
      Width = 184
      Height = 44
      Hint = 'Charts, reports and data exports'
      Caption = 'User managment'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      OnClick = btnUserMgntClick
    end
  end
  object pnlContent: TPanel
    Left = 200
    Top = 52
    Width = 900
    Height = 513
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 10
    Color = 15921904
    TabOrder = 2
    ExplicitWidth = 898
    ExplicitHeight = 505
    object lblDashTitle: TLabel
      Left = 20
      Top = 16
      Width = 164
      Height = 19
      Caption = 'Dashboard Overview'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object pnlKPI1: TPanel
      Left = 20
      Top = 52
      Width = 200
      Height = 90
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblKPI1Val: TLabel
        Left = 14
        Top = 10
        Width = 15
        Height = 32
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKPI1Title: TLabel
        Left = 14
        Top = 58
        Width = 122
        Height = 14
        Caption = 'Active Production Orders'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlKPI2: TPanel
      Left = 232
      Top = 52
      Width = 200
      Height = 90
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lblKPI2Val: TLabel
        Left = 14
        Top = 10
        Width = 39
        Height = 32
        Caption = '0%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKPI2Title: TLabel
        Left = 14
        Top = 58
        Width = 67
        Height = 14
        Caption = 'QC Pass Rate'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlKPI3: TPanel
      Left = 444
      Top = 52
      Width = 200
      Height = 90
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lblKPI3Val: TLabel
        Left = 14
        Top = 10
        Width = 38
        Height = 32
        Caption = '0.0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKPI3Title: TLabel
        Left = 14
        Top = 58
        Width = 95
        Height = 14
        Caption = 'Avg Supplier Rating'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlKPI4: TPanel
      Left = 656
      Top = 52
      Width = 200
      Height = 90
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 3
      object lblKPI4Val: TLabel
        Left = 14
        Top = 10
        Width = 81
        Height = 32
        Caption = 'R 0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKPI4Title: TLabel
        Left = 14
        Top = 58
        Width = 99
        Height = 14
        Caption = 'Production Value (R)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlChart: TPanel
      Left = 20
      Top = 158
      Width = 836
      Height = 347
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 4
      object lblChartTitle: TLabel
        Left = 14
        Top = 10
        Width = 154
        Height = 15
        Caption = 'Monthly Production Volumes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object pbChart: TPaintBox
        Left = 14
        Top = 31
        Width = 808
        Height = 306
        OnPaint = pbChartPaint
      end
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 565
    Width = 1100
    Height = 22
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBtnText
    Font.Height = -10
    Font.Name = 'Arial'
    Font.Style = []
    Panels = <
      item
        Text = ' . . . '
        Width = 200
      end
      item
        Text = '. . .'
        Width = 180
      end
      item
        Text = '. . .'
        Width = 180
      end
      item
        Text = '. . .'
        Width = 300
      end>
    UseSystemFont = False
    ExplicitTop = 557
    ExplicitWidth = 1098
  end
  object tmrRefresh: TTimer
    Interval = 60000
    OnTimer = tmrRefreshTimer
    Left = 568
    Top = 54
  end
  object tmrClock: TTimer
    OnTimer = tmrClockTimer
    Left = 620
    Top = 54
  end
end
