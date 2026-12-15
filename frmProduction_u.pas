unit frmProduction_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Samples.Spin, DateUtils,
  uGlobals_u, dmFashionFlow_u, clsProductionOrder_u;

type
  TfrmProduction = class(TForm)
    pnlTopBar       : TPanel;
    lblFormTitle    : TLabel;
    btnBack         : TButton;
    pnlFilter       : TPanel;
    edtSearchProd   : TEdit;
    cmbStatusFilter : TComboBox;
    pnlButtonBar    : TPanel;
    btnNewOrder     : TButton;
    btnAdvance      : TButton;
    btnCancelOrder  : TButton;
    btnRefresh      : TButton;
    btnDeleteProd   : TButton;
    grdProduction   : TDBGrid;
    sbrStatus       : TStatusBar;
    lblSearchProd: TLabel;
    lblStatusFilt: TLabel;
    btnEditOrder: TButton;
    pnlOrderInput: TPanel;
    lblOrderTitle: TLabel;
    lblOrdProduct: TLabel;
    lblOrdSupplier: TLabel;
    lblOrdQty: TLabel;
    lblOrdDeadline: TLabel;
    lblOrdStatus: TLabel;
    lblOrdValid: TLabel;
    cmbOrdProduct: TComboBox;
    cmbOrdSupplier: TComboBox;
    spnOrdQty: TSpinEdit;
    dtpDeadline: TDateTimePicker;
    cmbOrdStatus: TComboBox;
    btnCancelEdit: TButton;
    btnSaveOrder: TButton;
    lblOverdueWarning : TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdProductionDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnNewOrderClick(Sender: TObject);
    procedure btnEditOrderClick(Sender: TObject);
    procedure btnSaveOrderClick(Sender: TObject);
    procedure btnAdvanceClick(Sender: TObject);
    procedure btnCancelEditClick(Sender: TObject);
    procedure btnCancelOrderClick(Sender: TObject);
    procedure btnDeleteProdClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure edtSearchProdChange(Sender: TObject);
    procedure cmbStatusFilterChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    bEditMode  : Boolean;
    iCurrentID : Integer;
    objOrder     : TProductionOrder;
    arrProductIDs  : array of Integer;
    arrSupplierIDs : array of Integer;
    procedure LoadDropDowns;
    procedure RefreshGrid;
    procedure ShowInputPanel(bEdit: Boolean);
    procedure HideInputPanel;
    procedure ClearInputFields;
    procedure CheckOverdueWarning;
    function  ValidateInputs: Boolean;
    function  GetSelectedID: Integer;
    function  GetSelectedField(sFieldName: String): String;
    function  GetSelectedStatus: String;
    function  IsRowOverdue: Boolean;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmProduction: TfrmProduction;

implementation

{$R *.dfm}

