unit frmAdminVerify_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, uGlobals_u, dmFashionFlow_u, uEmail_u;

type
  TfrmAdminVerify = class(TForm)
    pnlTopBar       : TPanel;
    lblFormTitle    : TLabel;
    btnBack         : TButton;
    pnlFilter       : TPanel;
    lblFilterLbl    : TLabel;
    cmbFilterStatus : TComboBox;
    btnRefresh      : TButton;
    grdUsers        : TDBGrid;
    pnlDetail       : TPanel;
    lblDetailTitle  : TLabel;
    lblDFullName    : TLabel;
    lblDUsername    : TLabel;
    lblDEmail       : TLabel;
    lblDRole        : TLabel;
    lblDStatus      : TLabel;
    lblDDate        : TLabel;
    lblVFullName    : TLabel;
    lblVUsername    : TLabel;
    lblVEmail       : TLabel;
    lblVRole        : TLabel;
    lblVStatus      : TLabel;
    lblVDate        : TLabel;
    lblReason       : TLabel;
    memReason       : TMemo;
    btnApprove      : TButton;
    btnReject       : TButton;
    sbrStatus       : TStatusBar;
    ADOConnection1  : TADOConnection;
    qryUsers        : TADOQuery;
    srcUsers        : TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnApproveClick(Sender: TObject);
    procedure btnRejectClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure cmbFilterStatusChange(Sender: TObject);
    procedure grdUsersCellClick(Column: TColumn);
    procedure btnBackClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    iCurrentUserID   : Integer;
    sCurrentEmail    : String;
    sCurrentFullName : String;
    sCurrentUsername : String;
    procedure LoadUsers(sStatusFilter: String);
    procedure LoadDetailPanel;
    procedure ClearDetailPanel;
    procedure ApproveUser;
    procedure RejectUser(sReason: String);
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmAdminVerify: TfrmAdminVerify;

implementation

{$R *.dfm}

{ TfrmAdminVerify }

procedure TfrmAdminVerify.ApproveUser;
var
  qry : TADOQuery;
