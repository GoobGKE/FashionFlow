object frmReports: TfrmReports
  Left = 0
  Top = 0
  Caption = 'FashionFlow : Reports && Analytics'
  ClientHeight = 672
  ClientWidth = 1098
  Color = 15921904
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
    Width = 1098
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblFormTitle: TLabel
      Left = 16
      Top = 14
      Width = 155
      Height = 19
      Caption = 'Reports && Analytics'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnExportTxt: TButton
      Left = 840
      Top = 12
      Width = 130
      Height = 28
      Hint = 'Export current report to a plain text file'
      Caption = 'Export to Text'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnExportTxtClick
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
  object pnlReportFilter: TPanel
    Left = 0
    Top = 52
    Width = 1098
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object lblFrom: TLabel
      Left = 12
      Top = 18
      Width = 27
      Height = 14
      Caption = 'From:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblTo: TLabel
      Left = 172
      Top = 18
      Width = 14
      Height = 14
      Caption = 'To:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblFilterType: TLabel
      Left = 316
      Top = 18
      Width = 26
      Height = 14
      Caption = 'Filter:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object dtpReportFrom: TDateTimePicker
      Left = 52
      Top = 14
      Width = 110
      Height = 26
      Date = 46164.000000000000000000
      Time = 0.807787488425674400
      TabOrder = 0
    end
    object dtpReportTo: TDateTimePicker
      Left = 194
      Top = 14
      Width = 110
      Height = 26
      Date = 46164.000000000000000000
      Time = 0.807787488425674400
      TabOrder = 1
    end
    object cmbReportFilter: TComboBox
      Left = 352
      Top = 14
      Width = 130
      Height = 22
      Style = csDropDownList
      TabOrder = 2
    end
    object btnGenerate: TButton
      Left = 498
      Top = 12
      Width = 140
      Height = 28
      Hint = 'Run queries and refresh all charts and grids (F9)'
      Caption = 'Generate Report'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnGenerateClick
    end
  end
  object pgcReports: TPageControl
    Left = 0
    Top = 104
    Width = 1098
    Height = 546
    ActivePage = tabLogistics
    Align = alClient
    TabOrder = 2
    object tabProduction: TTabSheet
      Caption = 'Production Summary'
      object pnlProdTab: TPanel
        Left = 0
        Top = 0
        Width = 1090
        Height = 517
        Align = alClient
        BevelOuter = bvNone
        Color = 15921904
        TabOrder = 0
        object pbProdBar: TPaintBox
          Left = 10
          Top = 10
          Width = 700
          Height = 240
          OnPaint = pbProdBarPaint
        end
        object grdReportData: TDBGrid
          Left = 10
          Top = 260
          Width = 700
          Height = 220
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect]
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
        end
        object pnlSummary: TPanel
          Left = 720
          Top = 10
          Width = 362
          Height = 470
          BevelOuter = bvNone
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object lblSummaryTitle: TLabel
            Left = 14
            Top = 14
            Width = 112
            Height = 15
            Caption = 'Summary Statistics'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 2042945
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSummaryStats: TLabel
            Left = 14
            Top = 40
            Width = 168
            Height = 14
            Caption = 'Generate a report to see statistics.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 7107963
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            WordWrap = True
          end
        end
      end
    end
    object tabSuppliers: TTabSheet
      Caption = 'Supplier Analytics'
      object pbSupplierPie: TPaintBox
        Left = 3
        Top = 3
        Width = 500
        Height = 326
        OnPaint = pbSupplierPiePaint
      end
    end
    object tabQC: TTabSheet
      Caption = 'QC Report'
      object pbQCLine: TPaintBox
        Left = 12
        Top = 3
        Width = 700
        Height = 286
        OnPaint = pbQCLinePaint
      end
    end
    object tabPricing: TTabSheet
      Caption = 'Pricing Report'
      object pbCostBar: TPaintBox
        Left = 10
        Top = 10
        Width = 700
        Height = 311
        OnPaint = pbCostBarPaint
      end
    end
    object tabLogistics: TTabSheet
      Caption = 'Logistics'
      object pbLogisticsBar: TPaintBox
        Left = 3
        Top = 3
        Width = 700
        Height = 326
        OnPaint = pbLogisticsBarPaint
      end
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 650
    Width = 1098
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 300
      end
      item
        Width = 250
      end>
  end
end
