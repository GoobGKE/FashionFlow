unit frmLogin_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Data.DB, Data.Win.ADODB,
  uGlobals_u, dmFashionFlow_u, frmRegister_u;

type
  TfrmLogin = class(TForm)
    pnlHeader     : TPanel;
    pnlCard       : TPanel;
    pnlFooter     : TPanel;
    lblAppIcon    : TLabel;
    lblAppName    : TLabel;
    lblSubtitle   : TLabel;
    lblVersion    : TLabel;
    lblUsername   : TLabel;
    lblPassword   : TLabel;
    lblError      : TLabel;
    edtUsername   : TEdit;
    edtPassword   : TEdit;
    chkRemember   : TCheckBox;
    btnLogin      : TButton;
    btnCancel     : TButton;
    lblFooter     : TLabel;
    tmrLogin      : TTimer;
    btnCreateAcc: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCreateAccClick(Sender: TObject);
  private
    iFailCount : integer;
    bStatusError : boolean;
    procedure CreateTextFiles;
    procedure LoadSavedUsername;
    procedure SaveUsername;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetLockout(bLocked: Boolean);
    function  ValidateCredentials: Boolean;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

uses
  frmDashboard_u;

const
  DB_PATH        = 'D:\New\PAT 2026 Final\Database\FashionFlow.mdb';
  LOG_PATH       = 'D:\New\PAT 2026 Final\Program\Text Files\Reports\FashionFlow_log.txt';
  PREFS_PATH     = 'D:\New\PAT 2026 Final\Program\Text Files\Reports\FashionFlow_prefs.txt';
  EXPORT_PATH    = 'D:\New\PAT 2026 Final\Program\Text Files\Reports\';
{ TfrmLogin }

procedure TfrmLogin.btnCreateAccClick(Sender: TObject);
begin
  frmRegister := TfrmRegister.Create(Application);
  frmRegister.Show;
  Self.Hide;
end;

procedure TfrmLogin.btnLoginClick(Sender: TObject);
begin
  ClearError;

  {Field validation}
  if Trim(edtUsername.Text) = '' then
    begin
      ShowError('Please enter your username.');
      edtUsername.SetFocus;
      Exit;
    end;

  if Trim(edtPassword.Text) = '' then
    begin
      ShowError('Please enter your password.');
      edtPassword.SetFocus;
      Exit;
    end;

  {Check credentials against database}
  if ValidateCredentials then
    begin
      {SUCCESS}
      WriteToLog('LOGIN',
        'User ' + GsActiveUser + ' (' + GsUserRole + ') logged in successfully');

    {Save or clear the remembered username }
      SaveUsername;

    {Open the dashboard and hide the login form }
      frmDashboard := TfrmDashboard.Create(Application);
      frmDashboard.Show;
      Self.Hide;
    end
  else
    begin
      if bStatusError then
        begin
          edtPassword.Clear;
          edtPassword.SetFocus;
          Exit;
        end;

    { Wrong username or password — increment fail counter }
      Inc(iFailCount);

      WriteToLog('LOGIN_FAIL',
        'Failed login attempt for username: ' + Trim(edtUsername.Text) +
        ' (Attempt ' + IntToStr(iFailCount) + ' of 3)');

    if iFailCount >= 3 then
      begin
      { Three failures — lock the form for 5 seconds }
        ShowError(
        'Too many failed attempts.' + #13#10 +
        'Please wait 5 seconds before trying again.');
        SetLockout(True);
        tmrLogin.Enabled := True;
      end
    else
      begin
      { Show which attempt this is }
        ShowError(
        'Incorrect username or password.' + #13#10 +
        'Attempt ' + IntToStr(iFailCount) + ' of 3.');
        edtPassword.Clear;
        edtPassword.SetFocus;
      end;
    end;
end;

procedure TfrmLogin.ClearError;
begin
  lblError.Caption := '';
  lblError.Visible := False;
end;

procedure TfrmLogin.CreateTextFiles;
var
  tf : TextFile;
begin
  if NOT FileExists(LOG_PATH) then
    begin
      try
        AssignFile(tf,LOG_PATH);
        Rewrite(tf);

          Writeln(tf,'═════════════════════════════════════════');
          WriteLn(tf,'FASHIONFLOW — SYSTEM ACTIVITY LOG');
          WriteLn(tf,'Created: '+FormatDateTime('yyyy-mm-dd hh:nn:ss',Now));
          WriteLn(tf,'Format : [DateTime] | [User] | [Event] | [Description]');
          WriteLn(tf,'═════════════════════════════════════════');

        CloseFile(tf);
      except
      end;
    end;

  if NOT FileExists(PREFS_PATH) then
    begin
      try
        AssignFile(tf,PREFS_PATH);
        Rewrite(tf);
        Writeln(tf,'');
        CloseFile(tf)
      except
      end;
    end;
