object frmSuppliers: TfrmSuppliers
  Left = 436
  Top = 164
  Caption = 'FashionFlow Supplier Management'
  ClientHeight = 705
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
    object lblFormTitle: TLabel
      Left = 16
      Top = 14
      Width = 169
      Height = 19
      Caption = 'Supplier Management'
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
    Color = 14540253
    TabOrder = 1
    ExplicitWidth = 1098
    object lblSearchS: TLabel
      Left = 27
      Top = 16
      Width = 35
      Height = 14
      Caption = 'Search'
    end
    object lblTypeFilter: TLabel
      Left = 323
      Top = 16
      Width = 23
      Height = 14
      Caption = 'Filter'
    end
    object edtSearchSupp: TEdit
      Left = 68
      Top = 14
      Width = 210
      Height = 22
      Hint = 'Search by company name...'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = edtSearchSuppChange
    end
    object cmbTypeFilter: TComboBox
      Left = 352
      Top = 14
      Width = 140
      Height = 22
      Style = csDropDownList
      TabOrder = 1
      OnChange = cmbTypeFilterChange
    end
  end
  object pnlButtonBar: TPanel
    Left = 0
    Top = 631
    Width = 1100
    Height = 52
    Align = alBottom
    BevelOuter = bvNone
    Color = 14540253
    TabOrder = 2
    ExplicitTop = 623
    ExplicitWidth = 1098
    object btnAddSupp: TButton
      Left = 8
      Top = 9
      Width = 110
      Height = 34
      Caption = 'Add Supplier'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnAddSuppClick
    end
    object btnEditSupp: TButton
      Left = 126
      Top = 9
      Width = 110
      Height = 34
      Caption = 'Edit Selected'
      TabOrder = 1
      OnClick = btnEditSuppClick
    end
    object btnDeactivate: TButton
      Left = 244
      Top = 9
      Width = 110
      Height = 34
      Hint = 'Mark this supplier as inactive instead of deleting'
      Caption = 'Deactivate'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnDeactivateClick
    end
    object btnRefresh: TButton
      Left = 362
      Top = 9
      Width = 90
      Height = 34
      Caption = 'Refresh'
      TabOrder = 3
      OnClick = btnRefreshClick
    end
    object btnDeleteSupp: TButton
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
      OnClick = btnDeleteSuppClick
    end
  end
  object grdSuppliers: TDBGrid
    Left = 10
    Top = 114
    Width = 800
    Height = 510
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Arial'
    TitleFont.Style = []
  end
  object pnlSuppInput: TPanel
    Left = 820
    Top = 104
    Width = 280
    Height = 527
    Align = alRight
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 4
    Visible = False
    ExplicitLeft = 818
    ExplicitHeight = 519
    object lblInputTitle: TLabel
      Left = 14
      Top = 14
      Width = 124
      Height = 16
      Caption = 'Add New Supplier'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblRatingLabel: TLabel
      Left = 102
      Top = 394
      Width = 26
      Height = 14
      Caption = 'Good'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblSCompName: TLabel
      Left = 16
      Top = 42
      Width = 75
      Height = 14
      Caption = 'Company Name'
    end
    object lblSCountry: TLabel
      Left = 16
      Top = 96
      Width = 38
      Height = 14
      Caption = 'Country'
    end
    object lblSContact: TLabel
      Left = 16
      Top = 150
      Width = 37
      Height = 14
      Caption = 'Contact'
    end
    object lblSPhone: TLabel
      Left = 16
      Top = 204
      Width = 30
      Height = 14
      Caption = 'Phone'
    end
    object lblSEmail: TLabel
      Left = 16
      Top = 258
      Width = 24
      Height = 14
      Caption = 'Email'
    end
    object lblSSuppType: TLabel
      Left = 16
      Top = 312
      Width = 65
      Height = 14
      Caption = 'Supplier Type'
    end
    object lblSRating: TLabel
      Left = 16
      Top = 366
      Width = 30
      Height = 14
      Caption = 'Rating'
    end
    object lblSValidation: TLabel
      Left = 16
      Top = 451
      Width = 63
      Height = 14
      Caption = 'lblSValidation'
    end
    object edtCompanyName: TEdit
      Left = 14
      Top = 62
      Width = 252
      Height = 22
      Hint = 'Registered business name (required)'
      MaxLength = 150
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object edtCountry: TEdit
      Left = 14
      Top = 116
      Width = 252
      Height = 22
      TabOrder = 1
    end
    object edtContact: TEdit
      Left = 14
      Top = 170
      Width = 252
      Height = 22
      TabOrder = 2
    end
    object edtPhone: TEdit
      Left = 14
      Top = 224
      Width = 252
      Height = 22
      TabOrder = 3
    end
    object edtEmail: TEdit
      Left = 14
      Top = 278
      Width = 252
      Height = 22
      Hint = 'Must contain @ and a domain'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnExit = edtEmailExit
    end
    object cmbSuppType: TComboBox
      Left = 14
      Top = 332
      Width = 252
      Height = 22
      Style = csDropDownList
      TabOrder = 5
    end
    object spnRating: TSpinEdit
      Left = 16
      Top = 386
      Width = 80
      Height = 23
      MaxValue = 5
      MinValue = 1
      TabOrder = 6
      Value = 3
      OnChange = spnRatingChange
    end
    object chkIsActive: TCheckBox
      Left = 14
      Top = 428
      Width = 97
      Height = 17
      Caption = 'Currently active'
      Checked = True
      State = cbChecked
      TabOrder = 7
    end
    object btnSaveSupp: TButton
      Left = 14
      Top = 476
      Width = 118
      Height = 34
      Caption = 'Save Supplier'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnSaveSuppClick
    end
    object btnCancelEdit: TButton
      Left = 148
      Top = 476
      Width = 118
      Height = 34
      Caption = 'Cancel'
      TabOrder = 9
      OnClick = btnCancelEditClick
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 683
    Width = 1100
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 300
      end>
    ExplicitTop = 675
    ExplicitWidth = 1098
  end
end
