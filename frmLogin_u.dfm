object frmLogin: TfrmLogin
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'FashionFlow Login'
  ClientHeight = 408
  ClientWidth = 402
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
    Width = 402
    Height = 110
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblAppIcon: TLabel
      Left = 20
      Top = 11
      Width = 10
      Height = 22
      Caption = #9830
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblAppName: TLabel
      Left = 36
      Top = 11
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
    object lblSubtitle: TLabel
      Left = 20
      Top = 54
      Width = 216
      Height = 15
      Caption = 'Integrated Fashion Operations Platform'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 12040118
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lblVersion: TLabel
      Left = 20
      Top = 80
      Width = 232
      Height = 13
      Caption = 'Grade 12 PAT  |  Information Technology  |  2026'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9092010
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlCard: TPanel
    Left = 20
    Top = 126
    Width = 365
    Height = 300
    BevelOuter = bvNone
    BorderWidth = 1
    Color = clWhite
    TabOrder = 1
    object lblUsername: TLabel
      Left = 20
      Top = 20
      Width = 57
      Height = 14
      Caption = 'Username'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblPassword: TLabel
      Left = 20
      Top = 88
      Width = 56
      Height = 14
      Caption = 'Password'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7107963
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblError: TLabel
      Left = 20
      Top = 240
      Width = 3
      Height = 14
      Alignment = taCenter
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1710618
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object btnCreateAcc: TLabel
      Left = 20
      Top = 164
      Width = 172
      Height = 14
      Caption = 'Dont have an Account? Create one.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDarkblue
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = btnCreateAccClick
    end
    object edtUsername: TEdit
      Left = 20
      Top = 40
      Width = 340
      Height = 24
      Hint = 'Type your system username here'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      MaxLength = 60
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object edtPassword: TEdit
      Left = 20
      Top = 108
      Width = 340
      Height = 24
      Hint = 'Type your password here'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      MaxLength = 30
      ParentFont = False
      ParentShowHint = False
      PasswordChar = '*'
      ShowHint = True
      TabOrder = 1
    end
    object chkRemember: TCheckBox
      Left = 20
      Top = 138
      Width = 340
      Height = 20
      Hint = 'Tick this to save your username for next time'
      Caption = 'Remember my username'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6710886
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
    end
    object btnLogin: TButton
      Left = 20
      Top = 190
      Width = 162
      Height = 40
      Hint = 'Click to log in, or press Enter'
      Caption = 'Login'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnLoginClick
    end
    object btnCancel: TButton
      Left = 198
      Top = 190
      Width = 162
      Height = 40
      Hint = 'Close the application'
      Cancel = True
      Caption = 'Cancel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
    end
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 374
    Width = 402
    Height = 34
    Align = alBottom
    BevelOuter = bvNone
    Color = 15527666
    TabOrder = 2
    object lblFooter: TLabel
      Left = 0
      Top = 0
      Width = 402
      Height = 34
      Align = alClient
      Alignment = taCenter
      Caption = 'FashionFlow  |  Grade 12 PAT  |  2026'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2042945
      Font.Height = -10
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      ExplicitWidth = 179
      ExplicitHeight = 13
    end
  end
  object tmrLogin: TTimer
    Enabled = False
    Interval = 5000
    Left = 360
    Top = 430
  end
end
