unit frmQualityControl_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.Grids, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Samples.Spin, Vcl.DBGrids,
  uGlobals_u, clsQualityCheck_u, dmFashionFlow_u, DateUtils;

type
  TfrmQualityControl = class(TForm)
    pnlTopBar        : TPanel;
    lblFormTitle     : TLabel;
    btnViewMatrix    : TButton;
    btnBack          : TButton;
    pnlOrderSelect   : TPanel;
    grdOrderSel      : TDBGrid;
    pnlQCHistory     : TPanel;
    lblHistTitle     : TLabel;
    grdQCList        : TDBGrid;
    pnlQCInput       : TPanel;
    lblQCInputTitle  : TLabel;
    pnlSelectedOrder : TPanel;
    lblSelectedOrder : TLabel;
    lblResult        : TLabel;
    lblQCValidation : TLabel;
    edtInspector     : TEdit;
    dtpInspDate      : TDateTimePicker;
    spnDefects       : TSpinEdit;
    rdgPassFail      : TRadioGroup;
    chkFollowUp      : TCheckBox;
    memQCNotes       : TMemo;
    btnSaveQC        : TButton;
    pnlQCMatrix      : TPanel;
    lblMatrixTitle   : TLabel;
    sgQCMatrix       : TStringGrid;
    lblPassRate      : TLabel;
    sbrStatus        : TStatusBar;
    lblInspector: TLabel;
    lblInspDate: TLabel;
    lblDefects: TLabel;
    lblNotes: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdOrderSelCellClick(Column: TColumn);
    procedure btnSaveQCClick(Sender: TObject);
    procedure sgQCMatrixDrawCell(Sender: TObject; ACol, ARow: LongInt;
      ARect: TRect; State: TGridDrawState);
    procedure btnViewMatrixClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
    iSelectedOrderID : Integer;
    objQC : TQualityCheck;
    arrQCMatrix : array[0..50, 1..10] of Integer;
    arrOrderIDs : array[0..50] of Integer;
    arrQCLabels : array[1..10] of String;

    procedure LoadOrderSelection;
    procedure LoadQCHistory(iOrderID: Integer);
    procedure LoadQCMatrix;
    procedure DisplayQCMatrix;
    procedure UpdatePassRate;
    function  ValidateInputs: Boolean;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmQualityControl: TfrmQualityControl;

implementation

{$R *.dfm}

const
  COL_WHITE      = clWhite;
  COL_LIGHT_RED  = $00D7D7FA;
  COL_RED_TEXT   = $001A1A7B;
  COL_LIGHT_GRN  = $00D4EDEA;
  COL_TEAL_TEXT  = $005A6B1A;
  COL_LIGHT_GRAY = $00F2F2F2;
  COL_LIGHT_BLUE = $00F0E4D6;
  COL_NAVY       = $00791F4E;
  COL_TEAL       = $005A6B1A;
  COL_RED        = $001A1A7B;

  { TfrmQualityControl }

procedure TfrmQualityControl.btnBackClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmQualityControl.btnSaveQCClick(Sender: TObject);
var
  bPass : Boolean;
