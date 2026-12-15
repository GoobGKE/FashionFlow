unit frmLogistics_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, uGlobals_u,dmFashionFlow_u,clsImportExportLog_u;

type
  TfrmLogistics = class(TForm)
    pnlTopBar      : TPanel;
    lblFormTitle   : TLabel;
    btnBack        : TButton;
    pnlFilter      : TPanel;
    edtSearchLog   : TEdit;
    cmbDirection   : TComboBox;
    cmbStatusFilt  : TComboBox;
    pnlButtonBar   : TPanel;
    btnAddShipment  : TButton;
    btnUpdateStatus : TButton;
    btnRefresh      : TButton;
    btnDeleteLog    : TButton;
    grdShipments   : TDBGrid;
    pnlLogInput    : TPanel;
    lblHighValue   : TLabel;
    lbllogInputTitle : TLabel;
    cmbSuppLog     : TComboBox;
    cmbDirInput    : TComboBox;
    edtCommodity   : TEdit;
    edtCustomsRef  : TEdit;
    edtQuantity    : TEdit;
    cmbUnitType    : TComboBox;
    edtValue       : TEdit;
    dtpShipDate    : TDateTimePicker;
    cmbStatusInput : TComboBox;
    btnSaveShipment : TButton;
    sbrStatus      : TStatusBar;
    lblSearchLog: TLabel;
    lblDirFilter: TLabel;
    lblStatFilter: TLabel;
    btnEditShipment: TButton;
    lblLSupplier: TLabel;
    lblLDirection: TLabel;
    lblLCommodity: TLabel;
    lblLCustomsRef: TLabel;
    lblLQty: TLabel;
    lblLUnitType: TLabel;
    lblLValue: TLabel;
    lblLShipDate: TLabel;
    lblLStatus: TLabel;
    lblLogValid: TLabel;
    btnCancelLog: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtValueExit(Sender: TObject);
    procedure NumericKeyPress(Sender: TObject; var Key: Char);
    procedure btnAddShipmentClick(Sender: TObject);
    procedure btnEditShipmentClick(Sender: TObject);
    procedure btnUpdateStatusClick(Sender: TObject);
    procedure btnSaveShipmentClick(Sender: TObject);
    procedure btnDeleteLogClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnCancelLogClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure edtSearchLogChange(Sender: TObject);
    procedure cmbDirectionChange(Sender: TObject);
    procedure cmbStatusFiltChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    bEditMode  : Boolean;
    iCurrentID : Integer;
    objShipment  : TImportExportLog;
    arrSuppIDs : array of Integer;
    procedure LoadSupplierDropDown;
    procedure RefreshGrid;
    procedure ShowInputPanel(bEdit: Boolean);
    procedure HideInputPanel;
    procedure ClearInputFields;
    procedure CheckHighValue;
    function  ValidateInputs: Boolean;
    function  GetSelectedID: Integer;
    function  GetSelectedField(sFieldName: String): String;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmLogistics: TfrmLogistics;

implementation

{$R *.dfm}

const
  COL_WHITE          = clWhite;
  COL_LIGHT_RED      = $00D7D7FA;
  HIGH_VALUE_THRESHOLD = 100000.0;

procedure TfrmLogistics.btnAddShipmentClick(Sender: TObject);
begin
  ClearInputFields;
  ShowInputPanel(False);
end;

procedure TfrmLogistics.btnBackClick(Sender: TObject);
begin
   Self.Close;
end;

procedure TfrmLogistics.btnCancelLogClick(Sender: TObject);
begin
  HideInputPanel;
end;

