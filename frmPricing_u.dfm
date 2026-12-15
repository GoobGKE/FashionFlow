object frmPricing: TfrmPricing
  Left = 0
  Top = 0
  Caption = 'FashionFlow : Costing && Pricing'
  ClientHeight = 717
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
  OnShow = FormShow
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
    object lblFormTitle: TLabel
      Left = 16
      Top = 14
      Width = 138
      Height = 19
      Caption = 'Costing && Pricing'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnExport: TButton
      Left = 860
      Top = 12
      Width = 110
      Height = 28
      Hint = 'Export pricing report to a text file'
      Caption = 'Export to Text'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnExportClick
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
  object grdPricing: TDBGrid
    Left = 10
    Top = 62
    Width = 780
    Height = 360
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Arial'
    TitleFont.Style = []
  end
  object pnlPriceChart: TPanel
    Left = 8
    Top = 428
    Width = 780
    Height = 261
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 2
    object lblChartTitle: TLabel
      Left = 14
      Top = 10
      Width = 91
      Height = 15
      Caption = 'Cost Breakdown'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object pbCostPie: TPaintBox
      Left = 14
      Top = 31
      Width = 752
      Height = 221
      OnPaint = pbCostPiePaint
    end
  end
  object pnlPricingInput: TPanel
    Left = 802
    Top = 58
    Width = 290
    Height = 631
    BevelOuter = bvNone
    Color = clSkyBlue
    ParentBackground = False
    TabOrder = 3
    object lblPricingTitle: TLabel
      Left = 14
      Top = 14
      Width = 105
      Height = 16
      Caption = 'Calculate Price'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblProdSel: TLabel
      Left = 14
      Top = 44
      Width = 45
      Height = 12
      Caption = 'Product *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblRawCost: TLabel
      Left = 14
      Top = 96
      Width = 106
      Height = 12
      Caption = 'Raw Material Cost (R)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblLabour: TLabel
      Left = 14
      Top = 148
      Width = 75
      Height = 12
      Caption = 'Labour Cost (R)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblOverheadCost: TLabel
      Left = 14
      Top = 204
      Width = 65
      Height = 12
      Caption = 'Overhead (R)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblMarkupPct: TLabel
      Left = 14
      Top = 256
      Width = 105
      Height = 12
      Caption = 'Markup % (0 '#226#8364#8220' 500)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblPricingValidation: TLabel
      Left = 14
      Top = 408
      Width = 3
      Height = 12
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1710618
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
      WordWrap = True
    end
    object lblDiscountAdd: TLabel
      Left = 14
      Top = 316
      Width = 46
      Height = 12
      Caption = 'Discount:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cmbProductSel: TComboBox
      Left = 14
      Top = 60
      Width = 262
      Height = 22
      Style = csDropDownList
      TabOrder = 0
      OnChange = cmbProductSelChange
    end
    object edtRawCost: TEdit
      Left = 14
      Top = 112
      Width = 262
      Height = 22
      Hint = 'Total raw material cost per unit in Rands'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Text = '0.00'
    end
    object edtLabourCost: TEdit
      Left = 14
      Top = 166
      Width = 262
      Height = 22
      Hint = 'Labour and manufacturing cost per unit in Rands'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Text = '0.00'
    end
    object edtOverhead: TEdit
      Left = 14
      Top = 220
      Width = 262
      Height = 22
      Hint = 'Overhead allocation per unit (0 if none)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      Text = '0.00'
    end
    object edtMarkup: TEdit
      Left = 14
      Top = 274
      Width = 262
      Height = 22
      Hint = 'Markup percentage e.g. 45 for 45%'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      Text = '0'
    end
    object pnlCalcResult: TPanel
      Left = 14
      Top = 449
      Width = 262
      Height = 127
      BevelOuter = bvNone
      Color = clBurlywood
      ParentBackground = False
      TabOrder = 5
      object lblTotalCostLbl: TLabel
        Left = 10
        Top = 40
        Width = 50
        Height = 14
        Caption = 'Total Cost:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object lblTotalCost: TLabel
        Left = 217
        Top = 40
        Width = 35
        Height = 15
        Alignment = taRightJustify
        Caption = 'R 0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblRetailLbl: TLabel
        Left = 9
        Top = 80
        Width = 56
        Height = 14
        Caption = 'Retail Price:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object lblRetailPrice: TLabel
        Left = 203
        Top = 84
        Width = 49
        Height = 19
        Alignment = taRightJustify
        Caption = 'R 0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1742474
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblDiscountlbl: TLabel
        Left = 10
        Top = 8
        Width = 45
        Height = 14
        Caption = 'Discount:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 7107963
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object lblDiscounted: TLabel
        Left = 217
        Top = 8
        Width = 35
        Height = 15
        Alignment = taRightJustify
        Caption = 'R 0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2042945
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object btnCalculate: TButton
      Left = 14
      Top = 582
      Width = 130
      Height = 36
      Caption = 'Calculate Price'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnCalculateClick
    end
    object btnSavePrice: TButton
      Left = 150
      Top = 582
      Width = 124
      Height = 36
      Caption = 'Save Pricing'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnSavePriceClick
    end
    object edtDiscount: TEdit
      Left = 14
      Top = 334
      Width = 262
      Height = 22
      Hint = 'Overhead allocation per unit (0 if none)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      Text = '0.00'
    end
    object rdgDiscType: TRadioGroup
      Left = 13
      Top = 362
      Width = 132
      Height = 56
      Caption = 'Discount Type:'
      TabOrder = 9
    end
    object btnApplyDiscount: TButton
      Left = 151
      Top = 373
      Width = 122
      Height = 36
      Caption = 'Apply'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnApplyDiscountClick
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 695
    Width = 1100
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 400
      end>
  end
end
