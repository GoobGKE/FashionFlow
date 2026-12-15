unit frmSuppliers_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Samples.Spin, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  uGlobals_u, dmFashionFlow_u, clsSupplier_u;

type
  TfrmSuppliers = class(TForm)
    pnlTopBar      : TPanel;
    lblFormTitle   : TLabel;
    btnBack        : TButton;
    pnlFilter      : TPanel;
    edtSearchSupp  : TEdit;
    cmbTypeFilter  : TComboBox;
    pnlButtonBar   : TPanel;
    btnAddSupp     : TButton;
    btnEditSupp    : TButton;
    btnDeactivate  : TButton;
    btnRefresh     : TButton;
    btnDeleteSupp  : TButton;
    grdSuppliers   : TDBGrid;
    pnlSuppInput   : TPanel;
    lblInputTitle  : TLabel;
    lblRatingLabel : TLabel;
    edtCompanyName : TEdit;
    edtCountry     : TEdit;
    edtContact     : TEdit;
    edtPhone       : TEdit;
    edtEmail       : TEdit;
    cmbSuppType    : TComboBox;
    spnRating      : TSpinEdit;
    chkIsActive    : TCheckBox;
    btnSaveSupp    : TButton;
    btnCancelEdit  : TButton;
    sbrStatus      : TStatusBar;
    lblSearchS: TLabel;
    lblTypeFilter: TLabel;
    lblSCompName: TLabel;
    lblSCountry: TLabel;
    lblSContact: TLabel;
    lblSPhone: TLabel;
    lblSEmail: TLabel;
    lblSSuppType: TLabel;
    lblSRating: TLabel;
    lblSValidation: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure spnRatingChange(Sender: TObject);
    procedure edtEmailExit(Sender: TObject);
    procedure btnAddSuppClick(Sender: TObject);
    procedure btnEditSuppClick(Sender: TObject);
    procedure btnSaveSuppClick(Sender: TObject);
    procedure btnDeactivateClick(Sender: TObject);
    procedure btnDeleteSuppClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnCancelEditClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure edtSearchSuppChange(Sender: TObject);
    procedure cmbTypeFilterChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    bEditMode  : Boolean;
    iCurrentID : Integer;
    objSupplier  : TSupplier;
    procedure RefreshGrid;
    procedure ShowInputPanel(bEdit: Boolean);
    procedure HideInputPanel;
    procedure ClearInputFields;
    function  ValidateInputs: Boolean;
    function  ValidateEmail(sEmail: String): Boolean;
    function  GetRatingLabel(iRating: Integer): String;
    function  GetSelectedID: Integer;
    function  GetSelectedField(sFieldName: String): String;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmSuppliers: TfrmSuppliers;

implementation

{$R *.dfm}

{ TfrmSuppliers }

procedure TfrmSuppliers.btnAddSuppClick(Sender: TObject);
begin
  ClearInputFields;
  ShowInputPanel(False);
end;

procedure TfrmSuppliers.btnBackClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmSuppliers.btnCancelEditClick(Sender: TObject);
begin
  HideInputPanel;
end;