procedure TfrmLogistics.btnDeleteLogClick(Sender: TObject);
var
  iID : Integer;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select a shipment to delete.');
      Exit;
    end;

  if MessageDlg(
    'Permanently delete LogID ' + IntToStr(iID) + '?' + #13#10 +
    'Commodity: ' + GetSelectedField('Commodity') + #13#10 + #13#10 +
    'This cannot be undone.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then Exit;

  try
    dmFashionFlow.ExecSQL(
      'DELETE FROM tblImportExport WHERE LogID = ' + IntToStr(iID));

    WriteToLog('SHIPMENT_DEL',
      'LogID=' + IntToStr(iID) + ' deleted by ' + GsActiveUser);

    RefreshGrid;
    HideInputPanel;

  except
    on E: Exception do
      ShowMessage('Cannot delete: ' + E.Message);
  end;
end;

procedure TfrmLogistics.btnEditShipmentClick(Sender: TObject);
var
  iIdx : Integer;
begin
  iCurrentID := GetSelectedID;

  if iCurrentID = 0 then
    begin
      ShowMessage('Please select a shipment to edit.');
      Exit;
    end;

  { Load field values from the selected row }
  iIdx := cmbSuppLog.Items.IndexOf(GetSelectedField('CompanyName'));
  if iIdx >= 0 then
    cmbSuppLog.ItemIndex := iIdx
  else
    cmbSuppLog.ItemIndex := 0;

  iIdx := cmbDirInput.Items.IndexOf(GetSelectedField('Direction'));
  if iIdx >= 0 then
    cmbDirInput.ItemIndex := iIdx
  else
    cmbDirInput.ItemIndex := 0;

  edtCommodity.Text  := GetSelectedField('Commodity');
  edtCustomsRef.Text := GetSelectedField('CustomsRef');

  try
    edtQuantity.Text :=
      FloatToStrF(dmFashionFlow.qryLogistics.FieldByName('Quantity').AsFloat,
        ffFixed, 10, 0);
  except
    edtQuantity.Text := '0';
  end;

  iIdx := cmbUnitType.Items.IndexOf(GetSelectedField('UnitType'));
  if iIdx >= 0 then
    cmbUnitType.ItemIndex := iIdx
  else
    cmbUnitType.ItemIndex := 0;

  try
    dtpShipDate.Date :=
      dmFashionFlow.qryLogistics.FieldByName('ShipmentDate').AsDateTime;
  except
    dtpShipDate.Date := Now;
  end;

  try
    edtValue.Text :=
      FloatToStrF(dmFashionFlow.qryLogistics.FieldByName('Value').AsFloat,
        ffFixed, 10, 2);
  except
    edtValue.Text := '0.00';
  end;

  iIdx := cmbStatusInput.Items.IndexOf(GetSelectedField('Status'));
  if iIdx >= 0 then
    cmbStatusInput.ItemIndex := iIdx
  else
    cmbStatusInput.ItemIndex := 0;

  { Check high value warning for the loaded record }
  CheckHighValue;

  ShowInputPanel(True);
end;

procedure TfrmLogistics.btnRefreshClick(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmLogistics.btnSaveShipmentClick(Sender: TObject);
var
  sSQL        : String;
  iSuppID     : Integer;
  dQty, dVal  : Double;
  iSuppIdx    : Integer;
begin
  if NOT ValidateInputs then
    Exit;

  {Get SupplierID from the parallel array }
  iSuppID := 0;
  iSuppIdx := cmbSuppLog.ItemIndex;
  if (iSuppIdx >= 0) AND (iSuppIdx < Length(arrSuppIDs)) then
    iSuppID := arrSuppIDs[iSuppIdx];

  TryStrToFloat(edtQuantity.Text, dQty);
  TryStrToFloat(edtValue.Text,    dVal);

  {Create TImportExportLog object }
  if Assigned(objShipment) then
    FreeAndNil(objShipment);

  objShipment := TImportExportLog.Create(iCurrentID, iSuppID,  cmbDirInput.Text,
    Trim(edtCommodity.Text), Trim(edtCustomsRef.Text), dVal);

  objShipment.Quantity := dQty;
  objShipment.ShipDate := dtpShipDate.Date;
  objShipment.Status := cmbStatusInput.Text;

  { Build SQL }
  if bEditMode then
    sSQL :=
      'UPDATE tblImportExport SET ' +
      ' SupplierID   = :sid, ' +
      ' Direction    = :dir, ' +
      ' Commodity    = :com, ' +
      ' Quantity     = :qty, ' +
      ' UnitType     = :ut,  ' +
      ' CustomsRef   = :cr,  ' +
      ' ShipmentDate = :sd,  ' +
      ' [Status]       = :st,  ' +
      ' [Value]        = :val  ' +
      'WHERE LogID = :lid'
  else
    sSQL :=
      'INSERT INTO tblImportExport ' +
      '  (SupplierID, Direction, Commodity, Quantity, UnitType, ' +
      '   CustomsRef, ShipmentDate, [Status], [Value]) ' +
      'VALUES ' +
      '  (:sid, :dir, :com, :qty, :ut, :cr, :sd, :st, :val)';

  try
    with dmFashionFlow.qryReport do
      begin
        Close;
        SQL.Text := sSQL;

        with Parameters do
          begin
            ParamByName('sid').DataType := ftInteger;
            ParamByName('dir').DataType := ftString;
            ParamByName('com').DataType := ftString;
            ParamByName('qty').DataType := ftFloat;
            ParamByName('ut').DataType := ftString;
            ParamByName('cr').DataType := ftString;
            ParamByName('sd').DataType := ftDate;
            ParamByName('st').DataType := ftString;
            ParamByName('val').DataType := ftFloat;

            ParamByName('sid').Value := iSuppID;
            ParamByName('dir').Value := cmbDirInput.Text;
            ParamByName('com').Value := Trim(edtCommodity.Text);
            ParamByName('qty').Value := dQty;
            ParamByName('ut').Value  := cmbUnitType.Text;
            ParamByName('cr').Value  := Trim(edtCustomsRef.Text);
            ParamByName('sd').Value  := dtpShipDate.Date;
            ParamByName('st').Value  := cmbStatusInput.Text;
            ParamByName('val').Value := dVal;

            if bEditMode then
              begin
                ParamByName('lid').DataType := ftInteger;
                ParamByName('lid').Value := iCurrentID;
              end;
          end;

        ExecSQL;
      end;

    {Log with high value flag if applicable}
    if objShipment.IsHighValue(HIGH_VALUE_THRESHOLD) then
      WriteToLog('SHIPMENT_HIGHVAL','HIGH VALUE shipment saved — ' +
        cmbDirInput.Text + ' of ' + Trim(edtCommodity.Text) +
        ' — Value: ' + GsCurrencySymbol +
        FloatToStrF(dVal, ffFixed, 10, 2) +
        ' by ' + GsActiveUser)
    else
      begin
        if bEditMode then
          WriteToLog('SHIPMENT_EDIT',
            'LogID=' + IntToStr(iCurrentID) + ' updated by ' + GsActiveUser)
        else
          WriteToLog('SHIPMENT_ADD',
            objShipment.GetShipmentInfo + ' by ' + GsActiveUser);
      end;

    RefreshGrid;
    HideInputPanel;
    ShowMessage('Shipment saved successfully.');

  except
    on E: Exception do
      ShowError('Save failed: ' + E.Message);
  end;

end;

procedure TfrmLogistics.btnUpdateStatusClick(Sender: TObject);
var
  iID     : Integer;
  sOld    : String;
  sNew    : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select a shipment to update.');
      Exit;
    end;

  sOld := GetSelectedField('Status');

  sNew := InputBox(
    'Update Shipment Status',
    'Enter new status:' + #13#10 +
    'Options: Pending, Cleared, In Transit, Delivered, Held' + #13#10 +
    'Current: ' + sOld,
    sOld);

  if Trim(sNew) = '' then
    Exit;
  if Trim(sNew) = sOld then
    Exit;

  { Validate the entered status against allowed values }
  if NOT (Trim(sNew) = 'Pending')    AND NOT (Trim(sNew) = 'Cleared') AND
     NOT (Trim(sNew) = 'In Transit') AND NOT (Trim(sNew) = 'Delivered') AND
     NOT (Trim(sNew) = 'Held') then
    begin
      ShowMessage(
        '"' + sNew + '" is not a valid status.' + #13#10 +
        'Valid options: Pending, Cleared, In Transit, Delivered, Held');
      Exit;
    end;

  try
    {Create TImportExportLog object and use UpdateStatus }
    if Assigned(objShipment) then
      FreeAndNil(objShipment);
    objShipment := TImportExportLog.Create(iID, 0, '', '', '', 0);
    objShipment.UpdateStatus(Trim(sNew));

    {Save to database }
    dmFashionFlow.ExecSQL(
      'UPDATE tblImportExport SET Status = ''' + Trim(sNew) + ''' ' +
      'WHERE LogID = ' + IntToStr(iID));

    WriteToLog('STATUS_UPDATE',
      'LogID=' + IntToStr(iID) +
      ' status changed from ' + sOld + ' to ' + Trim(sNew) +
      ' by ' + GsActiveUser);

    RefreshGrid;

  except
    on E: Exception do
      ShowMessage('Status update failed: ' + E.Message);
  end;
end;

procedure TfrmLogistics.CheckHighValue;
var
  dVal      : Double;
  objTempShip : TImportExportLog;
begin
  if NOT TryStrToFloat(edtValue.Text, dVal) then
    begin
      lblHighValue.Visible := False;
      Exit;
    end;

  {Create a temporary object just to use IsHighValue }
  objTempShip := TImportExportLog.Create(0, 0, '', '', '', dVal);
  try
    lblHighValue.Visible := objTempShip.IsHighValue(HIGH_VALUE_THRESHOLD);
  finally
    objTempShip.Free;
  end;

end;

procedure TfrmLogistics.ClearError;
begin
  lblLogValid.Caption    := '';
  lblLogValid.Visible    := False;
  edtCommodity.Color     := COL_WHITE;
  edtCustomsRef.Color    := COL_WHITE;
  edtQuantity.Color      := COL_WHITE;
  edtValue.Color         := COL_WHITE;
end;

procedure TfrmLogistics.ClearInputFields;
begin
  if cmbSuppLog.Items.Count > 0 then
    cmbSuppLog.ItemIndex    := 0;
  if cmbDirInput.Items.Count > 0 then
    cmbDirInput.ItemIndex   := 0;
  if cmbUnitType.Items.Count > 0 then
    cmbUnitType.ItemIndex   := 0;
  if cmbStatusInput.Items.Count> 0 then
    cmbStatusInput.ItemIndex := 0;

  edtCommodity.Clear;
  edtCustomsRef.Clear;
  edtQuantity.Text   := '0';
  edtValue.Text      := '0.00';

  dtpShipDate.Date   := Now;
  lblHighValue.Visible := False;
  ClearError;
end;

procedure TfrmLogistics.cmbDirectionChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmLogistics.cmbStatusFiltChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmLogistics.edtSearchLogChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmLogistics.edtValueExit(Sender: TObject);
var
  dVal : Double;
begin
  if TryStrToFloat(edtValue.Text, dVal) then
    edtValue.Text := FloatToStrF(dVal, ffFixed, 10, 2);

  CheckHighValue;
end;

procedure TfrmLogistics.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(objShipment) then
    FreeAndNil(objShipment);
  if dmFashionFlow.qryLogistics.Active then
    dmFashionFlow.qryLogistics.Close;
  Action := caFree;
  frmLogistics := nil;
end;

procedure TfrmLogistics.FormCreate(Sender: TObject);
begin
  bEditMode  := False;
  iCurrentID := 0;
  objShipment  := nil;

  SetLength(arrSuppIDs, 0);

  {Wire the grid }
  grdShipments.DataSource := dmFashionFlow.srcLogistics;

  {Load supplier dropdown }
  LoadSupplierDropDown;

  {Load the grid }
  RefreshGrid;

  {Hide input panel at startup }
  HideInputPanel;

  sbrStatus.SimpleText :=
    ' Ready  |  High-value threshold: ' +
    GsCurrencySymbol + ' ' +
    FloatToStrF(HIGH_VALUE_THRESHOLD, ffFixed, 10, 0) +
    '  |  Logged in as: ' + GsActiveUser;
end;

procedure TfrmLogistics.FormShow(Sender: TObject);
begin
  cmbDirection.Items.Add('Export');
  cmbDirection.Items.Add('Import');
  cmbDirection.Items.Add('All');

  cmbUnitType.Items.Add('kg');
  cmbUnitType.Items.Add('units');
  cmbUnitType.Items.Add('cartons');
  cmbUnitType.Items.Add('metres');

  cmbStatusInput.Items.Add('Pending');
  cmbStatusInput.Items.Add('Cleared');
  cmbStatusInput.Items.Add('In Transit');
  cmbStatusInput.Items.Add('Delivered');
  cmbStatusInput.Items.Add('Held');

  cmbDirInput.Items.Add('Import');
  cmbDirInput.Items.Add('Export');

  cmbStatusFilt.Items.Add('All Statuses');
  cmbStatusFilt.Items.Add('Pending');
  cmbStatusFilt.Items.Add('Cleared');
  cmbStatusFilt.Items.Add('In Transit');
  cmbStatusFilt.Items.Add('Delivered');
  cmbStatusFilt.Items.Add('Held');

  cmbDirection.ItemIndex := 0;
  cmbUnitType.ItemIndex := 0;
  cmbStatusInput.ItemIndex := 0;
  cmbStatusFilt.ItemIndex := 0;
  cmbDirInput.ItemIndex := 0;
end;

function TfrmLogistics.GetSelectedField(sFieldName: String): String;
begin
  Result := '';
  if dmFashionFlow.qryLogistics.IsEmpty then
    Exit;
  try
    Result := dmFashionFlow.qryLogistics.FieldByName(sFieldName).AsString;
  except
    Result := '';
  end;
end;

function TfrmLogistics.GetSelectedID: Integer;
begin
  Result := 0;
  if dmFashionFlow.qryLogistics.IsEmpty then
    Exit;
  try
    Result := dmFashionFlow.qryLogistics.FieldByName('LogID').AsInteger;
  except
    Result := 0;
  end;
end;

procedure TfrmLogistics.HideInputPanel;
begin
  pnlLogInput.Visible := False;
  ClearInputFields;
  iCurrentID := 0;
  if Assigned(objShipment) then
    FreeAndNil(objShipment);
end;

procedure TfrmLogistics.LoadSupplierDropDown;
var
  i : Integer;
begin
  cmbSuppLog.Items.Clear;
  SetLength(arrSuppIDs, 0);
  i := 0;

  try
    dmFashionFlow.OpenSuppList;
    dmFashionFlow.qrySuppList.First;

    while NOT dmFashionFlow.qrySuppList.EOF do
      begin
        cmbSuppLog.Items.Add(dmFashionFlow.qrySuppList.FieldByName('CompanyName').AsString);

        SetLength(arrSuppIDs, i + 1);
        arrSuppIDs[i] := dmFashionFlow.qrySuppList.FieldByName('SupplierID').AsInteger;

        Inc(i);
        dmFashionFlow.qrySuppList.Next;
      end;
  except
  end;

  if cmbSuppLog.Items.Count > 0 then
    cmbSuppLog.ItemIndex := 0;

end;

procedure TfrmLogistics.NumericKeyPress(Sender: TObject; var Key: Char);
begin
 if NOT (Key in ['0'..'9', '.', #8]) then
    Key := #0;
end;

procedure TfrmLogistics.RefreshGrid;
var
  sSearch : String;
  sDir    : String;
  sStat   : String;
begin
  sSearch := Trim(edtSearchLog.Text);

  if cmbDirection.ItemIndex <= 0 then
    sDir := ''
  else
    sDir := cmbDirection.Text;

  if cmbStatusFilt.ItemIndex <= 0 then
    sStat := ''
  else
    sStat := cmbStatusFilt.Text;

  try
    dmFashionFlow.OpenLogistics(sDir, sStat, sSearch);

    sbrStatus.SimpleText :=
      ' ' + IntToStr(dmFashionFlow.qryLogistics.RecordCount) +
      ' shipment(s) found  |  Logged in as: ' + GsActiveUser;

  except
    on E: Exception do
      sbrStatus.SimpleText := ' Error loading shipments: ' + E.Message;
  end;
  SetupGridColumns;
end;

procedure TfrmLogistics.SetupGridColumns;
begin
  if grdShipments.Columns.Count < 10 then
    Exit;

  grdShipments.Columns[0].Visible       := False;

  grdShipments.Columns[1].Width         := 160;
  grdShipments.Columns[1].Title.Caption := 'Supplier';

  grdShipments.Columns[2].Width         := 65;
  grdShipments.Columns[2].Title.Caption := 'Dir.';

  grdShipments.Columns[3].Width         := 190;
  grdShipments.Columns[3].Title.Caption := 'Commodity';

  grdShipments.Columns[4].Width         := 65;
  grdShipments.Columns[4].Title.Caption := 'Qty';

  grdShipments.Columns[5].Width         := 65;
  grdShipments.Columns[5].Title.Caption := 'Unit';

  grdShipments.Columns[6].Width         := 100;
  grdShipments.Columns[6].Title.Caption := 'Value (R)';

  grdShipments.Columns[7].Width         := 140;
  grdShipments.Columns[7].Title.Caption := 'Customs Ref';

  grdShipments.Columns[8].Width         := 90;
  grdShipments.Columns[8].Title.Caption := 'Ship Date';

  grdShipments.Columns[9].Width         := 90;
  grdShipments.Columns[9].Title.Caption := 'Status';
end;

procedure TfrmLogistics.ShowError(sMsg: String);
begin
  lblLogValid.Caption := sMsg;
  lblLogValid.Visible := True;
end;

procedure TfrmLogistics.ShowInputPanel(bEdit: Boolean);
begin
   bEditMode := bEdit;
  pnlLogInput.Visible := True;

  if bEdit then
    lbllogInputTitle.Caption := 'Edit Shipment Record'
  else
    lbllogInputTitle.Caption := 'Add New Shipment';

  ClearError;
  edtCommodity.SetFocus;
end;

function TfrmLogistics.ValidateInputs: Boolean;
var
  dQty, dVal : Double;
begin
  Result := False;
  ClearError;

  if cmbSuppLog.ItemIndex < 0 then
    begin
      ShowError('Please select a supplier.');
      cmbSuppLog.SetFocus;
      Exit;
    end;

  if cmbDirInput.ItemIndex < 0 then
    begin
      ShowError('Please select Import or Export.');
      cmbDirInput.SetFocus;
      Exit;
    end;

  if Trim(edtCommodity.Text) = '' then
    begin
      ShowError('Commodity description is required.');
      edtCommodity.Color := COL_LIGHT_RED;
      edtCommodity.SetFocus;
      Exit;
    end;

  if Trim(edtCustomsRef.Text) = '' then
    begin
      ShowError('Customs reference number is required.');
      edtCustomsRef.Color := COL_LIGHT_RED;
      edtCustomsRef.SetFocus;
      Exit;
    end;

  if NOT TryStrToFloat(edtQuantity.Text, dQty) OR (dQty <= 0) then
    begin
      ShowError('Quantity must be a number greater than 0.');
      edtQuantity.Color := COL_LIGHT_RED;
      edtQuantity.SetFocus;
      Exit;
    end;

  if NOT TryStrToFloat(edtValue.Text, dVal) OR (dVal < 0) then
    begin
      ShowError('Declared value must be a number greater than or equal to 0.');
      edtValue.Color := COL_LIGHT_RED;
      edtValue.SetFocus;
      Exit;
    end;

  if cmbStatusInput.ItemIndex < 0 then
    begin
      ShowError('Please select a shipment status.');
      cmbStatusInput.SetFocus;
      Exit;
    end;

  Result := True;

end;

end.
