object frmQualityControl: TfrmQualityControl
  Left = 436
  Top = 196
  Caption = 'FashionFlow : Quality Control'
  ClientHeight = 694
  ClientWidth = 1159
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
    Width = 1159
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblFormTitle: TLabel
      Left = 16
      Top = 14
      Width = 214
      Height = 19
      Caption = 'Quality Control Inspections'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnViewMatrix: TButton
      Left = 840
      Top = 12
      Width = 130
      Height = 28
      Hint = 'Show the full 2D inspection matrix grid'
      Caption = 'View QC Matrix'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnViewMatrixClick
    end
    object btnBack: TButton
      Left = 980
      Top = 12
      Width = 110
      Height = 28
      Caption = 'Back to Dashboard'
      TabOrder = 1
      OnClick = btnBackClick
    end
  end
  object pnlOrderSelect: TPanel
    Left = 0
    Top = 52
    Width = 500
    Height = 200
    BevelOuter = bvNone
    Color = 15921904
    TabOrder = 1
    object lblOrderSelectTitle: TLabel
      Left = 10
      Top = 8
      Width = 131
      Height = 15
      Caption = 'Select Order to Inspect'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdOrderSel: TDBGrid
      Left = 10
      Top = 29
      Width = 480
      Height = 162
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = []
      OnCellClick = grdOrderSelCellClick
    end
  end
  object pnlQCHistory: TPanel
    Left = 0
    Top = 260
    Width = 500
    Height = 340
    BevelOuter = bvNone
    Color = 15921904
    TabOrder = 2
    object lblHistTitle: TLabel
      Left = 10
      Top = 8
      Width = 119
      Height = 15
      Caption = 'Previous Inspections'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdQCList: TDBGrid
      Left = 10
      Top = 28
      Width = 480
      Height = 302
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = []
    end
  end
  object pnlQCInput: TPanel
    Left = 514
    Top = 56
    Width = 280
    Height = 544
    BevelOuter = bvNone
    Color = clSkyBlue
    ParentBackground = False
    TabOrder = 3
    object lblQCInputTitle: TLabel
      Left = 14
      Top = 14
      Width = 108
      Height = 16
      Caption = 'New Inspection'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblResult: TLabel
      Left = 23
      Top = 452
      Width = 4
      Height = 16
      Alignment = taCenter
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblQCValidation: TLabel
      Left = 14
      Top = 452
      Width = 3
      Height = 12
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1710618
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object lblInspector: TLabel
      Left = 16
      Top = 80
      Width = 45
      Height = 14
      Caption = 'Inspector'
    end
    object lblInspDate: TLabel
      Left = 16
      Top = 137
      Width = 87
      Height = 14
      Caption = 'Date of Inspection'
    end
    object lblDefects: TLabel
      Left = 16
      Top = 198
      Width = 91
      Height = 14
      Caption = 'Number of Defects'
    end
    object lblNotes: TLabel
      Left = 16
      Top = 366
      Width = 78
      Height = 14
      Caption = 'Additional Notes'
    end
    object pnlSelectedOrder: TPanel
      Left = 14
      Top = 40
      Width = 252
      Height = 28
      BevelOuter = bvNone
      Color = 14805494
      TabOrder = 0
      object lblSelectedOrder: TLabel
        Left = 8
        Top = 7
        Width = 86
        Height = 14
        Caption = 'No order selected'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object edtInspector: TEdit
      Left = 14
      Top = 100
      Width = 252
      Height = 22
      Hint = 'Name or staff ID of the inspector'
      MaxLength = 100
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
    end
    object dtpInspDate: TDateTimePicker
      Left = 14
      Top = 160
      Width = 252
      Height = 26
      Date = 46164.000000000000000000
      Time = 0.724493530091422100
      TabOrder = 2
    end
    object spnDefects: TSpinEdit
      Left = 14
      Top = 218
      Width = 100
      Height = 23
      Hint = 'Number of defects found (0-999)'
      MaxValue = 999
      MinValue = 0
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      Value = 0
    end
    object rdgPassFail: TRadioGroup
      Left = 14
      Top = 262
      Width = 252
      Height = 50
      Caption = 'Inspection Result *'
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Items.Strings = (
        'PASS'#13'FAIL')
      ParentFont = False
      TabOrder = 4
    end
    object chkFollowUp: TCheckBox
      Left = 14
      Top = 326
      Width = 252
      Height = 20
      Hint = 'Tick if a re-inspection is needed before this order can proceed'
      Caption = 'Follow-up inspection required'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
    end
    object memQCNotes: TMemo
      Left = 14
      Top = 386
      Width = 252
      Height = 60
      Hint = 'Additional inspector notes'
      MaxLength = 500
      ParentShowHint = False
      ScrollBars = ssVertical
      ShowHint = True
      TabOrder = 6
    end
    object btnSaveQC: TButton
      Left = 14
      Top = 476
      Width = 252
      Height = 36
      Caption = 'Save QC Inspection'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnSaveQCClick
    end
  end
  object pnlQCMatrix: TPanel
    Left = 800
    Top = 52
    Width = 353
    Height = 548
    BevelOuter = bvNone
    Color = clLightskyblue
    ParentBackground = False
    TabOrder = 4
    Visible = False
    object lblMatrixTitle: TLabel
      Left = 14
      Top = 14
      Width = 118
      Height = 15
      Caption = 'QC Inspection Matrix'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object sgQCMatrix: TStringGrid
      Left = 8
      Top = 36
      Width = 337
      Height = 501
      ColCount = 11
      DefaultColWidth = 50
      DefaultRowHeight = 20
      RowCount = 51
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnDrawCell = sgQCMatrixDrawCell
    end
  end
  object pnlChartQC: TPanel
    Left = 8
    Top = 606
    Width = 1143
    Height = 50
    BevelOuter = bvNone
    Color = clCream
    ParentBackground = False
    TabOrder = 5
    object lblPassRate: TLabel
      Left = 14
      Top = 16
      Width = 303
      Height = 14
      Caption = 
        'QC Pass Rate: --  |  Threshold: 3 defects  |  Total inspections:' +
        ' --'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 672
    Width = 1159
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 400
      end>
  end
end