begin
  if NOT ValidateInputs then
    Exit;

  bPass := (rdgPassFail.ItemIndex = 0);  {index 0 = PASS, index 1 = FAIL}

  {Create TQualityCheck object}
  if Assigned(objQC) then
    FreeAndNil(objQC);

  {QCID — AutoNumber, 0 for new}
  objQC := TQualityCheck.Create(0,iSelectedOrderID,Trim(edtInspector.Text));

  objQC.DefectsFound := spnDefects.Value;
  objQC.InspectionDate := dtpInspDate.Date;
  objQC.QCNotes := Trim(memQCNotes.Text);
  objQC.FollowUpNeeded := chkFollowUp.Checked;

  { Evaluate Result sets FPassFail based on threshold}
  objQC.EvaluateResult(GiQCThreshold);

  {Show the result label}
  lblResult.Caption := objQC.GetResult;

  if bPass then
    begin
      lblResult.Font.Color := COL_TEAL;
      lblResult.Font.Style := [fsBold];
    end
  else
    begin
      lblResult.Font.Color := COL_RED;
      lblResult.Font.Style := [fsBold];
    end;

  try
    with dmFashionFlow do
      begin
        {Save the inspection record}
        qryReport.Close;
        qryReport.SQL.Text :=
          'INSERT INTO tblQualityControl ' +
          '(OrderID, InspectionDate, Inspector, DefectsFound, ' +
          'PassFail, FollowUpRequired, [Notes]) ' +
          'VALUES ' +
          '  (:oid, :idate, :insp, :def, :pf, :fu, :notes)';

        with qryReport.Parameters do
          begin
          ParamByName('oid').DataType := ftInteger;
            ParamByName('idate').DataType := ftDate;
            ParamByName('insp').DataType := ftString;
            ParamByName('def').DataType := ftInteger;
            ParamByName('pf').DataType := ftBoolean;
            ParamByName('fu').DataType := ftBoolean;
            ParamByName('notes').DataType := ftString;

            ParamByName('oid').Value := iSelectedOrderID;
            ParamByName('idate').Value := dtpInspDate.Date;
            ParamByName('insp').Value := Trim(edtInspector.Text);
            ParamByName('def').Value := spnDefects.Value;
            ParamByName('pf').Value := bPass;
            ParamByName('fu').Value  := chkFollowUp.Checked;
            ParamByName('notes').Value :=Trim(memQCNotes.Text);
          end;

        qryReport.ExecSQL;
      end;

    {If FAIl set production order to QC Hold}
    if not bPass then
      begin
        dmFashionFlow.ExecSQL(
          'UPDATE tblProductionOrder SET Status = ''QC Hold'' ' +
          'WHERE OrderID = ' + IntToStr(iSelectedOrderID));

        WriteToLog('QC_FAIL', 'OrderID=' + IntToStr(iSelectedOrderID) +
          ' FAILED QC — Defects=' + IntToStr(spnDefects.Value) +
          ' Inspector=' + Trim(edtInspector.Text));
      end
    else
      WriteToLog('QC_PASS','OrderID=' + IntToStr(iSelectedOrderID) +
        ' PASSED QC — Defects=' + IntToStr(spnDefects.Value) +
        ' Inspector=' + Trim(edtInspector.Text));

    {Write log file using TQualityCheck.LogToFile}
    objQC.LogToFile(GsLogFilePath);

    {Refresh both grids and the pass rate}
    LoadOrderSelection;
    LoadQCHistory(iSelectedOrderID);
    UpdatePassRate;

    {Show result message}
    If (NOT bPass) then
      ShowMessage('QC Inspection saved.' + #13#10 +'Result: ' + objQC.GetResult +
                   #13#10 + #13#10 +'Production order #' + IntToStr(iSelectedOrderID)
                   +' has been set to QC Hold.')
    else
      ShowMessage('QC Inspection saved.' + #13#10 +'Result: ' + objQC.GetResult);

    {Reset input fields for the next inspection}
    spnDefects.Value    := 0;
    rdgPassFail.ItemIndex := -1;
    chkFollowUp.Checked := False;
    memQCNotes.Clear;
    lblResult.Caption   := '';

  except
    on E: Exception do
      ShowError('Save failed: ' + E.Message);
  end;
end;

procedure TfrmQualityControl.btnViewMatrixClick(Sender: TObject);
begin
  pnlQCMatrix.Visible := NOT pnlQCMatrix.Visible;

  if pnlQCMatrix.Visible then
    begin
      btnViewMatrix.Caption := 'Hide QC Matrix';
      DisplayQCMatrix;
    end
  else
    btnViewMatrix.Caption := 'View QC Matrix';
end;

procedure TfrmQualityControl.ClearError;
begin
  lblQCValidation.Caption := '';
  lblQCValidation.Visible := False;
end;

procedure TfrmQualityControl.DisplayQCMatrix;
var
  i, j     : Integer;
  iNumRows : Integer;
begin
  LoadQCMatrix;

  {Count how many rows actually have data}
  iNumRows := 0;
  for i := 1 to 50 do
    if arrOrderIDs[i] > 0 then
      iNumRows := i
    else if iNumRows > 0 then
      Break;  {stop at first gap after finding data}

  if iNumRows = 0 then
    begin
      sgQCMatrix.RowCount := 2;
      sgQCMatrix.ColCount := 11;
      sgQCMatrix.Cells[0, 0] := 'Order';

      for j := 1 to 10 do
        sgQCMatrix.Cells[j, 0] := arrQCLabels[j];
      sgQCMatrix.Cells[0, 1] := 'No inspections yet';
      Exit;
    end;

  sgQCMatrix.RowCount := iNumRows + 1;
  sgQCMatrix.ColCount := 11;

  {Header row}
  sgQCMatrix.Cells[0, 0] := 'Order';
  for j := 1 to 10 do
    sgQCMatrix.Cells[j, 0] := arrQCLabels[j];

  {Data rows}
  for i := 1 to iNumRows do
    begin
      sgQCMatrix.Cells[0, i] := '#' + IntToStr(arrOrderIDs[i]);

      for j := 1 to 10 do
        begin
          case arrQCMatrix[i, j] of
            0 : sgQCMatrix.Cells[j, i] := '—';
            1 : sgQCMatrix.Cells[j, i] := 'FAIL';
            2 : sgQCMatrix.Cells[j, i] := 'PASS';
          end;
        end;
    end;

end;

procedure TfrmQualityControl.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if Assigned(objQC) then
    FreeAndNil(objQC);

  if dmFashionFlow.qryQC.Active then
    dmFashionFlow.qryQC.Close;

  if dmFashionFlow.qryOrderForQC.Active then
    dmFashionFlow.qryOrderForQC.Close;

  Action := caFree;
  frmQualityControl := nil;
end;

procedure TfrmQualityControl.FormCreate(Sender: TObject);
var
  i, j : Integer;
begin
  iSelectedOrderID := 0;
  objQC := nil;

  {Initialise the 2D QC matrix array and order ID array}
  for i := 0 to 50 do
    begin
      arrOrderIDs[i] := 0;
      for j := 1 to 10 do
        arrQCMatrix[i, j] := 0;
    end;

  {Column headers for the QC matrix 10 inspection categories}
  arrQCLabels[1] := 'Stitching';
  arrQCLabels[2] := 'Colour';
  arrQCLabels[3] := 'Size/Fit';
  arrQCLabels[4] := 'Finish';
  arrQCLabels[5] := 'Hardware';
  arrQCLabels[6] := 'Fabric';
  arrQCLabels[7] := 'Labels';
  arrQCLabels[8] := 'Packaging';
  arrQCLabels[9] := 'Weight';
  arrQCLabels[10] := 'Overall';

  {Wire both grids to their data sources }
  grdOrderSel.DataSource := dmFashionFlow.srcOrderForQC;
  grdQCList.DataSource := dmFashionFlow.srcQC;

  {Hide the matrix panel until the user clicks View QC Matrix }
  pnlQCMatrix.Visible := False;

  {Load orders available for inspection }
  LoadOrderSelection;

  {Load all QC history (iOrderID = 0 means all orders) }
  LoadQCHistory(0);
  SetupGridColumns;
  {Show overall pass rate }
  UpdatePassRate;

  {Set default inspection date to today }
  dtpInspDate.Date := Now;

  {Default inspector name to the logged in user }
  edtInspector.Text := GsActiveUser;

  sbrStatus.SimpleText :=
    ' Ready  |  QC Threshold: ' +
    IntToStr(GiQCThreshold) + ' defects  |  ' +
    'Logged in as: ' + GsActiveUser;

end;

procedure TfrmQualityControl.grdOrderSelCellClick(Column: TColumn);
begin
  if dmFashionFlow.qryOrderForQC.IsEmpty then
    Exit;

  try
    iSelectedOrderID :=dmFashionFlow.qryOrderForQC.FieldByName('OrderID').AsInteger;

    lblSelectedOrder.Caption :='Order #' + IntToStr(iSelectedOrderID) +
      '  —  ' +dmFashionFlow.qryOrderForQC.FieldByName('ProductName').AsString;

    { Load QC history just for this order }
    LoadQCHistory(iSelectedOrderID);

    ClearError;

  except
    iSelectedOrderID         := 0;
    lblSelectedOrder.Caption := 'No order selected';
  end;
end;

procedure TfrmQualityControl.LoadOrderSelection;
begin
  try
    dmFashionFlow.OpenOrdersForQC;

    sbrStatus.SimpleText := ' Orders available for inspection: ' +
                    IntToStr(dmFashionFlow.qryOrderForQC.RecordCount) +
                  '  |  QC Threshold: ' + IntToStr(GiQCThreshold) + ' defects';

  except
    on E: Exception do
      sbrStatus.SimpleText := ' Error loading orders: ' + E.Message;
  end;
end;

procedure TfrmQualityControl.LoadQCHistory(iOrderID: Integer);
begin
   try
    dmFashionFlow.OpenQCHistory(iOrderID);
  except
    { Silently ignore, grid just stays empty }
  end;
end;

procedure TfrmQualityControl.LoadQCMatrix;
var
  i, j         : Integer;
  iOrderID     : Integer;
  iRowIdx      : Integer;
  bFound       : Boolean;
  bPass        : Boolean;
  iOrderCount  : Integer;
begin
   {Step 1 clear both arrays completely }
  for i := 1 to 50 do
    begin
      arrOrderIDs[i] := 0;
      for j := 1 to 10 do
        arrQCMatrix[i, j] := 0;
    end;

  iOrderCount := 0;

  try
    dmFashionFlow.qryQCMatrix.Close;
    dmFashionFlow.qryQCMatrix.SQL.Text :=
      'SELECT QCID, OrderID, PassFail ' +
      'FROM tblQualityControl ' +
      'ORDER BY OrderID, QCID';

    dmFashionFlow.qryQCMatrix.Open;

    while not dmFashionFlow.qryQCMatrix.EOF do
      begin
        iOrderID := dmFashionFlow.qryQCMatrix.FieldByName('OrderID').AsInteger;
        bPass := dmFashionFlow.qryQCMatrix.FieldByName('PassFail').AsBoolean;

        {Step 2 find if this OrderID already has a row }
        iRowIdx := 0;
        bFound  := False;

        for i := 1 to iOrderCount do
          begin
            if arrOrderIDs[i] = iOrderID then
              begin
                iRowIdx := i;
                bFound  := True;
                Break;
              end;
          end;

        {Step 3 if not found, create a new row for this OrderID }
        if not bFound then
          begin
            if iOrderCount < 50 then
              begin
                Inc(iOrderCount);
                arrOrderIDs[iOrderCount] := iOrderID;
                iRowIdx := iOrderCount;
              end;
          end;

        {Step 4 fill the next empty column for this order's row }
        if iRowIdx > 0 then
          begin
            for j := 1 to 10 do
              begin
                if arrQCMatrix[iRowIdx, j] = 0 then
                  begin
                    if bPass then
                      arrQCMatrix[iRowIdx, j] := 2   {2 = PASS }
                    else
                      arrQCMatrix[iRowIdx, j] := 1;  {1 = FAIL }
                    Break;
                  end;
              end;
          end;

        dmFashionFlow.qryQCMatrix.Next;
      end;

    dmFashionFlow.qryQCMatrix.Close;

  except
    on E: Exception do
      begin
        if dmFashionFlow.qryQCMatrix.Active then
          dmFashionFlow.qryQCMatrix.Close;
      end;
  end;
end;

procedure TfrmQualityControl.SetupGridColumns;
begin
  if grdOrderSel.Columns.Count >= 3 then
    begin
      grdOrderSel.Columns[0].Width := 70;
      grdOrderSel.Columns[0].Title.Caption := 'Order #';
      grdOrderSel.Columns[1].Width := 260;
      grdOrderSel.Columns[1].Title.Caption := 'Product Name';
      grdOrderSel.Columns[2].Width := 110;
      grdOrderSel.Columns[2].Title.Caption := 'Status';
    end;

  if grdQCList.Columns.Count >= 8 then
    begin
      grdQCList.Columns[0].Visible := False;
      grdQCList.Columns[1].Width := 70;
      grdQCList.Columns[1].Title.Caption := 'Order #';
      grdQCList.Columns[2].Width := 95;
      grdQCList.Columns[2].Title.Caption := 'Date';
      grdQCList.Columns[3].Width := 120;
      grdQCList.Columns[3].Title.Caption := 'Inspector';
      grdQCList.Columns[4].Width := 65;
      grdQCList.Columns[4].Title.Caption := 'Defects';
      grdQCList.Columns[5].Width := 60;
      grdQCList.Columns[5].Title.Caption := 'Result';
      grdQCList.Columns[6].Width := 75;
      grdQCList.Columns[6].Title.Caption := 'Follow-Up';
      grdQCList.Columns[7].Width := 180;
      grdQCList.Columns[7].Title.Caption := 'Notes';
    end;
end;

procedure TfrmQualityControl.sgQCMatrixDrawCell(Sender: TObject; ACol,
  ARow: LongInt; ARect: TRect; State: TGridDrawState);
var
  sVal : String;
begin
  sVal := sgQCMatrix.Cells[ACol, ARow];

  if (ARow = 0) or (ACol = 0) then
    begin
      { Header row or label column }
      sgQCMatrix.Canvas.Brush.Color := COL_LIGHT_BLUE;
      sgQCMatrix.Canvas.Font.Color  := COL_NAVY;
      sgQCMatrix.Canvas.Font.Style  := [fsBold];
    end
  else
    if sVal = 'PASS' then
      begin
        sgQCMatrix.Canvas.Brush.Color := COL_LIGHT_GRN;
        sgQCMatrix.Canvas.Font.Color  := COL_TEAL_TEXT;
        sgQCMatrix.Canvas.Font.Style  := [fsBold];
      end
    else
      if sVal = 'FAIL' then
        begin
          sgQCMatrix.Canvas.Brush.Color := COL_LIGHT_RED;
          sgQCMatrix.Canvas.Font.Color  := COL_RED_TEXT;
          sgQCMatrix.Canvas.Font.Style  := [fsBold];
        end
      else
        begin
          {Not yet inspected }
          sgQCMatrix.Canvas.Brush.Color := COL_LIGHT_GRAY;
          sgQCMatrix.Canvas.Font.Color  := clGray;
          sgQCMatrix.Canvas.Font.Style  := [];
        end;

  {Fill the cell background }
  sgQCMatrix.Canvas.FillRect(ARect);

  {Draw the text centred in the cell }
  sgQCMatrix.Canvas.TextRect(ARect,ARect.Left + ((ARect.Right - ARect.Left) -
    sgQCMatrix.Canvas.TextWidth(sVal)) div 2,
    ARect.Top  + ((ARect.Bottom -ARect.Top) - sgQCMatrix.Canvas.TextHeight(sVal)) div 2,
    sVal);
end;

procedure TfrmQualityControl.ShowError(sMsg: String);
begin
  lblQCValidation.Caption := sMsg;
  lblQCValidation.Visible := True;
end;

procedure TfrmQualityControl.UpdatePassRate;
var
  vRate : Variant;
begin
  try
    vRate := dmFashionFlow.GetScalar(
      'SELECT IIF(COUNT(*) = 0, 0, ' +
      '  ROUND(SUM(IIF(PassFail = True, 1, 0)) * 100.0 / COUNT(*), 1)) ' +
      'FROM tblQualityControl');

    if NOT VarIsNull(vRate) then
      lblPassRate.Caption :=
        '  Overall QC Pass Rate: ' +
        FloatToStrF(Double(vRate), ffFixed, 5, 1) + '%' +
        '  |  Defect Threshold: ' + IntToStr(GiQCThreshold) +
        '  |  ' + GsCurrencySymbol + ' = ZAR'
    else
      lblPassRate.Caption :=
        '  Overall QC Pass Rate: --  |  ' +
        'Defect Threshold: ' + IntToStr(GiQCThreshold);

  except
    lblPassRate.Caption := '  Pass rate unavailable.';
  end;

end;

function TfrmQualityControl.ValidateInputs: Boolean;
begin
  Result := False;
  ClearError;

  {An order must be selected in the top grid }
  if iSelectedOrderID = 0 then
    begin
      ShowError(
        'Please select an order from the grid above before saving.');
      Exit;
    end;

  {Inspector name is required }
  if Trim(edtInspector.Text) = '' then
    begin
      ShowError('Inspector name is required.');
      edtInspector.SetFocus;
      Exit;
    end;

  {Inspection date cannot be in the future }
  if dtpInspDate.Date > Today then
    begin
      ShowError('Inspection date cannot be in the future.');
      dtpInspDate.SetFocus;
      Exit;
    end;

  {PASS or FAIL must be selected }
  if rdgPassFail.ItemIndex < 0 then
    begin
      ShowError('Please select PASS or FAIL.');
      Exit;
    end;

  {Defect count must make sense cannot PASS with more defects than threshold }
  if (rdgPassFail.ItemIndex = 0) AND
     (spnDefects.Value > GiQCThreshold) then
    begin
      ShowError(
        'Cannot mark as PASS with ' + IntToStr(spnDefects.Value) +
        ' defects.' + #13#10 +
        'The QC threshold is ' + IntToStr(GiQCThreshold) + ' defects.' + #13#10 +
        'Please select FAIL or reduce the defect count.');
      Exit;
    end;

  Result := True;
end;

end.
