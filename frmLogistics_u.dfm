object frmLogistics: TfrmLogistics
  Left = 0
  Top = 0
  Caption = 'FashionFlow : Import / Export Logistics'
  ClientHeight = 723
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
      Width = 195
      Height = 19
      Caption = 'Import / Export Logistics'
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
    object lblSearchLog: TLabel
      Left = 11
      Top = 14
      Width = 59
      Height = 14
      Caption = 'Search Log:'
    end
    object lblDirFilter: TLabel
      Left = 283
      Top = 14
      Width = 45
      Height = 14
      Caption = 'Direction:'
    end
    object lblStatFilter: TLabel
      Left = 483
      Top = 14
      Width = 60
      Height = 14
      Caption = 'Status Filter:'
    end
    object edtSearchLog: TEdit
      Left = 76
      Top = 14
      Width = 180
      Height = 22
      TabOrder = 0
      OnChange = edtSearchLogChange
    end
    object cmbDirection: TComboBox
      Left = 334
      Top = 14
      Width = 110
      Height = 22
      Style = csDropDownList
      TabOrder = 1
      OnChange = cmbDirectionChange
    end
    object cmbStatusFilt: TComboBox
      Left = 548
      Top = 14
      Width = 120
      Height = 22
      Style = csDropDownList
      TabOrder = 2
      OnChange = cmbStatusFiltChange
    end
  end
  object pnlButtonBar: TPanel
    Left = 0
    Top = 649
    Width = 1100
    Height = 52
    Align = alBottom
    BevelOuter = bvNone
    Color = 14540253
    TabOrder = 2
    object btnAddShipment: TButton
      Left = 8
      Top = 9
      Width = 120
      Height = 34
      Caption = 'Add Shipment'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnAddShipmentClick
    end
    object btnUpdateStatus: TButton
      Left = 138
      Top = 9
      Width = 120
      Height = 34
      Caption = 'Update Status'
      TabOrder = 1
      OnClick = btnUpdateStatusClick
    end
    object btnRefresh: TButton
      Left = 264
      Top = 9
      Width = 90
      Height = 34
      Caption = 'Refresh'
      TabOrder = 2
      OnClick = btnRefreshClick
    end
    object btnDeleteLog: TButton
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
      TabOrder = 3
      OnClick = btnDeleteLogClick
    end
    object btnEditShipment: TButton
      Left = 360
      Top = 9
      Width = 120
      Height = 34
      Caption = 'Edit Shipment'
      TabOrder = 4
      OnClick = btnEditShipmentClick
    end
  end
  object grdShipments: TDBGrid
    Left = 8
    Top = 110
    Width = 820
    Height = 533
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Arial'
    TitleFont.Style = []
  end
  object pnlLogInput: TPanel
    Left = 842
    Top = 104
    Width = 250
    Height = 539
    BevelOuter = bvNone
    Color = clSkyBlue
    ParentBackground = False
    TabOrder = 4
    Visible = False
    object lblLogInputTitle: TLabel
      Left = 14
      Top = 14
      Width = 97
      Height = 16
      Caption = 'Add Shipment'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -14
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblHighValue: TLabel
      Left = 14
      Top = 466
      Width = 208
      Height = 24
      Caption = 'WARNING: High-value shipment '#226#8364#8221' verify customs docs.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1710618
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
      WordWrap = True
    end
    object lblLSupplier: TLabel
      Left = 16
      Top = 40
      Width = 42
      Height = 14
      Caption = 'Supplier:'
    end
    object lblLDirection: TLabel
      Left = 16
      Top = 92
      Width = 45
      Height = 14
      Caption = 'Direction:'
    end
    object lblLCommodity: TLabel
      Left = 16
      Top = 144
      Width = 55
      Height = 14
      Caption = 'Commodity:'
    end
    object lblLCustomsRef: TLabel
      Left = 16
      Top = 198
      Width = 65
      Height = 14
      Caption = 'Customs Ref:'
    end
    object lblLQty: TLabel
      Left = 16
      Top = 252
      Width = 43
      Height = 14
      Caption = 'Quantity:'
    end
    object lblLUnitType: TLabel
      Left = 130
      Top = 252
      Width = 47
      Height = 14
      Caption = 'Unit Type:'
    end
    object lblLValue: TLabel
      Left = 16
      Top = 306
      Width = 30
      Height = 14
      Caption = 'Value:'
    end
    object lblLShipDate: TLabel
      Left = 16
      Top = 360
      Width = 72
      Height = 14
      Caption = 'Shipment Date:'
    end
    object lblLStatus: TLabel
      Left = 16
      Top = 412
      Width = 34
      Height = 14
      Caption = 'Status:'
    end
    object lblLogValid: TLabel
      Left = 104
      Top = 480
      Width = 3
      Height = 14
    end
    object cmbSuppLog: TComboBox
      Left = 14
      Top = 60
      Width = 222
      Height = 22
      Style = csDropDownList
      TabOrder = 0
    end
    object cmbDirInput: TComboBox
      Left = 14
      Top = 112
      Width = 222
      Height = 22
      Style = csDropDownList
      TabOrder = 1
    end
    object edtCommodity: TEdit
      Left = 14
      Top = 164
      Width = 222
      Height = 22
      Hint = 'Description of goods being shipped'
      MaxLength = 150
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
    end
    object edtCustomsRef: TEdit
      Left = 14
      Top = 218
      Width = 222
      Height = 22
      Hint = 'Customs declaration reference number (required)'
      MaxLength = 60
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
    end
    object edtQuantity: TEdit
      Left = 14
      Top = 272
      Width = 110
      Height = 22
      Hint = 'Quantity of goods'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      Text = '0'
    end
    object cmbUnitType: TComboBox
      Left = 132
      Top = 272
      Width = 104
      Height = 22
      Style = csDropDownList
      TabOrder = 5
    end
    object edtValue: TEdit
      Left = 14
      Top = 326
      Width = 222
      Height = 22
      Hint = 'Declared value of the shipment in Rands'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      Text = '0.00'
      OnExit = edtValueExit
    end
    object dtpShipDate: TDateTimePicker
      Left = 14
      Top = 380
      Width = 222
      Height = 26
      Date = 46164.000000000000000000
      Time = 0.797137511573964700
      TabOrder = 7
    end
    object cmbStatusInput: TComboBox
      Left = 14
      Top = 430
      Width = 222
      Height = 22
      Style = csDropDownList
      TabOrder = 8
    end
    object btnSaveShipment: TButton
      Left = 6
      Top = 500
      Width = 115
      Height = 34
      Caption = 'Save Shipment'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = btnSaveShipmentClick
    end
    object btnCancelLog: TButton
      Left = 127
      Top = 496
      Width = 115
      Height = 34
      Caption = 'Cancel Log'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnCancelLogClick
    end
  end
  object sbrStatus: TStatusBar
    Left = 0
    Top = 701
    Width = 1100
    Height = 22
    Panels = <
      item
        Text = ' Ready'
        Width = 400
      end>
  end
end