procedure TfrmSuppliers.btnDeactivateClick(Sender: TObject);
var
  iID       : Integer;
  sCompName : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select a supplier to deactivate.');
      Exit;
    end;

  {Cannot deactivate inactive supplier}
  if NOT dmFashionFlow.qrySuppliers.FieldByName('IsActive').AsBoolean then
    begin
      ShowMessage('This supplier is already inactive.');
      Exit;
    end;

  sCompName := GetSelectedField('CompanyName');

  if MessageDlg('Deactivate supplier: "' + sCompName + '"?' + #13#10 + #13#10 +
                'The supplier will no longer appear in active lists' + #13#10 +
                'but all linked records will be kept.',
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;

  try
    dmFashionFlow.ExecSQL(
      'UPDATE tblSupplier SET IsActive = False ' +
      'WHERE SupplierID = ' + IntToStr(iID));

    {Use TSupplier.Deactivate to set object state}
    if Assigned(objSupplier) then
      objSupplier.Deactivate;

    WriteToLog('SUPPLIER_DEACTIVATE',
      'SupplierID=' + IntToStr(iID) +
      ' (' + sCompName + ') deactivated by ' + GsActiveUser);

    RefreshGrid;
    HideInputPanel;

  except
    on E: Exception do
      ShowMessage('Deactivation failed: ' + E.Message);
  end;
end;

procedure TfrmSuppliers.btnDeleteSuppClick(Sender: TObject);
var
  iID       : Integer;
  sCompName : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select a supplier to delete.');
      Exit;
    end;

  sCompName := GetSelectedField('CompanyName');

  if MessageDlg('Permanently delete supplier: "' + sCompName + '"?' + #13#10 +
                #13#10 +'WARNING: This cannot be undone.' + #13#10 +
                'Consider using Deactivate instead to keep history.',
                mtWarning, [mbYes, mbNo], 0) <> mrYes then
        Exit;

  try
    dmFashionFlow.ExecSQL(
      'DELETE FROM tblSupplier WHERE SupplierID = ' + IntToStr(iID));

    WriteToLog('SUPPLIER_DEL',
      'SupplierID=' + IntToStr(iID) +
      ' (' + sCompName + ') deleted by ' + GsActiveUser);

    RefreshGrid;
    HideInputPanel;

  except
    on E: Exception do
      ShowMessage('Cannot delete this supplier.' + #13#10 +
        'It is linked to materials, orders, or shipment records.' + #13#10 +
        'Use Deactivate instead.' + #13#10 + #13#10 +
        'Error: ' + E.Message);
  end;
end;

procedure TfrmSuppliers.btnEditSuppClick(Sender: TObject);
var
  iIdx : Integer;
begin
  iCurrentID := GetSelectedID;

  if iCurrentID = 0 then
    begin
      ShowMessage('Please select a supplier to edit.');
      Exit;
    end;

  {Load field values from the selected row}
  edtCompanyName.Text := GetSelectedField('CompanyName');
  edtCountry.Text := GetSelectedField('Country');
  edtContact.Text := GetSelectedField('ContactPerson');
  edtPhone.Text := GetSelectedField('Phone');
  edtEmail.Text := GetSelectedField('Email');

  {Supplier type}
  iIdx := cmbSuppType.Items.IndexOf(GetSelectedField('SupplierType'));

  if iIdx >= 0 then
    cmbSuppType.ItemIndex := iIdx
  else
    cmbSuppType.ItemIndex := 0;

  with dmFashionFlow do
    begin
      {Rating}
      try
        spnRating.Value := qrySuppliers.FieldByName('Rating').AsInteger;
      except
        spnRating.Value := 3;
      end;

      lblRatingLabel.Caption := GetRatingLabel(spnRating.Value);

      {Active status}
      try
        chkIsActive.Checked := qrySuppliers.FieldByName('IsActive').AsBoolean;
      except
        chkIsActive.Checked := True;
      end;
    end;

  ShowInputPanel(True);
end;

procedure TfrmSuppliers.btnRefreshClick(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmSuppliers.btnSaveSuppClick(Sender: TObject);
var
  sSQL : String;
begin
  if NOT ValidateInputs then
    Exit;

  {Create TSupplier object, UpdateRating validates the 1-5 range}
  if Assigned(objSupplier) then
    FreeAndNil(objSupplier);

  objSupplier := TSupplier.Create(iCurrentID,Trim(edtCompanyName.Text),
                      Trim(edtCountry.Text),cmbSuppType.Text);

  try
    objSupplier.UpdateRating(spnRating.Value);
  except
    on E: Exception do
      begin
        ShowError(E.Message);
        Exit;
      end;
  end;

  objSupplier.Contact := Trim(edtContact.Text);
  objSupplier.Phone := Trim(edtPhone.Text);
  objSupplier.Email := Trim(edtEmail.Text);
  objSupplier.IsActive := chkIsActive.Checked;

  {Build SQL}
  if bEditMode then
    sSQL :='UPDATE tblSupplier SET ' +
      '  CompanyName   = :cn, ' +
      '  Country       = :co, ' +
      '  ContactPerson = :cp, ' +
      '  Phone         = :ph, ' +
      '  Email         = :em, ' +
      '  SupplierType  = :st, ' +
      '  Rating        = :ra, ' +
      '  IsActive      = :ia  ' +
      'WHERE SupplierID = :sid'
  else
    sSQL :='INSERT INTO tblSupplier ' +
      '  (CompanyName, Country, ContactPerson, Phone, Email, ' +
      '   SupplierType, Rating, IsActive, DateRegistered) ' +
      'VALUES ' +
      '  (:cn, :co, :cp, :ph, :em, :st, :ra, :ia, Now())';

  with dmFashionFlow do
    begin
      try
        qrySuppliers.Close;
        qrySuppliers.SQL.Text := sSQL;

        with qrySuppliers.Parameters do
          begin
            ParamByName('cn').DataType := ftString;
            ParamByName('co').DataType := ftString;
            ParamByName('cp').DataType := ftString;
            ParamByName('ph').DataType := ftString;
            ParamByName('em').DataType := ftString;
            ParamByName('st').DataType := ftString;
            ParamByName('ra').DataType := ftInteger;
            ParamByName('ia').DataType := ftBoolean;

            ParamByName('cn').Value := Trim(edtCompanyName.Text);
            ParamByName('co').Value := Trim(edtCountry.Text);
            ParamByName('cp').Value := Trim(edtContact.Text);
            ParamByName('ph').Value := Trim(edtPhone.Text);
            ParamByName('em').Value := Trim(edtEmail.Text);
            ParamByName('st').Value := cmbSuppType.Text;
            ParamByName('ra').Value := spnRating.Value;
            ParamByName('ia').Value := chkIsActive.Checked;

            if bEditMode then
              begin
                ParamByName('sid').DataType := ftInteger;
                ParamByName('sid').Value := iCurrentID;
              end;
          end;

        qrySuppliers.ExecSQL;

        {Write to activity log}
        if bEditMode then
          WriteToLog('SUPPLIER_EDIT','SupplierID=' + IntToStr(iCurrentID) +
                    ' | Updated: ' + objSupplier.GetContactInfo)
        else
          WriteToLog('SUPPLIER_ADD','New supplier added: ' + objSupplier.GetContactInfo);

        RefreshGrid;
        HideInputPanel;
        ShowMessage('Supplier saved successfully.');

      except
        on E: Exception do
          ShowError('Save failed: ' + E.Message);
      end;
    end;
end;

procedure TfrmSuppliers.ClearError;
begin
  lblSValidation.Caption  := '';
  lblSValidation.Visible  := False;
end;

procedure TfrmSuppliers.ClearInputFields;
begin
  edtCompanyName.Text   := '';
  edtCountry.Text       := '';
  edtContact.Text       := '';
  edtPhone.Text         := '';
  edtEmail.Text         := '';
  cmbSuppType.ItemIndex := 0;
  spnRating.Value       := 3;

  lblRatingLabel.Caption:= GetRatingLabel(3);
  chkIsActive.Checked   := True;
  ClearError;
end;

procedure TfrmSuppliers.cmbTypeFilterChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmSuppliers.edtEmailExit(Sender: TObject);
begin
  if Trim(edtEmail.Text) = '' then
    begin
      Exit;
    end;

  if NOT ValidateEmail(Trim(edtEmail.Text)) then
    begin
      ShowError('Please enter a valid email address (must contain @ and a domain).');
    end
  else
    begin
      ClearError;
    end;
end;

procedure TfrmSuppliers.edtSearchSuppChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmSuppliers.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(objSupplier) then
    FreeAndNil(objSupplier);

  with dmFashionFlow do
    begin
      if qrySuppliers.Active then
        qrySuppliers.Close;
    end;

  Action := caFree;
  frmSuppliers := nil;
end;

procedure TfrmSuppliers.FormCreate(Sender: TObject);
begin
  bEditMode  := False;
  iCurrentID := 0;
  objSupplier  := nil;

  {Wire grid to data module DataSource}
  grdSuppliers.DataSource := dmFashionFlow.srcSuppliers;

  {Load the grid}
  RefreshGrid;

  {Hide input panel at startup}
  HideInputPanel;

  sbrStatus.SimpleText :=
    ' Ready  |  Logged in as: ' + GsActiveUser;
end;

procedure TfrmSuppliers.FormShow(Sender: TObject);
begin
  cmbTypeFilter.Items.Add('All Types');
  cmbTypeFilter.Items.Add('Manufacturer');
  cmbTypeFilter.Items.Add('Importer');
  cmbTypeFilter.Items.Add('Exporter');
  cmbTypeFilter.Items.Add('Raw Material');

  cmbSuppType.Items.Add('Manufacturer');
  cmbSuppType.Items.Add('Importer');
  cmbSuppType.Items.Add('Exporter');
  cmbSuppType.Items.Add('Raw Material');

  cmbTypeFilter.ItemIndex := 0;
  cmbTypeFilter.ItemIndex := 0;
end;

function TfrmSuppliers.GetRatingLabel(iRating: Integer): String;
begin
  case iRating of
    1 : Result := 'Poor';
    2 : Result := 'Fair';
    3 : Result := 'Good';
    4 : Result := 'Very Good';
    5 : Result := 'Excellent';
  else
    Result := '';
  end;
end;

function TfrmSuppliers.GetSelectedField(sFieldName: String): String;
begin
  Result := '';

  with dmFashionFlow do
    begin
      if qrySuppliers.IsEmpty then
        Exit;

      try
        Result := qrySuppliers.FieldByName(sFieldName).AsString;
      except
        Result := '';
      end;

    end;
end;

function TfrmSuppliers.GetSelectedID: Integer;
begin
  Result := 0;

  with dmFashionFlow do
    begin
      if qrySuppliers.IsEmpty then
        Exit;

      try
        Result := qrySuppliers.FieldByName('SupplierID').AsInteger;
      except
        Result := 0;
      end;

    end;
end;

procedure TfrmSuppliers.HideInputPanel;
begin
  pnlSuppInput.Visible := False;
  ClearInputFields;
  iCurrentID := 0;

  if Assigned(objSupplier) then
    FreeAndNil(objSupplier);
end;

procedure TfrmSuppliers.RefreshGrid;
var
  sSearch : String;
  sType   : String;
begin
  sSearch := Trim(edtSearchSupp.Text);

  if cmbTypeFilter.ItemIndex <= 0 then
    sType := ''
  else
    sType := cmbTypeFilter.Text;

  with dmFashionFlow do
    begin
      try
        OpenSuppliers(sSearch, sType);

        sbrStatus.SimpleText := ' ' + IntToStr(qrySuppliers.RecordCount) +
          ' supplier(s) found  |  Logged in as: ' + GsActiveUser;

      except
        on E: Exception do
          sbrStatus.SimpleText := ' Error loading suppliers: ' + E.Message;
      end;

    end;
  SetupGridColumns
end;

procedure TfrmSuppliers.SetupGridColumns;
begin
  if grdSuppliers.Columns.Count < 10 then
    Exit;
  grdSuppliers.Columns[0].Visible := False;
  grdSuppliers.Columns[1].Width := 190;

  grdSuppliers.Columns[1].Title.Caption := 'Company Name';
  grdSuppliers.Columns[2].Width := 100;

  grdSuppliers.Columns[2].Title.Caption := 'Country';
  grdSuppliers.Columns[3].Width := 140;

  grdSuppliers.Columns[3].Title.Caption := 'Contact Person';
  grdSuppliers.Columns[4].Width := 110;

  grdSuppliers.Columns[4].Title.Caption := 'Phone';
  grdSuppliers.Columns[5].Width := 190;

  grdSuppliers.Columns[5].Title.Caption := 'Email';
  grdSuppliers.Columns[6].Width := 110;

  grdSuppliers.Columns[6].Title.Caption := 'Type';
  grdSuppliers.Columns[7].Width := 55;

  grdSuppliers.Columns[7].Title.Caption := 'Rating';
  grdSuppliers.Columns[8].Width := 55;

  grdSuppliers.Columns[8].Title.Caption := 'Active';
  grdSuppliers.Columns[9].Width := 90;

  grdSuppliers.Columns[9].Title.Caption := 'Registered';
end;

procedure TfrmSuppliers.ShowError(sMsg: String);
begin
  lblSValidation.Caption := sMsg;
  lblSValidation.Visible := True;
end;

procedure TfrmSuppliers.ShowInputPanel(bEdit: Boolean);
begin
  bEditMode            := bEdit;
  pnlSuppInput.Visible := True;

  if bEdit then
    lblInputTitle.Caption := 'Edit Supplier'
  else
    lblInputTitle.Caption := 'Add New Supplier';

  pnlSuppInput.BringToFront;
  ClearError;
  edtCompanyName.SetFocus;
end;

procedure TfrmSuppliers.spnRatingChange(Sender: TObject);
begin
  lblRatingLabel.Caption := GetRatingLabel(spnRating.Value);
end;

function TfrmSuppliers.ValidateEmail(sEmail: String): Boolean;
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

  {Check for a dot somewhere after the @ symbol}
  iDot := Pos('.', Copy(sEmail, iAt + 1, Length(sEmail)));
  Result := iDot >= 1;
end;

function TfrmSuppliers.ValidateInputs: Boolean;
begin
  Result := False;
  ClearError;

  {Company name is required}
  if Trim(edtCompanyName.Text) = '' then
    begin
      ShowError('Company name is required.');
      edtCompanyName.SetFocus;
      Exit;
    end;

  {Supplier type must be selected}
  if cmbSuppType.ItemIndex < 0 then
    begin
      ShowError('Please select a supplier type.');
      cmbSuppType.SetFocus;
      Exit;
    end;

  {Email is required and must be valid}
  if Trim(edtEmail.Text) = '' then
    begin
      ShowError('Email address is required.');
      edtEmail.SetFocus;
      Exit;
    end;

  if NOT ValidateEmail(Trim(edtEmail.Text)) then
    begin
      ShowError('Please enter a valid email address (must contain @ and a domain).');
      edtEmail.SetFocus;
      Exit;
    end;

  { Rating must be between 1 and 5}
  if (spnRating.Value < 1) or (spnRating.Value > 5) then
    begin
      ShowError('Rating must be between 1 (Poor) and 5 (Excellent).');
      spnRating.SetFocus;
      Exit;
    end;

  Result := True;
end;

end.