end;

procedure TfrmLogin.FormCreate(Sender: TObject);
begin
  iFailCount := 0;
  bStatusError := False;
  InitGlobals;

  GsDBPath := DB_PATH;
  GsLogFilePath := LOG_PATH;
  GsExportPath := EXPORT_PATH;

  CreateTextFiles;
  with dmFashionFlow do
    begin
      try
        ConnectDatabase(GsDBPath);
      except
        on E: Exception do
          ShowMessage('Cannot connect to database.' + #13#10 +
                      'Check that FashionFlow.mdb exists at:' + #13#10 +
                      GsDBPath + #13#10 + 'Error: ' + E.Message);
      end;

      LoadSavedUsername;
    end;
end;

procedure TfrmLogin.FormShow(Sender: TObject);
begin
  if edtUsername.Text <> '' then
      begin
        edtPassword.Visible := True;
        edtPassword.SetFocus;
      end
    else
      begin
        edtUsername.Visible := True;
        edtUsername.SetFocus;
      end;
end;

procedure TfrmLogin.LoadSavedUsername;
var
  tf: TextFile;
  sLine : string;
begin
  if NOT FileExists(PREFS_PATH) then
    Exit;

    try
      AssignFile(tf,PREFS_PATH);
      Reset(tf);

      if NOT Eof(tf) then
        begin
          Readln(tf,sLine);
          if Trim(sLine) <> '' then
            begin
              edtUsername.Text := Trim(sLine);
              chkRemember.Checked:= True
            end;
        end;
      CloseFile(tf);

    except
    end;
end;

procedure TfrmLogin.SaveUsername;
var
  tf : TextFile;
begin
  try
    AssignFile(tf,PREFS_PATH);
    Rewrite(tf);

    if chkRemember.Checked then
      Writeln(tf,Trim(edtUsername.Text))
    else
      Writeln(tf,'');

    CloseFile(tf);
  finally

  end;
end;

procedure TfrmLogin.SetLockout(bLocked: Boolean);
begin
  btnLogin.Enabled := NOT bLocked;
  edtUsername.Enabled := NOT bLocked;
  edtPassword.Enabled := NOT bLocked;
  chkRemember.Enabled := NOT bLocked;

  if bLocked then
    btnLogin.Caption := 'Please wait...'
  else
    btnLogin.Caption := 'Login';
end;

procedure TfrmLogin.ShowError(sMsg: String);
begin
  lblError.Caption := sMsg;
  lblError.Visible := True;
  
end;

function TfrmLogin.ValidateCredentials: Boolean;
var
  qry : TADOQuery;
  sStatus : string;
begin
  Result := False;
  bStatusError := False;

  with dmFashionFlow do
    begin
      if NOT IsConnected then
        begin
          ShowError('Database not connected. Restart the application.');
          exit;
        end;

      qry := TADOQuery.Create(nil);
      try 
        try
          qry.Connection := conFashionFlow;
          qry.SQL.Text :='SELECT UserID, Role, FullName FROM tblSystemUser ' +
                      'WHERE Username=:u AND Password=:p AND Status=''Active''';
          qry.Parameters.ParamByName('u').Value := Trim(edtUsername.Text);
          qry.Parameters.ParamByName('p').Value := Trim(edtPassword.Text);
          qry.Open;

          if NOT qry.IsEmpty then
            begin
              GsActiveUser := Trim(edtUsername.Text);
              GsUserRole := qry.FieldByName('Role').AsString;
              GdtSessionStart := Now;
              Result := True;
            end
          else
            begin
              qry.Close;
              qry.SQL.Text := 'SELECT Status FROM tblSystemUser WHERE Username=:u AND Password=:p';
              qry.Parameters.ParamByName('u').Value := Trim(edtUsername.Text);
              qry.Parameters.ParamByName('p').Value := Trim(edtPassword.Text);

              qry.Open;

              if NOT qry.IsEmpty then
                begin
                  sStatus := qry.FieldByName('Status').AsString;
                  bStatusError := True;

                  if sStatus = 'Pending' then
                    ShowError('Your account is awaiting admin approval.' + #13#10 +
                            'You will receive an email once your account is active.')
                  else 

                    if sStatus = 'Rejected' then
                      ShowError('Your account request was not approved.' + #13#10 +
                                'Please contact your system administrator.')
                    else
                      ShowError('Your account is inactive. Contact your administrator.');
                end;
            end;
          qry.Close;
        except 
          on E: Exception do 
            ShowError('Database error: '+E.Message); 
        end;
      finally 
        qry.Free; 
      end;
    end;
  
end;

end.
