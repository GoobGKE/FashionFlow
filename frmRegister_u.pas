unit frmRegister_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Data.Win.ADODB, uGlobals_u, uEmail_u, dmFashionFlow_u;

type
  TfrmRegister = class(TForm)
    pnlHeader     : TPanel;
    pnlCard       : TPanel;
    pnlButtonBar  : TPanel;
    pnlFooter     : TPanel;
    lblAppName    : TLabel;
    lblSubtitle   : TLabel;
    lblFullName   : TLabel;
    lblUsername   : TLabel;
    lblEmail      : TLabel;
    lblRole       : TLabel;
    lblPassword   : TLabel;
    lblStrength   : TLabel;
    lblConfirm    : TLabel;
    lblValidation : TLabel;
    edtFullName   : TEdit;
    edtUsername   : TEdit;
    edtEmail      : TEdit;
    cmbRole       : TComboBox;
    edtPassword   : TEdit;
    edtConfirm    : TEdit;
    btnRegister   : TButton;
    btnBack       : TButton;
    lblFooter     : TLabel;
    procedure FormCreate(Sender: TObject);
    procedure edtPasswordChange(Sender: TObject);
    procedure edtUsernameExit(Sender: TObject);
    procedure edtEmailExit(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure ShowError(sMsg: String);
    procedure ClearError;
    function  ValidateInputs: Boolean;
    function  UsernameExists(sUsername: String): Boolean;
    function  ValidateEmail(sEmail: String): Boolean;
    function  PasswordStrength(sPass: String): Integer;
    procedure RegisterUser;
  public
    { Public declarations }
  end;

var
  frmRegister: TfrmRegister;

implementation

{$R *.dfm}

const
  COL_WHITE     = clWhite;
  COL_LIGHT_RED = $00D7D7FA;
  COL_LIGHT_GRN = $00E8F5E8;
  COL_TEAL      = $005A6B1A;
  COL_AMBER     = $00004B7D;
  COL_RED       = $001A1A7B;
  COL_MID_BLUE  = $00B6752E;

{ TfrmRegister }

procedure TfrmRegister.btnBackClick(Sender: TObject);
begin
   Self.Close;
end;

procedure TfrmRegister.btnRegisterClick(Sender: TObject);
begin
  if NOT ValidateInputs then
    Exit;

  try
    {Insert the pending user record }
    RegisterUser;

    {Write to the activity log }
    WriteToLog('USER_REGISTERED',
      'New registration: ' + Trim(edtUsername.Text) +
      ' (' + cmbRole.Text + ') — Status: Pending');

    {Show appropriate success message }
      ShowMessage(
        'Account created successfully!' + #13#10 + #13#10 +
        'Your request is pending admin approval.' + #13#10 +
        '(Note: the admin will still see your request in the system.)'  +
        'You can only log in once your account has been approved.');

    {Close the form and return to frmLogin }
    Self.Close;

  except
    on E: Exception do
      ShowError('Registration failed: ' + E.Message);
  end;
end;

procedure TfrmRegister.ClearError;
begin
  lblValidation.Caption  := '';
  lblValidation.Visible  := False;
  edtFullName.Color      := COL_WHITE;
  edtUsername.Color      := COL_WHITE;
  edtEmail.Color         := COL_WHITE;
  edtPassword.Color      := COL_WHITE;
  edtConfirm.Color       := COL_WHITE;
end;

procedure TfrmRegister.edtEmailExit(Sender: TObject);
begin
   if Trim(edtEmail.Text) = '' then
    begin
      edtEmail.Color := COL_WHITE;
      Exit;
    end;

  if NOT ValidateEmail(Trim(edtEmail.Text)) then
    begin
      edtEmail.Color := COL_LIGHT_RED;
      ShowError('Please enter a valid email address (e.g. name@domain.com).');
    end
  else
    begin
      edtEmail.Color := COL_LIGHT_GRN;
      ClearError;
    end;
end;

procedure TfrmRegister.edtPasswordChange(Sender: TObject);
var
  iStr : Integer;
begin
  if Length(edtPassword.Text) = 0 then
    begin
      lblStrength.Caption := '';
      Exit;
    end;

  iStr := PasswordStrength(edtPassword.Text);

  case iStr of
    0 : begin
          lblStrength.Caption    := 'Too short — minimum 6 characters';
          lblStrength.Font.Color := COL_RED;
        end;

    1 : begin
          lblStrength.Caption    := 'Weak — add numbers or symbols';
          lblStrength.Font.Color := COL_AMBER;
        end;

    2 : begin
          lblStrength.Caption    := 'Medium — add uppercase or symbols';
          lblStrength.Font.Color := COL_MID_BLUE;
        end;

    3 : begin
          lblStrength.Caption    := 'Strong password';
          lblStrength.Font.Color := COL_TEAL;
        end;
  end;

end;

procedure TfrmRegister.edtUsernameExit(Sender: TObject);
begin
  if Trim(edtUsername.Text) = '' then
    begin
      edtUsername.Color := COL_WHITE;
      Exit;
    end;

  if Pos(' ', Trim(edtUsername.Text)) > 0 then
    begin
      edtUsername.Color := COL_LIGHT_RED;
      ShowError('Username cannot contain spaces.');
      Exit;
    end;

  if UsernameExists(Trim(edtUsername.Text)) then
    begin
      edtUsername.Color := COL_LIGHT_RED;
      ShowError('"' + Trim(edtUsername.Text) +
      '" is already taken. Please choose a different username.');
    end
  else
    begin
    edtUsername.Color := COL_LIGHT_GRN;
    ClearError;
    end;
end;

procedure TfrmRegister.FormCreate(Sender: TObject);
begin
  {Reset all fields to blank }
  edtFullName.Clear;
  edtUsername.Clear;
  edtEmail.Clear;
  edtPassword.Clear;
  edtConfirm.Clear;
  lblStrength.Caption := '';
  if cmbRole.Items.Count > 0 then
    cmbRole.ItemIndex := 0;
  ClearError;
end;

procedure TfrmRegister.FormShow(Sender: TObject);
begin
  edtFullName.SetFocus;
end;

function TfrmRegister.PasswordStrength(sPass: String): Integer;
var
  bUpper, bLower, bDigit, bSymbol : Boolean;
  i : Integer;
  c : Char;
begin
  bUpper  := False;
  bLower  := False;
  bDigit  := False;
  bSymbol := False;

  for i := 1 to Length(sPass) do
    begin
      c := sPass[i];
      if c in ['A'..'Z'] then
        bUpper := True;
      if c in ['a'..'z'] then
        bLower := True;
      if c in ['0'..'9'] then
        bDigit := True;
      if NOT (c in ['A'..'Z', 'a'..'z', '0'..'9']) then
        bSymbol := True;
    end;

  if Length(sPass) < 6 then
    Result := 0
  else
    if bUpper AND bLower AND bDigit AND bSymbol then
      Result := 3
    else
      if (bUpper OR bLower) AND bDigit then
        Result := 2
      else
        Result := 1;

end;

procedure TfrmRegister.RegisterUser;
begin

  with dmFashionFlow do
    begin
      try
        qryReport.Close;
        qryReport.SQL.Text :=
          'INSERT INTO tblSystemUser ' +
          '(Username, [Password], FullName, Email, Role, [Status], DateCreated) ' +
          'VALUES ' +
          '  (:u, :p, :fn, :em, :r, ''Pending'', Now())';

        with qryReport do
          begin
            Parameters.ParamByName('u').DataType := ftString;
            Parameters.ParamByName('p').DataType := ftString;
            Parameters.ParamByName('fn').DataType := ftString;
            Parameters.ParamByName('em').DataType := ftString;
            Parameters.ParamByName('r').DataType := ftString;

            Parameters.ParamByName('u').Value  := Trim(edtUsername.Text);
            Parameters.ParamByName('p').Value  := Trim(edtPassword.Text);
            Parameters.ParamByName('fn').Value := Trim(edtFullName.Text);
            Parameters.ParamByName('em').Value := Trim(edtEmail.Text);
            Parameters.ParamByName('r').Value  := cmbRole.Text;
          end;

        qryReport.ExecSQL;

      except
        on E: Exception do
          raise Exception.Create('Could not create account: ' + E.Message);
      end;
    end;
end;

procedure TfrmRegister.ShowError(sMsg: String);
begin
  lblValidation.Caption := sMsg;
  lblValidation.Visible := True;
end;

function TfrmRegister.UsernameExists(sUsername: String): Boolean;
var
  qry : TADOQuery;
begin
  Result := False;
  if NOT dmFashionFlow.IsConnected then
    Exit;

  qry := TADOQuery.Create(nil);
  try
    try
      qry.Connection := dmFashionFlow.conFashionFlow;
      qry.SQL.Text   := 'SELECT COUNT(*) AS N FROM tblSystemUser ' +
                        'WHERE Username = :u';
      qry.Parameters.ParamByName('u').Value := Trim(sUsername);
      qry.Open;
      Result := qry.FieldByName('N').AsInteger > 0;
      qry.Close;
    except
      Result := False;
    end;
  finally
    qry.Free;
  end;

end;

function TfrmRegister.ValidateEmail(sEmail: String): Boolean;
var
  iAt  : Integer;
  iDot : Integer;
begin
  Result := False;
  if Trim(sEmail) = '' then
    Exit;

  iAt := Pos('@', sEmail);

  if iAt < 2 then
    Exit;

  iDot := Pos('.', Copy(sEmail, iAt + 1, Length(sEmail)));
  Result := iDot >= 1;

end;

function TfrmRegister.ValidateInputs: Boolean;
begin
  Result := False;
  ClearError;

  if Trim(edtFullName.Text) = '' then
    begin
      ShowError('Please enter your full name.');
      edtFullName.SetFocus;
      Exit;
    end;

  if Trim(edtUsername.Text) = '' then
    begin
      ShowError('Please choose a username.');
      edtUsername.SetFocus;
      Exit;
    end;

  if Pos(' ', Trim(edtUsername.Text)) > 0 then
    begin
      ShowError('Username cannot contain spaces.');
      edtUsername.Color := COL_LIGHT_RED;
      edtUsername.SetFocus;
      Exit;
    end;

  if UsernameExists(Trim(edtUsername.Text)) then
    begin
      ShowError('"' + Trim(edtUsername.Text) +
        '" is already taken. Please choose a different username.');
      edtUsername.Color := COL_LIGHT_RED;
      edtUsername.SetFocus;
      Exit;
    end;

  if not ValidateEmail(Trim(edtEmail.Text)) then
    begin
      ShowError('Please enter a valid email address (e.g. name@domain.com).');
      edtEmail.Color := COL_LIGHT_RED;
      edtEmail.SetFocus;
      Exit;
    end;

  if cmbRole.ItemIndex < 0 then
    begin
      ShowError('Please select the role you are requesting.');
      cmbRole.SetFocus;
      Exit;
    end;

  if Length(Trim(edtPassword.Text)) < 6 then
    begin
      ShowError('Password must be at least 6 characters long.');
      edtPassword.Color := COL_LIGHT_RED;
      edtPassword.SetFocus;
      Exit;
    end;

  if edtPassword.Text <> edtConfirm.Text then
    begin
      ShowError('Passwords do not match. Please re-enter both passwords.');
      edtConfirm.Color := COL_LIGHT_RED;
      edtConfirm.SetFocus;
      Exit;
    end;

  Result := True;
end;

end.