procedure TfrmProduction.btnAdvanceClick(Sender: TObject);
var
  iID     : Integer;
  sStatus : String;
  sNew    : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select an order to advance.');
      Exit;
    end;

    sStatus := GetSelectedStatus;

  {Determine what the next status will be }
  if sStatus = 'Pending' then
    sNew := 'In Production'
  else
    if sStatus = 'In Production' then
      sNew := 'QC Hold'
    else
      if sStatus = 'QC Hold'then
        sNew := 'Complete'
      else
        begin
          ShowMessage('This order cannot be advanced.' + #13#10 +
          'Current status: ' + sStatus + #13#10 + #13#10 +
          'Only Pending, In Production, and QC Hold orders can be advanced.');
          Exit;
        end;

  if MessageDlg('Advance OrderID ' + IntToStr(iID) + ' from' + #13#10 +
            '"' + sStatus + '"  →  "' + sNew + '"?',
            mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try
    {If advancing to Complete, also set the completion date}
    if sNew = 'Complete' then
      dmFashionFlow.ExecSQL('UPDATE tblProductionOrder SET ' +
        '  [Status] = ''Complete'', ' +
        '  ActualCompleteDate = Now() ' +
        'WHERE OrderID = ' + IntToStr(iID))
    else
      dmFashionFlow.ExecSQL('UPDATE tblProductionOrder SET [Status] = '''
         + sNew + ''' ' +'WHERE OrderID = ' + IntToStr(iID));

    WriteToLog('ORDER_ADVANCE','OrderID=' + IntToStr(iID) +
      ' advanced from ' + sStatus + ' to ' + sNew +
      ' by ' + GsActiveUser);

    RefreshGrid;

  except
    on E: Exception do
      ShowMessage('Could not advance status: ' + E.Message);
  end;
end;

procedure TfrmProduction.btnBackClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmProduction.btnCancelEditClick(Sender: TObject);
begin
  HideInputPanel;
end;

procedure TfrmProduction.btnCancelOrderClick(Sender: TObject);
var
  iID     : Integer;
  sStatus : String;
  sReason : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select an order to cancel.');
      Exit;
    end;

  sStatus := GetSelectedStatus;

  {Cannot cancel an already completed or cancelled order}
  if (sStatus = 'Complete') OR (sStatus = 'Cancelled') then
    begin
     ShowMessage('This order cannot be cancelled.' + #13#10 +
      'Current status: ' + sStatus);
    Exit;
  end;

  {Ask for a reason required before cancelling}
  sReason := InputBox('Cancel Order','Please enter a reason for cancellation:','');

  if Trim(sReason) = '' then
    begin
      ShowMessage('A cancellation reason is required.');
      Exit;
    end;

  try
    dmFashionFlow.ExecSQL('UPDATE tblProductionOrder SET Status = ''Cancelled'' ' +
      'WHERE OrderID = ' + IntToStr(iID));

    {Write the reason to fashionflow_log.txt }
    if Assigned(objOrder) then
      FreeAndNil(objOrder);

    objOrder := TProductionOrder.Create(iID, 0, 0, 0, Now + 1);
    objOrder.Status := 'Cancelled';
    objOrder.CancelOrder(sReason);

    WriteToLog('ORDER_CANCEL',
      'OrderID=' + IntToStr(iID) +
      ' cancelled by ' + GsActiveUser +
      ' | Reason: ' + sReason);

    RefreshGrid;

  except
    on E: Exception do
      ShowMessage('Could not cancel order: ' + E.Message);
  end;
end;

procedure TfrmProduction.btnDeleteProdClick(Sender: TObject);
var
  iID : Integer;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select an order to delete.');
      Exit;
    end;

  if MessageDlg('Permanently delete OrderID ' + IntToStr(iID) + '?' + #13#10 +
          #13#10 +'This cannot be undone.' + #13#10 +
          'Consider using Cancel Order instead.',
          mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try
    dmFashionFlow.ExecSQL(
      'DELETE FROM tblProductionOrder WHERE OrderID = ' + IntToStr(iID));

    WriteToLog('ORDER_DEL',
      'OrderID=' + IntToStr(iID) +
      ' deleted by ' + GsActiveUser);

    RefreshGrid;
    HideInputPanel;

  except
    on E: Exception do
      ShowMessage('Cannot delete this order.' + #13#10 +
        'It may have linked QC inspections or delivery records.' + #13#10 +
        #13#10 +'Error: ' + E.Message);
  end;
end;

procedure TfrmProduction.btnEditOrderClick(Sender: TObject);
var
  iIdx       : Integer;
  sProdName  : String;
  sSuppName  : String;
begin
  iCurrentID := GetSelectedID;

  if iCurrentID = 0 then
    begin
      ShowMessage('Please select an order to edit.');
      Exit;
    end;

  {Match the product name to the combo box }
  sProdName := GetSelectedField('ProductName');
  iIdx := cmbOrdProduct.Items.IndexOf(sProdName);
  if iIdx >= 0 then
    cmbOrdProduct.ItemIndex := iIdx
  else
    cmbOrdProduct.ItemIndex := 0;

  {Match the supplier name to the combo box }
  sSuppName := GetSelectedField('CompanyName');
  iIdx := cmbOrdSupplier.Items.IndexOf(sSuppName);
  if iIdx >= 0 then
    cmbOrdSupplier.ItemIndex := iIdx
  else
   cmbOrdSupplier.ItemIndex := 0;

  {Quantity}
  try
    spnOrdQty.Value := dmFashionFlow.qryProduction.FieldByName('Quantity').AsInteger;
  except
    spnOrdQty.Value := 1;
  end;

  {Deadline}
  try
    dtpDeadline.Date := dmFashionFlow.qryProduction.FieldByName('DeadlineDate').AsDateTime;
  except
    dtpDeadline.Date := Now + 30;
  end;

  {Status}
  iIdx := cmbOrdStatus.Items.IndexOf(GetSelectedStatus);
  if iIdx >= 0 then
    cmbOrdStatus.ItemIndex := iIdx
  else
    cmbOrdStatus.ItemIndex := 0;

  ShowInputPanel(True);
end;

procedure TfrmProduction.btnNewOrderClick(Sender: TObject);
begin
  ClearInputFields;
  {Default new orders to Pending}
  cmbOrdStatus.ItemIndex := cmbOrdStatus.Items.IndexOf('Pending');
  ShowInputPanel(False);
end;

procedure TfrmProduction.btnRefreshClick(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmProduction.btnSaveOrderClick(Sender: TObject);
var
  sSQL        : String;
  iProductID  : Integer;
  iSupplierID : Integer;
  iQtyIdx     : Integer;
begin
  if NOT ValidateInputs then
    Exit;

  {Get ProductID and SupplierID from the parallel ID arrays}
  iProductID  := 0;
  iSupplierID := 0;

  iQtyIdx := cmbOrdProduct.ItemIndex;
  if (iQtyIdx >= 0) AND (iQtyIdx < Length(arrProductIDs)) then
    iProductID := arrProductIDs[iQtyIdx];

  iQtyIdx := cmbOrdSupplier.ItemIndex;
  if (iQtyIdx >= 0) AND (iQtyIdx < Length(arrSupplierIDs)) then
    iSupplierID := arrSupplierIDs[iQtyIdx];

  if iProductID = 0 then
    begin
      ShowError('Could not resolve ProductID. Please re-select the product.');
      Exit;
    end;

  if iSupplierID = 0 then
    begin
      ShowError('Could not resolve SupplierID. Please re-select the supplier.');
      Exit;
    end;

  {The constructor calls CheckOverdue so FIsOverdue is set}
  if Assigned(objOrder) then
    FreeAndNil(objOrder);
  objOrder := TProductionOrder.Create(iCurrentID,iProductID,iSupplierID,spnOrdQty.Value,
                                        dtpDeadline.Date);

  {Build SQL}
  if bEditMode then
    sSQL :=
      'UPDATE tblProductionOrder SET ' +
      'ProductID    = :pid, ' +
      'SupplierID   = :sid, ' +
      'Quantity     = :qty, ' +
      'DeadlineDate = :dl,  ' +
      '[Status]       = :st   ' +
      'WHERE OrderID = :oid'
  else
    sSQL :=
      'INSERT INTO tblProductionOrder ' +
      '  (ProductID, SupplierID, Quantity, OrderDate, DeadlineDate, [Status]) ' +
      'VALUES ' +
      '  (:pid, :sid, :qty, Now(), :dl, :st)';

  try
    with dmFashionFlow do
      begin
        with qryReport.Parameters do
          begin
            qryReport.Close;
            qryReport.SQL.Text := sSQL;

            ParamByName('pid').DataType := ftInteger;
            ParamByName('sid').DataType := ftInteger;
            ParamByName('qty').DataType := ftInteger;
            ParamByName('dl').DataType := ftDate;
            ParamByName('st').DataType := ftString;

            ParamByName('pid').Value := iProductID;
            ParamByName('sid').Value := iSupplierID;
            ParamByName('qty').Value := spnOrdQty.Value;
            ParamByName('dl').Value  := dtpDeadline.Date;
            ParamByName('st').Value  := cmbOrdStatus.Text;

            if bEditMode then
              begin
                ParamByName('oid').DataType := ftInteger;
                ParamByName('oid').Value := iCurrentID;
              end;
          end;
            dmFashionFlow.qryReport.ExecSQL;
      end;

    if bEditMode then
      WriteToLog('ORDER_EDIT',
        'OrderID=' + IntToStr(iCurrentID) +
        ' | ' + objOrder.GetStatusSummary)
    else
      WriteToLog('ORDER_ADD',
        'New production order added: ' + objOrder.GetStatusSummary);

    RefreshGrid;
    HideInputPanel;
    ShowMessage('Order saved successfully.');

  except
    on E: Exception do
      ShowError('Save failed: ' + E.Message);
  end;

end;

procedure TfrmProduction.CheckOverdueWarning;
var
  iOverdue  : Integer;
  sStatus   : String;
  dtNow     : TDateTime;
  dtDeadl   : TDateTime;
  iBookmark : Integer;
begin
  iOverdue := 0;
  dtNow    := Now;

  try
    {Save the current position so we can return to it}
    dmFashionFlow.qryProduction.First;

    while not dmFashionFlow.qryProduction.EOF do
      begin
        sStatus := dmFashionFlow.qryProduction.FieldByName('Status').AsString;

        if (sStatus <> 'Complete') and (sStatus <> 'Cancelled') then
          begin
            try
              dtDeadl := dmFashionFlow.qryProduction.FieldByName('DeadlineDate').AsDateTime;
              if dtNow > dtDeadl then
                Inc(iOverdue);
            except
            end;
          end;

        dmFashionFlow.qryProduction.Next;
      end;

    dmFashionFlow.qryProduction.First;
  except
  end;

  if iOverdue > 0 then
    begin
      lblOverdueWarning.Caption :='  WARNING: ' + IntToStr(iOverdue) +
            ' overdue order(s) — highlighted in red.';
      lblOverdueWarning.Visible := True;
    end
  else
    lblOverdueWarning.Visible := False;

end;

procedure TfrmProduction.ClearError;
begin
  lblOrdValid.Caption := '';
  lblOrdValid.Visible := False;
end;

procedure TfrmProduction.ClearInputFields;
begin
  if cmbOrdProduct.Items.Count  > 0 then
    cmbOrdProduct.ItemIndex  := 0;
  if cmbOrdSupplier.Items.Count > 0 then
    cmbOrdSupplier.ItemIndex := 0;
  if cmbOrdStatus.Items.Count   > 0 then
    cmbOrdStatus.ItemIndex   := 0;

  spnOrdQty.Value  := 100;
  dtpDeadline.Date := Now + 30;  {default deadline 30 days from today}
  ClearError;
end;

procedure TfrmProduction.cmbStatusFilterChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmProduction.edtSearchProdChange(Sender: TObject);
begin
  RefreshGrid;
end;

procedure TfrmProduction.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(objOrder) then
    FreeAndNil(objOrder);

  if dmFashionFlow.qryProduction.Active then
    dmFashionFlow.qryProduction.Close;

  Action := caFree;
  frmProduction := nil;
end;

procedure TfrmProduction.FormCreate(Sender: TObject);
begin
  bEditMode  := False;
  iCurrentID := 0;
  objOrder     := nil;

  SetLength(arrProductIDs,  0);
  SetLength(arrSupplierIDs, 0);

  {Wire the grid}
  grdProduction.DataSource := dmFashionFlow.srcProduction;

  {Load product and supplier drop-downs for the input panel}
  LoadDropDowns;

  {Load the grid}
  RefreshGrid;

  {Hide input panel at startup}
  HideInputPanel;

  sbrStatus.SimpleText :=
    ' Ready  |  Logged in as: ' + GsActiveUser;
end;

procedure TfrmProduction.FormShow(Sender: TObject);
begin
  cmbStatusFilter.Items.Add('All Statuses');
  cmbStatusFilter.Items.Add('Pending');
  cmbStatusFilter.Items.Add('In Production');
  cmbStatusFilter.Items.Add('QC Hold');
  cmbStatusFilter.Items.Add('Complete');
  cmbStatusFilter.Items.Add('Cancelled');

  cmbOrdStatus.Items.Add('In Production');
  cmbOrdStatus.Items.Add('Pending');
  cmbOrdStatus.Items.Add('Completed');
  cmbOrdStatus.Items.Add('QC Hold');

  cmbStatusFilter.ItemIndex := 0;
  cmbOrdStatus.ItemIndex := 0;
end;

function TfrmProduction.GetSelectedField(sFieldName: String): String;
begin
  Result := '';
  if dmFashionFlow.qryProduction.IsEmpty then
    Exit;

  try
    Result := dmFashionFlow.qryProduction.FieldByName(sFieldName).AsString;
  except
    Result := '';
  end;
end;

function TfrmProduction.GetSelectedID: Integer;
begin
  Result := 0;

  if dmFashionFlow.qryProduction.IsEmpty then
    Exit;

  try
    Result := dmFashionFlow.qryProduction.FieldByName('OrderID').AsInteger;
  except
    Result := 0;
  end;
end;

function TfrmProduction.GetSelectedStatus: String;
begin
  Result := GetSelectedField('Status');
end;

procedure TfrmProduction.grdProductionDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  {Only change colours for unselected rows}
  if NOT (gdSelected in State) then
    begin
      if IsRowOverdue then
        begin
          grdProduction.Canvas.Brush.Color := $00D7D7FA;
          grdProduction.Canvas.Font.Color  := $001A1A7B;
        end
      else
        begin
          grdProduction.Canvas.Brush.Color := clWhite;
          grdProduction.Canvas.Font.Color  := clWindowText;
        end;
    end;

  {grid draws the cell content using colours}
  grdProduction.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TfrmProduction.HideInputPanel;
begin
  pnlOrderInput.Visible := False;
  ClearInputFields;
  iCurrentID := 0;
  if Assigned(objOrder) then
    FreeAndNil(objOrder);
end;

function TfrmProduction.IsRowOverdue: Boolean;
var
  sStatus : String;
  dtDeadl : TDateTime;
begin
  Result := False;

  try
    sStatus := dmFashionFlow.qryProduction.FieldByName('Status').AsString;
    if (sStatus = 'Complete') OR (sStatus = 'Cancelled') then
      Exit;

    dtDeadl := dmFashionFlow.qryProduction.FieldByName('DeadlineDate').AsDateTime;
    Result := Now > dtDeadl;
  except
    Result := False;
  end;

end;

procedure TfrmProduction.LoadDropDowns;
var
  i : Integer;
begin
  {Products}
  cmbOrdProduct.Items.Clear;
  SetLength(arrProductIDs, 0);

  try
    dmFashionFlow.OpenProducts('', '');
    dmFashionFlow.qryProducts.First;
    i := 0;

    while NOT dmFashionFlow.qryProducts.EOF do
      begin
        cmbOrdProduct.Items.Add(dmFashionFlow.qryProducts.FieldByName('ProductName').AsString);

        {Grow the ID array and store product ID}
        SetLength(arrProductIDs, i + 1);
        arrProductIDs[i] :=dmFashionFlow.qryProducts.FieldByName('ProductID').AsInteger;

        Inc(i);
        dmFashionFlow.qryProducts.Next;
      end;

  except
  end;

  if cmbOrdProduct.Items.Count > 0 then
    cmbOrdProduct.ItemIndex := 0;

  {Suppliers}
  cmbOrdSupplier.Items.Clear;
  SetLength(arrSupplierIDs, 0);

  try
    dmFashionFlow.OpenSuppList;
    dmFashionFlow.qrySuppList.First;
    i := 0;

    while NOT dmFashionFlow.qrySuppList.EOF do
      begin
        cmbOrdSupplier.Items.Add(dmFashionFlow.qrySuppList.FieldByName('CompanyName').AsString);

        SetLength(arrSupplierIDs, i + 1);
        arrSupplierIDs[i] :=dmFashionFlow.qrySuppList.FieldByName('SupplierID').AsInteger;

        Inc(i);
        dmFashionFlow.qrySuppList.Next;

      end;

  except
  end;

  if cmbOrdSupplier.Items.Count > 0 then
    cmbOrdSupplier.ItemIndex := 0;

end;

procedure TfrmProduction.RefreshGrid;
var
  sSearch : String;
  sStatus : String;
begin
  sSearch := Trim(edtSearchProd.Text);

  if cmbStatusFilter.ItemIndex <= 0 then
    sStatus := ''
  else
    sStatus := cmbStatusFilter.Text;

  try
    dmFashionFlow.OpenProduction(sSearch, sStatus);

    sbrStatus.SimpleText :=
      ' ' + IntToStr(dmFashionFlow.qryProduction.RecordCount) +
      ' order(s) found  |  Logged in as: ' + GsActiveUser;

    {Check for overdue orders and update the warning label}
    CheckOverdueWarning;

  except
    on E: Exception do
      sbrStatus.SimpleText := ' Error loading orders: ' + E.Message;
  end;
  SetupGridColumns;
end;

procedure TfrmProduction.SetupGridColumns;
begin
  if grdProduction.Columns.Count < 9 then
    Exit;

  grdProduction.Columns[0].Width         := 65;
  grdProduction.Columns[0].Title.Caption := 'Order #';

  grdProduction.Columns[1].Width         := 170;
  grdProduction.Columns[1].Title.Caption := 'Product';

  grdProduction.Columns[2].Width         := 150;
  grdProduction.Columns[2].Title.Caption := 'Supplier';

  grdProduction.Columns[3].Width         := 55;
  grdProduction.Columns[3].Title.Caption := 'Qty';

  grdProduction.Columns[4].Width         := 90;
  grdProduction.Columns[4].Title.Caption := 'Order Date';

  grdProduction.Columns[5].Width         := 90;
  grdProduction.Columns[5].Title.Caption := 'Deadline';

  grdProduction.Columns[6].Width         := 90;
  grdProduction.Columns[6].Title.Caption := 'Completed';

  grdProduction.Columns[7].Width         := 100;
  grdProduction.Columns[7].Title.Caption := 'Status';

  grdProduction.Columns[8].Width         := 160;
  grdProduction.Columns[8].Title.Caption := 'Notes';

end;

procedure TfrmProduction.ShowError(sMsg: String);
begin
  lblOrdValid.Caption := sMsg;
  lblOrdValid.Visible := True;
end;

procedure TfrmProduction.ShowInputPanel(bEdit: Boolean);
begin
  bEditMode             := bEdit;
  pnlOrderInput.Visible := True;

  if bEdit then
    lblOrderTitle.Caption := 'Edit Production Order'
  else
    lblOrderTitle.Caption := 'New Production Order';

  ClearError;
  cmbOrdProduct.SetFocus;
end;

function TfrmProduction.ValidateInputs: Boolean;
begin
  Result := False;
  ClearError;

  if cmbOrdProduct.ItemIndex < 0 then
    begin
      ShowError('Please select a product.');
      cmbOrdProduct.SetFocus;
      Exit;
    end;

  if cmbOrdSupplier.ItemIndex < 0 then
    begin
      ShowError('Please select a supplier.');
      cmbOrdSupplier.SetFocus;
      Exit;
    end;

  if spnOrdQty.Value < 1 then
    begin
      ShowError('Quantity must be at least 1.');
      spnOrdQty.SetFocus;
      Exit;
    end;

  if dtpDeadline.Date <= Today then
    begin
      ShowError('Deadline must be a future date.');
      dtpDeadline.SetFocus;
      Exit;
    end;

  Result := True;
end;

end.
