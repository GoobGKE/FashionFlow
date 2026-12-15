object frmProduction: TfrmProduction
  Left = 468
  Top = 180
  Caption = 'FashionFlow : Production Orders'
  ClientHeight = 680
  ClientWidth = 1100
  Color = 15921904
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  Position = poDesigned
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 14
  object lblOverdueWarning: TLabel
    Left = 10
    Top = 610
    Width = 3
    Height = 14
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1710618
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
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
      Width = 147
      Height = 19
      Caption = 'Production Orders'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -17
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnBack: TButton
      Left = 980
      Top = 12
      Width = 110
      Height = 28
      Caption = 'Back to Dashboard'
      TabOrder = 0
      OnClick = btnBackClick
    end
  end
  object pnlFilter: TPanel
    Left = 0
    Top = 52
    Width = 1100
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object lblSearchProd: TLabel
      Left = 16
      Top = 16
      Width = 81
      Height = 14
      Caption = 'Search Products'
    end
    object lblStatusFilt: TLabel
      Left = 352
      Top = 14
      Width = 56
      Height = 14
      Caption = 'Filter status'
    end
    object edtSearchProd: TEdit
      Left = 103
      Top = 14
      Width = 200
      Height = 22
      Hint = 'Search by product name or order ID...'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = edtSearchProdChange
    end
    object cmbStatusFilter: TComboBox
      Left = 414
      Top = 6
      Width = 150
      Height = 22
      Style = csDropDownList
      TabOrder = 1
      OnChange = cmbStatusFilterChange
    end
  end
  object pnlButtonBar: TPanel
    Left = 0
    Top = 606
    Width = 1100
    Height = 52
    Align = alBottom
    BevelOuter = bvNone
    Color = 14540253
    TabOrder = 2
    object btnNewOrder: TButton
      Left = 8
      Top = 9
      Width = 110
      Height = 34
      Caption = 'New Order'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnNewOrderClick
    end
    object btnAdvance: TButton
      Left = 126
      Top = 9
      Width = 130
      Height = 34
      Hint = 'Move this order to the next stage in the workflow'
      Caption = 'Advance Status'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnAdvanceClick
    end
    object btnCancelOrder: TButton
      Left = 264
      Top = 9
      Width = 120
      Height = 34
      Hint = 'Cancel this production order'
      Caption = 'Cancel Order'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnCancelOrderClick
    end
    object btnRefresh: TButton
      Left = 392
      Top = 9
      Width = 90
      Height = 34
      Caption = 'Refresh'
      TabOrder = 3
      OnClick = btnRefreshClick
    end
    object btnDeleteProd: TButton
      Left = 990
      Top = 9
      Width = 100
      Height = 34
      Caption = 'Delete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnDeleteProdClick
    end
    object btnEditOrder: TButton
      Left = 488
      Top = 9
      Width = 110
      Height = 34
      Caption = 'Edit'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnEditOrderClick
    end
  end
  object grdProduction: TDBGrid
    Left = 8
    Top = 110
    Width = 783
    Height = 490
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Arial'
    TitleFont.Style = []
    OnDrawColumnCell = grdProductionDrawColumnCell
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 658
    Width = 1100
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 300
      end
      item
        Width = 200
      end>
  end
  object pnlOrderInput: TPanel
    Left = 816
    Top = 104
    Width = 284
    Height = 502
    Align = alRight
    Color = clSkyBlue
    ParentBackground = False
    TabOrder = 5
    object lblOrderTitle: TLabel
      Left = 16
      Top = 24
      Width = 170
      Height = 19
      Caption = 'New Production Order'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblOrdProduct: TLabel
      Left = 16
      Top = 72
      Width = 37
      Height = 14
      Caption = 'Product'
    end
    object lblOrdSupplier: TLabel
      Left = 16
      Top = 136
      Width = 39
      Height = 14
      Caption = 'Supplier'
    end
    object lblOrdQty: TLabel
      Left = 16
      Top = 200
      Width = 40
      Height = 14
      Caption = 'Quantity'
    end
    object lblOrdDeadline: TLabel
      Left = 16
      Top = 264
      Width = 41
      Height = 14
      Caption = 'Deadline'
    end
    object lblOrdStatus: TLabel
      Left = 16
      Top = 328
      Width = 31
      Height = 14
      Caption = 'Status'
    end
    object lblOrdValid: TLabel
      Left = 16
      Top = 392
      Width = 3
      Height = 14
      Visible = False
    end
    object cmbOrdProduct: TComboBox
      Left = 16
      Top = 92
      Width = 145
      Height = 22
      TabOrder = 0
      Text = 'Select Product'
    end
    object cmbOrdSupplier: TComboBox
      Left = 16
      Top = 156
      Width = 145
      Height = 22
      TabOrder = 1
      Text = 'Select Supplier'
    end
    object spnOrdQty: TSpinEdit
      Left = 16
      Top = 220
      Width = 145
      Height = 23
      MaxValue = 0
      MinValue = 0
      TabOrder = 2
      Value = 0
    end
    object dtpDeadline: TDateTimePicker
      Left = 16
      Top = 284
      Width = 145
      Height = 22
      Date = 46239.000000000000000000
      Time = 0.835385347221745200
      TabOrder = 3
    end
    object cmbOrdStatus: TComboBox
      Left = 16
      Top = 348
      Width = 145
      Height = 22
      TabOrder = 4
      Text = 'Select Status'
    end
    object btnCancelEdit: TButton
      Left = 144
      Top = 425
      Width = 100
      Height = 34
      Caption = 'Cancel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnCancelEditClick
    end
    object btnSaveOrder: TButton
      Left = 16
      Top = 425
      Width = 100
      Height = 34
      Caption = 'Save'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnSaveOrderClick
    end
  end
end
