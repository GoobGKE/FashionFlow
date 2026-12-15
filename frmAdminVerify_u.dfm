object frmAdminVerify: TfrmAdminVerify
  Left = 0
  Top = 0
  Caption = 'FashionFlow : User Management'
  ClientHeight = 591
  ClientWidth = 1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 14
  object pnlTopBar: TPanel
    Left = 0
    Top = 0
    Width = 1091
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    TabOrder = 0
    object lblFormTitle: TLabel
      Left = 16
      Top = 14
      Width = 304
      Height = 19
      Caption = 'User Management : Pending Approvals'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnBack: TButton
      Left = 820
      Top = 12
      Width = 160
      Height = 28
      Cancel = True
      Caption = 'Back to Dashboard'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btnBackClick
    end
  end
  object pnlFilter: TPanel
    Left = 0
    Top = 52
    Width = 1091
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object lblFilterLbl: TLabel
      Left = 14
      Top = 16
      Width = 34
      Height = 14
      Caption = 'Show:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cmbFilterStatus: TComboBox
      Left = 60
      Top = 11
      Width = 150
      Height = 22
      Style = csDropDownList
      TabOrder = 0
      OnChange = cmbFilterStatusChange
    end
    object btnRefresh: TButton
      Left = 222
      Top = 10
      Width = 90
      Height = 28
      Caption = 'Refresh'
      TabOrder = 1
      OnClick = btnRefreshClick
    end
  end
  object grdUsers: TDBGrid
    Left = 10
    Top = 110
    Width = 720
    Height = 443
    DataSource = srcUsers
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    ParentFont = False
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -11
    TitleFont.Name = 'Arial'
    TitleFont.Style = [fsBold]
    OnCellClick = grdUsersCellClick
  end
  object pnlDetail: TPanel
    Left = 742
    Top = 110
    Width = 340
    Height = 443
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 3
    object lblDetailTitle: TLabel
      Left = 14
      Top = 14
      Width = 99
      Height = 16
      Caption = 'Selected User'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDFullName: TLabel
      Left = 14
      Top = 52
      Width = 56
      Height = 14
      Caption = 'Full Name:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDUsername: TLabel
      Left = 14
      Top = 80
      Width = 60
      Height = 14
      Caption = 'Username:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDEmail: TLabel
      Left = 14
      Top = 108
      Width = 32
      Height = 14
      Caption = 'Email:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDRole: TLabel
      Left = 14
      Top = 136
      Width = 76
      Height = 14
      Caption = 'Role Request:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDStatus: TLabel
      Left = 14
      Top = 164
      Width = 38
      Height = 14
      Caption = 'Status:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDDate: TLabel
      Left = 14
      Top = 192
      Width = 64
      Height = 14
      Caption = 'Registered:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblVFullName: TLabel
      Left = 120
      Top = 52
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblVUsername: TLabel
      Left = 120
      Top = 80
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblVEmail: TLabel
      Left = 120
      Top = 108
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblVRole: TLabel
      Left = 120
      Top = 136
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblVStatus: TLabel
      Left = 120
      Top = 164
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblVDate: TLabel
      Left = 120
      Top = 192
      Width = 11
      Height = 14
      Caption = #8212
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblReason: TLabel
      Left = 14
      Top = 232
      Width = 157
      Height = 14
      Caption = 'Rejection Reason (required):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object memReason: TMemo
      Left = 14
      Top = 254
      Width = 310
      Height = 80
      MaxLength = 200
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object btnApprove: TButton
      Left = 14
      Top = 348
      Width = 140
      Height = 44
      Hint = 'Approve this user and send them an email notification'
      Caption = 'Approve'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnApproveClick
    end
    object btnReject: TButton
      Left = 172
      Top = 348
      Width = 140
      Height = 44
      Hint = 'Reject this user and send them a rejection notification'
      Caption = 'Reject'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnRejectClick
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 569
    Width = 1091
    Height = 22
    Panels = <>
    SimplePanel = True
    SimpleText = ' Ready'
  end
  object ADOConnection1: TADOConnection
    LoginPrompt = False
    Left = 912
    Top = 594
  end
  object qryUsers: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 832
    Top = 586
  end
  object srcUsers: TDataSource
    DataSet = qryUsers
    Left = 760
    Top = 586
  end
end
