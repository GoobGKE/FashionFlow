object frmRegister: TfrmRegister
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'FashionFlow - Create Account'
  ClientHeight = 660
  ClientWidth = 460
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 14
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 460
    Height = 80
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblAppName: TLabel
      Left = 20
      Top = 14
      Width = 229
      Height = 19
      Caption = 'FashionFlow - Create Account'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 20
      Top = 39
      Width = 207
      Height = 30
      Caption = 'Your account must be approved by an admin before you can log in.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clSilver
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 632
    Width = 460
    Height = 28
    Align = alBottom
    BevelOuter = bvNone
    Color = clNavy
    TabOrder = 1
    object lblFooter: TLabel
      Left = 0
      Top = 0
      Width = 460
      Height = 28
      Align = alClient
      Alignment = taCenter
      Caption = 'FashionFlow  |  Grade 12 PAT  |  2026'
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clSilver
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      ExplicitWidth = 126
      ExplicitHeight = 10
    end
  end
  object pnlButtonBar: TPanel
    Left = 0
    Top = 574
    Width = 460
    Height = 58
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object btnRegister: TButton
      Left = 20
      Top = 11
      Width = 190
      Height = 36
      Caption = 'Create Account'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnRegisterClick
    end
    object btnBack: TButton
      Left = 228
      Top = 11
      Width = 160
      Height = 36
      Cancel = True
      Caption = 'Back to Login'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnBackClick
    end
  end
  object pnlCard: TPanel
    Left = 20
    Top = 96
    Width = 420
    Height = 472
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 3
    object lblFullName: TLabel
      Left = 20
      Top = 16
      Width = 60
      Height = 14
      Caption = 'Full Name *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblUsername: TLabel
      Left = 20
      Top = 74
      Width = 64
      Height = 14
      Caption = 'Username *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblEmail: TLabel
      Left = 20
      Top = 132
      Width = 87
      Height = 14
      Caption = 'Email Address *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblRole: TLabel
      Left = 20
      Top = 190
      Width = 80
      Height = 14
      Caption = 'Role Request *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblPassword: TLabel
      Left = 20
      Top = 248
      Width = 63
      Height = 14
      Caption = 'Password *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblStrength: TLabel
      Left = 20
      Top = 298
      Width = 2
      Height = 10
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblConfirm: TLabel
      Left = 20
      Top = 316
      Width = 111
      Height = 14
      Caption = 'Confirm Password *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblValidation: TLabel
      Left = 20
      Top = 374
      Width = 3
      Height = 14
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
      WordWrap = True
    end
    object edtFullName: TEdit
      Left = 20
      Top = 34
      Width = 380
      Height = 22
      Hint = 'Your full name as it will appear in the system'
      MaxLength = 100
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object edtUsername: TEdit
      Left = 20
      Top = 92
      Width = 380
      Height = 22
      Hint = 'Unique username '#226#8364#8221' no spaces allowed'
      MaxLength = 60
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnExit = edtUsernameExit
    end
    object edtEmail: TEdit
      Left = 20
      Top = 150
      Width = 380
      Height = 22
      Hint = 
        'You will receive a notification here when your account is approv' +
        'ed'
      MaxLength = 100
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnExit = edtEmailExit
    end
    object cmbRole: TComboBox
      Left = 20
      Top = 208
      Width = 380
      Height = 22
      Style = csDropDownList
      TabOrder = 3
      Items.Strings = (
        'Production Manager'
        'QC Inspector'
        'Procurement Officer'
        'Finance Analyst'
        'Logistics Coordinator'
        'Viewer')
    end
    object edtPassword: TEdit
      Left = 20
      Top = 266
      Width = 380
      Height = 22
      Hint = 'Minimum 6 characters'
      MaxLength = 30
      ParentShowHint = False
      PasswordChar = '*'
      ShowHint = True
      TabOrder = 4
      OnChange = edtPasswordChange
    end
    object edtConfirm: TEdit
      Left = 20
      Top = 334
      Width = 380
      Height = 22
      Hint = 'Re-type your password to confirm'
      MaxLength = 30
      ParentShowHint = False
      PasswordChar = '*'
      ShowHint = True
      TabOrder = 5
    end
  end
end