begin
  qry := TADOQuery.Create(nil);
  try
    qry.Connection := ADOConnection1;
    qry.SQL.Text   :=
      'UPDATE tblSystemUser SET ' +
      '[Status] = ''Active'', ' +
      'DateApproved = Now(),     ' +
      'ApprovedBy   = :ab        ' +
      'WHERE UserID = :uid';

    qry.Parameters.ParamByName('ab').DataType  := ftString;
    qry.Parameters.ParamByName('uid').DataType := ftInteger;

    qry.Parameters.ParamByName('ab').Value  := GsActiveUser;
    qry.Parameters.ParamByName('uid').Value := iCurrentUserID;
    qry.ExecSQL;

  finally
    qry.Free;
  end;

  WriteToLog('USER_APPROVED',
    'Admin ' + GsActiveUser +
    ' approved user: ' + sCurrentUsername +
    ' (' + lblVRole.Caption + ')');

  ShowMessage(sCurrentFullName + ' has been APPROVED.' + #13#10 +
    'The user can now log in with their username and password.' + #13#10 );

  {Reload the grid with the current filter}
  LoadUsers(cmbFilterStatus.Text);

end;

procedure TfrmAdminVerify.btnApproveClick(Sender: TObject);
begin
  if iCurrentUserID = 0 then
    begin
      ShowMessage('Please select a user from the grid first.');
      Exit;
    end;

  if MessageDlg('Approve access for:' + #13#10 +
        sCurrentFullName + ' (' + sCurrentUsername + ')?' + #13#10 +
        #13#10 +'The user will be able to log in immediately after approval.',
        mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try
    ApproveUser;
  except
    on E: Exception do
      ShowMessage('Approval failed: ' + E.Message);
  end;
end;

procedure TfrmAdminVerify.btnBackClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmAdminVerify.btnRefreshClick(Sender: TObject);
begin
   LoadUsers(cmbFilterStatus.Text);
end;

procedure TfrmAdminVerify.btnRejectClick(Sender: TObject);
begin
  if iCurrentUserID = 0 then
    begin
      ShowMessage('Please select a user from the grid first.');
      Exit;
    end;

  {Reason is required}
  if Trim(memReason.Text) = '' then
    begin
      ShowMessage(
        'A rejection reason is required before rejecting.' + #13#10 +
        #13#10 +'Please type a reason in the text box below the user details.');
      memReason.SetFocus;
      Exit;
    end;

  if MessageDlg('Reject the account request for:' + #13#10 +
        sCurrentFullName + ' (' + sCurrentUsername + ')?' + #13#10 +
        #13#10 +'Reason: ' + Trim(memReason.Text),
        mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
     Exit;

  try
    RejectUser(Trim(memReason.Text));
  except
    on E: Exception do
      ShowMessage('Rejection failed: ' + E.Message);
  end;
end;

procedure TfrmAdminVerify.ClearDetailPanel;
begin
  iCurrentUserID   := 0;
  sCurrentEmail    := '';
  sCurrentFullName := '';
  sCurrentUsername := '';

  lblVFullName.Caption := '—';
  lblVUsername.Caption := '—';
  lblVEmail.Caption    := '—';
  lblVRole.Caption     := '—';
  lblVStatus.Caption   := '—';
  lblVDate.Caption     := '—';

  btnApprove.Enabled := False;
  btnReject.Enabled  := False;
  memReason.Clear;
end;

procedure TfrmAdminVerify.cmbFilterStatusChange(Sender: TObject);
begin
   LoadUsers(cmbFilterStatus.Text);
end;

procedure TfrmAdminVerify.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if qryUsers.Active then
    qryUsers.Close;
  if ADOConnection1.Connected then
    ADOConnection1.Connected := False;

  Action := caFree;
  frmAdminVerify := nil;
end;

procedure TfrmAdminVerify.FormCreate(Sender: TObject);
begin
  iCurrentUserID   := 0;
  sCurrentEmail    := '';
  sCurrentFullName := '';
  sCurrentUsername := '';

  {Own connection, sensitive information}
  ADOConnection1.LoginPrompt := False;
  ADOConnection1.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;' +
    'Data Source=' + GsDBPath + ';' +
    'Persist Security Info=False';
  ADOConnection1.Connected := True;

  {Wire the grid }
  qryUsers.Connection   := ADOConnection1;
  srcUsers.DataSet      := qryUsers;
  grdUsers.DataSource   := srcUsers;

  {Grid options }
  grdUsers.ReadOnly := True;
  grdUsers.Options  := grdUsers.Options +
    [dgRowSelect, dgAlwaysShowSelection];

  {Load pending users by default }
  cmbFilterStatus.ItemIndex := 0;  {Pending }
  LoadUsers('Pending');
  SetupGridColumns;
  ClearDetailPanel;

  sbrStatus.SimplePanel := True;
  sbrStatus.SimpleText  :=
    ' Ready  |  Logged in as: ' + GsActiveUser +
    '  |  Role: ' + GsUserRole;
end;

procedure TfrmAdminVerify.FormShow(Sender: TObject);
begin
  cmbFilterStatus.Items.Add('Pending');
  cmbFilterStatus.Items.Add('Active');
  cmbFilterStatus.Items.Add('Rejected');
  cmbFilterStatus.Items.Add('All');

  cmbFilterStatus.ItemIndex := 0;
end;

procedure TfrmAdminVerify.grdUsersCellClick(Column: TColumn);
begin
    LoadDetailPanel;
end;

procedure TfrmAdminVerify.LoadDetailPanel;
var
  sStatus : String;
begin
  if qryUsers.IsEmpty then
    begin
      ClearDetailPanel;
      Exit;
    end;

  try
    iCurrentUserID := qryUsers.FieldByName('UserID').AsInteger;
    sCurrentFullName := qryUsers.FieldByName('FullName').AsString;
    sCurrentUsername := qryUsers.FieldByName('Username').AsString;
    sCurrentEmail := qryUsers.FieldByName('Email').AsString;
    sStatus := qryUsers.FieldByName('Status').AsString;

    lblVFullName.Caption := sCurrentFullName;
    lblVUsername.Caption := sCurrentUsername;
    lblVEmail.Caption := sCurrentEmail;
    lblVRole.Caption := qryUsers.FieldByName('Role').AsString;
    lblVStatus.Caption := sStatus;

    try
      lblVDate.Caption := FormatDateTime('dd/mm/yyyy hh:nn',
          qryUsers.FieldByName('DateCreated').AsDateTime);
    except
      lblVDate.Caption := '--';
    end;

    {Only enable action buttons for Pending accounts }
    btnApprove.Enabled := sStatus = 'Pending';
    btnReject.Enabled  := sStatus = 'Pending';
    memReason.Clear;

  except
    ClearDetailPanel;
  end;

end;

procedure TfrmAdminVerify.LoadUsers(sStatusFilter: String);
var
  sSQL : String;
begin
  ClearDetailPanel;

  sSQL :='SELECT UserID, FullName, Username, Email, Role, Status, DateCreated ' +
    'FROM tblSystemUser ' +'WHERE 1 = 1 ';

  if sStatusFilter <> 'All' then
    sSQL := sSQL + 'AND Status = ''' + sStatusFilter + ''' ';

  sSQL := sSQL + 'ORDER BY DateCreated DESC';

  try
    qryUsers.Close;
    qryUsers.SQL.Text := sSQL;
    qryUsers.Open;

    sbrStatus.SimpleText :=
      ' ' + IntToStr(qryUsers.RecordCount) +
      ' user(s) found  |  Filter: ' + sStatusFilter +
      '  |  Logged in as: ' + GsActiveUser;

  except
    on E: Exception do
      sbrStatus.SimpleText := ' Error loading users: ' + E.Message;
  end;

end;

procedure TfrmAdminVerify.RejectUser(sReason: String);
var
  qry : TADOQuery;
begin
  qry := TADOQuery.Create(nil);
  try
    qry.Connection := ADOConnection1;
    qry.SQL.Text   :=
      'UPDATE tblSystemUser SET ' +
      ' [Status] = ''Rejected'', ' +
      ' ApprovedBy = :ab           ' +
      'WHERE UserID = :uid';

    qry.Parameters.ParamByName('ab').DataType  := ftString;
    qry.Parameters.ParamByName('uid').DataType := ftInteger;

    qry.Parameters.ParamByName('ab').Value  := GsActiveUser;
    qry.Parameters.ParamByName('uid').Value := iCurrentUserID;
    qry.ExecSQL;

  finally
    qry.Free;
  end;

  WriteToLog('USER_REJECTED',
    'Admin ' + GsActiveUser +
    ' rejected user: ' + sCurrentUsername +
    ' | Reason: ' + sReason);

  ShowMessage(
    sCurrentFullName + ' has been REJECTED.' + #13#10);

  {Reload the grid with the current filter}
  LoadUsers(cmbFilterStatus.Text);

end;

procedure TfrmAdminVerify.SetupGridColumns;
begin
  if grdUsers.Columns.Count < 7 then
    Exit;

  grdUsers.Columns[0].Visible       := False;

  grdUsers.Columns[1].Width         := 170;
  grdUsers.Columns[1].Title.Caption := 'Full Name';

  grdUsers.Columns[2].Width         := 110;
  grdUsers.Columns[2].Title.Caption := 'Username';

  grdUsers.Columns[3].Width         := 200;
  grdUsers.Columns[3].Title.Caption := 'Email';

  grdUsers.Columns[4].Width         := 160;
  grdUsers.Columns[4].Title.Caption := 'Role';

  grdUsers.Columns[5].Width         := 80;
  grdUsers.Columns[5].Title.Caption := 'Status';

  grdUsers.Columns[6].Width         := 100;
  grdUsers.Columns[6].Title.Caption := 'Registered';
end;

end.
