object frmProducts: TfrmProducts
  Left = 452
  Top = 180
  Caption = 'FashionFlow : Products & Collections'
  ClientHeight = 694
  ClientWidth = 1098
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
      Width = 181
      Height = 19
      Caption = 'Products && Collections'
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
      Hint = 'Return to the main dashboard'
      Caption = 'Back to Dashboard'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnBackClick
    end
  end
  object pnlFilter: TPanel
    Left = 0
    Top = 52
    Width = 1098
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object lblSearch: TLabel
      Left = 14
      Top = 18
      Width = 41
      Height = 14
      Caption = 'Search:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblFilterCat: TLabel
      Left = 290
      Top = 18
      Width = 47
      Height = 14
      Caption = 'Category:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object edtSearch: TEdit
      Left = 68
      Top = 14
      Width = 210
      Height = 22
      Hint = 'Type to search products by name...'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = edtSearchChange
    end
    object cmbCategory: TComboBox
      Left = 354
      Top = 14
      Width = 140
      Height = 22
      Hint = 'Filter by product category'
      Style = csDropDownList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnChange = cmbCategoryChange
    end
  end
  object pnlButtonBar: TPanel
    Left = 0
    Top = 620
    Width = 1098
    Height = 52
    Align = alBottom
    BevelOuter = bvNone
    Color = 14540253
    TabOrder = 2
    object btnAdd: TButton
      Left = 8
      Top = 9
      Width = 100
      Height = 34
      Hint = 'Add a new product record'
      Caption = 'Add New'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnAddClick
    end
    object btnEdit: TButton
      Left = 116
      Top = 9
      Width = 110
      Height = 34
      Hint = 'Edit the selected product'
      Caption = 'Edit Selected'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnEditClick
    end
    object btnRefresh: TButton
      Left = 232
      Top = 12
      Width = 90
      Height = 34
      Hint = 'Refresh the grid from the database'
      Caption = 'Refresh'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnRefreshClick
    end
    object btnDelete: TButton
      Left = 990
      Top = 9
      Width = 100
      Height = 34
      Hint = 'Delete the selected product (confirmation required)'
      Caption = 'Delete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnDeleteClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 104
    Width = 818
    Height = 516
    Align = alClient
    BevelOuter = bvNone
    Color = 15921904
    TabOrder = 3
    object grdProducts: TDBGrid
      Left = 14
      Top = 6
      Width = 731
      Height = 504
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = 2042945
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
    end
  end
  object pnlInputArea: TPanel
    Left = 818
    Top = 104
    Width = 280
    Height = 516
    Align = alRight
    BevelOuter = bvNone
    Color = clGradientActiveCaption
    ParentBackground = False
    TabOrder = 4
    Visible = False
    object lblInputTitle: TLabel
      Left = 14
      Top = 14
      Width = 120
      Height = 16
      Caption = 'Add New Product'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblProdName: TLabel
      Left = 16
      Top = 42
      Width = 67
      Height = 14
      Caption = 'Product Name'
    end
    object lblProdCategory: TLabel
      Left = 16
      Top = 98
      Width = 44
      Height = 14
      Caption = 'Category'
    end
    object lblProdSeason: TLabel
      Left = 16
      Top = 154
      Width = 37
      Height = 14
      Caption = 'Season'
    end
    object lblProdCollection: TLabel
      Left = 16
      Top = 208
      Width = 46
      Height = 14
      Caption = 'Collection'
    end
    object lblProdStatus: TLabel
      Left = 16
      Top = 262
      Width = 31
      Height = 14
      Caption = 'Status'
    end
    object lblProdDate: TLabel
      Left = 16
      Top = 316
      Width = 55
      Height = 14
      Caption = 'Date added'
    end
    object lblProdDesc: TLabel
      Left = 16
      Top = 372
      Width = 54
      Height = 14
      Caption = 'Description'
    end
    object lblValidation: TLabel
      Left = 16
      Top = 442
      Width = 3
      Height = 14
    end
    object edtProductName: TEdit
      Left = 14
      Top = 62
      Width = 252
      Height = 22
      Hint = 'Enter the full product name'
      MaxLength = 100
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object cmbCatInput: TComboBox
      Left = 14
      Top = 118
      Width = 252
      Height = 22
      Hint = 'Select the product category'
      Style = csDropDownList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
    end
    object cmbSeasonInput: TComboBox
      Left = 14
      Top = 174
      Width = 252
      Height = 22
      Style = csDropDownList
      TabOrder = 2
    end
    object cmbCollInput: TComboBox
      Left = 14
      Top = 228
      Width = 252
      Height = 22
      Hint = 'Select which collection this product belongs to'
      Style = csDropDownList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
    end
    object cmbStatusInput: TComboBox
      Left = 14
      Top = 282
      Width = 252
      Height = 22
      Style = csDropDownList
      TabOrder = 4
    end
    object dtpDateAdded: TDateTimePicker
      Left = 14
      Top = 336
      Width = 252
      Height = 26
      Date = 45746.000000000000000000
      Time = 45746.000000000000000000
      TabOrder = 5
    end
    object memDescription: TMemo
      Left = 14
      Top = 392
      Width = 252
      Height = 44
      Hint = 'Brief product description'
      MaxLength = 500
      ParentShowHint = False
      ScrollBars = ssVertical
      ShowHint = True
      TabOrder = 6
    end
    object btnSave: TButton
      Left = 14
      Top = 476
      Width = 118
      Height = 34
      Hint = 'Save this record to the database (Ctrl+S)'
      Caption = 'Save Product'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      OnClick = btnSaveClick
    end
    object btnCancelEdit: TButton
      Left = 148
      Top = 476
      Width = 118
      Height = 34
      Hint = 'Cancel and close the input panel'
      Caption = 'Cancel'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = btnCancelEditClick
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 672
    Width = 1098
    Height = 22
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBtnText
    Font.Height = -10
    Font.Name = 'Arial'
    Font.Style = []
    Panels = <
      item
        Text = ' Ready'
        Width = 250
      end
      item
        Width = 250
      end>
    UseSystemFont = False
  end
end
