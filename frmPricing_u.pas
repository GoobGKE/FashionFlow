unit frmPricing_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,Data.Win.ADODB, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, clsGarment_u,dmFashionFlow_u,uGlobals_u, Math;

type
  TfrmPricing = class(TForm)
    pnlTopBar       : TPanel;
    lblFormTitle    : TLabel;
    btnExport       : TButton;
    btnBack         : TButton;
    grdPricing      : TDBGrid;
    pnlPriceChart   : TPanel;
    lblChartTitle   : TLabel;
    pbCostPie       : TPaintBox;
    pnlPricingInput : TPanel;
    lblPricingTitle : TLabel;
    lblProdSel      : TLabel;
    lblRawCost      : TLabel;
    lblOverheadCost  : TLabel;
    lblMarkupPct     : TLabel;
    lblPricingValidation  : TLabel;
    cmbProductSel   : TComboBox;
    edtRawCost      : TEdit;
    edtLabourCost   : TEdit;
    edtOverhead     : TEdit;
    edtMarkup       : TEdit;
    pnlCalcResult   : TPanel;
    lblTotalCostLbl : TLabel;
    lblTotalCost    : TLabel;
    lblRetailLbl    : TLabel;
    lblRetailPrice  : TLabel;
    btnCalculate    : TButton;
    btnSavePrice    : TButton;
    sbrStatus       : TStatusBar;
    lblDiscountlbl: TLabel;
    lblDiscounted: TLabel;
    lblDiscountAdd: TLabel;
    edtDiscount: TEdit;
    rdgDiscType: TRadioGroup;
    btnApplyDiscount: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cmbProductSelChange(Sender: TObject);
    procedure btnCalculateClick(Sender: TObject);
    procedure btnApplyDiscountClick(Sender: TObject);
    procedure btnSavePriceClick(Sender: TObject);
    procedure pbCostPiePaint(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure NumericKeyPress(Sender: TObject; var Key: Char);
    procedure btnBackClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    objGarment : TGarment;
    iCurrentProdID : Integer;
    bRecordExists  : Boolean;
    FArrPieVals    : array[0..3] of Double;
    FArrPieLabels  : array[0..3] of String;
    arrProductIDs  : array of Integer;
    procedure LoadProducts;
    procedure LoadExistingPricing;
    procedure RefreshGrid;
    function  ValidateInputs: Boolean;
    procedure DrawPieChart;
    procedure ExportToTextFile;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPricing: TfrmPricing;

implementation

{$R *.dfm}

const
  COL_WHITE     = clWhite;
  COL_LIGHT_RED = $00D7D7FA;
  COL_NAVY      = $00791F4E;
  COL_TEAL      = $005A6B1A;


  PIE_COLS : array[0..3] of TColor = (
    $00B6752E,  { mid blue}
    $005A6B1A,  { teal }
    $00004B7D,  { amber }
    $005A234A   { purple});

procedure TfrmPricing.btnApplyDiscountClick(Sender: TObject);
var
  dDiscVal  : Double;
  dDisc     : Double;
begin
  if not Assigned(objGarment) then
    begin
      ShowError('Please click Calculate first before applying a discount.');
      Exit;
    end;

  if not TryStrToFloat(edtDiscount.Text, dDiscVal) OR (dDiscVal <= 0) then
    begin
      ShowError('Please enter a valid discount value greater than 0.');
      edtDiscount.SetFocus;
      Exit;
    end;

  ClearError;

  if rdgDiscType.ItemIndex = 0 then
    begin
      {Percentage overload: ApplyDiscount(rPercent: Real) }
      objGarment.ApplyDiscount(dDiscVal);  { e.g. 10.0 = 10% off }
      dDisc := objGarment.RetailPrice;

      lblDiscounted.Caption :=GsCurrencySymbol + ' ' +FloatToStrF(dDisc, ffFixed, 10, 2) +
        '  (' + FloatToStrF(dDiscVal, ffFixed, 4, 1) + '% off)';
    end
  else
    begin
      {Fixed amount overload: ApplyDiscount(cAmount: Currency)}
      objGarment.ApplyDiscount(Currency(dDiscVal));  { e.g. 50.00 = R50 off }
      dDisc := objGarment.RetailPrice;

      lblDiscounted.Caption :=GsCurrencySymbol + ' ' +FloatToStrF(dDisc, ffFixed, 10, 2) +
        '  (' + GsCurrencySymbol + FloatToStrF(dDiscVal, ffFixed, 8, 2) + ' off)';
    end;
end;

procedure TfrmPricing.btnBackClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmPricing.btnCalculateClick(Sender: TObject);
var
  dRaw, dLab, dOver, dMark : Double;
  dTotal, dRetail           : Double;
begin
  if NOT ValidateInputs then
    Exit;

  TryStrToFloat(edtRawCost.Text, dRaw);
  TryStrToFloat(edtLabourCost.Text, dLab);
  TryStrToFloat(edtOverhead.Text,dOver);
  TryStrToFloat(edtMarkup.Text, dMark);

  {Create TGarment object with the cost values}
  if Assigned(objGarment) then
    FreeAndNil(objGarment);
  objGarment := TGarment.Create(iCurrentProdID,cmbProductSel.Text,'', '');

  objGarment.RawCost    := dRaw;
  objGarment.LabourCost := dLab;
  objGarment.Overhead   := dOver;
  objGarment.Markup     := dMark;

  {CalculateCost sets oGarment.RetailPrice internally}
  objGarment.CalculateCost;

  dTotal  := dRaw + dLab + dOver;
  dRetail := objGarment.RetailPrice;

  {Update result labels}
  lblTotalCost.Caption :=
    GsCurrencySymbol + ' ' +
    FloatToStrF(dTotal, ffFixed, 10, 2);

  lblRetailPrice.Caption :=
    GsCurrencySymbol + ' ' +
    FloatToStrF(dRetail, ffFixed, 10, 2);

  lblDiscounted.Caption :=
    GsCurrencySymbol + ' ' +
    FloatToStrF(dRetail, ffFixed, 10, 2);

  FArrPieVals[0] := dRaw;
  FArrPieVals[1] := dLab;
  FArrPieVals[2] := dOver;
  FArrPieVals[3] := dRetail - dTotal;

  {Redraw the pie chart with new values }
  pbCostPie.Repaint;

  lblChartTitle.Caption :=
    'Cost Breakdown — ' + cmbProductSel.Text;

  sbrStatus.SimpleText :=
    ' Calculated: Total cost = ' + GsCurrencySymbol +
    FloatToStrF(dTotal, ffFixed, 10, 2) +
    '  |  Retail price = ' + GsCurrencySymbol +
    FloatToStrF(dRetail, ffFixed, 10, 2);
end;

procedure TfrmPricing.btnExportClick(Sender: TObject);
begin
   ExportToTextFile;
end;

procedure TfrmPricing.btnSavePriceClick(Sender: TObject);
var
  dRaw, dLab, dOver, dMark, dRetail : Double;
  sSQL                               : String;
begin
  if NOT ValidateInputs then
    Exit;

  {Calculate first if TGarment not yet created }
  if NOT Assigned(objGarment) then
    btnCalculateClick(Sender);

  if NOT Assigned(objGarment) then
  begin
    ShowError('Calculation failed. Please check input values.');
    Exit;
  end;

  TryStrToFloat(edtRawCost.Text, dRaw);
  TryStrToFloat(edtLabourCost.Text, dLab);
  TryStrToFloat(edtOverhead.Text, dOver);
  TryStrToFloat(edtMarkup.Text, dMark);
  dRetail := objGarment.RetailPrice;

  if bRecordExists then
    sSQL :=
      'UPDATE tblPricing SET ' +
      ' RawMaterialCost = :r,  ' +
      ' LabourCost      = :l,  ' +
      ' OverheadCost    = :o,  ' +
      ' MarkupPercent   = :m,  ' +
      ' FinalRetailPrice= :rp, ' +
      ' LastUpdated     = Now()' +
      'WHERE ProductID = :pid'
  else
    sSQL :=
      'INSERT INTO tblPricing ' +
      '  (ProductID, RawMaterialCost, LabourCost, OverheadCost, ' +
      '   MarkupPercent, FinalRetailPrice, LastUpdated) ' +
      'VALUES ' +
      '  (:pid, :r, :l, :o, :m, :rp, Now())';

  try
    with dmFashionFlow do
      begin
        qryReport.Close;
        qryReport.SQL.Text := sSQL;

        with qryReport.Parameters do
          begin
            ParamByName('pid').DataType := ftInteger;
            ParamByName('r').DataType := ftFloat;
            ParamByName('l').DataType := ftFloat;
            ParamByName('o').DataType := ftFloat;
            ParamByName('m').DataType := ftFloat;
            ParamByName('rp').DataType := ftFloat;

            ParamByName('pid').Value := iCurrentProdID;
            ParamByName('r').Value := dRaw;
            ParamByName('l').Value := dLab;
            ParamByName('o').Value := dOver;
            ParamByName('m').Value := dMark;
            ParamByName('rp').Value := dRetail;
          end;

        qryReport.ExecSQL;
      end;

    {After first save, subsequent saves are updates }
    bRecordExists := True;

    WriteToLog('PRICE_SAVE',
      'ProductID=' + IntToStr(iCurrentProdID) +
      ' (' + cmbProductSel.Text + ')' +
      ' retail price set to ' + GsCurrencySymbol +
      FloatToStrF(dRetail, ffFixed, 10, 2));

    RefreshGrid;

    ShowMessage('Pricing saved successfully.' + #13#10 +
      'Retail price: ' + GsCurrencySymbol + ' ' +
      FloatToStrF(dRetail, ffFixed, 10, 2));

  except
    on E: Exception do
      ShowError('Save failed: ' + E.Message);
  end;
end;

procedure TfrmPricing.ClearError;
begin
  lblPricingValidation.Caption := '';
  lblPricingValidation.Visible := False;
  edtRawCost.Color := COL_WHITE;
  edtLabourCost.Color := COL_WHITE;
  edtOverhead.Color := COL_WHITE;
  edtMarkup.Color := COL_WHITE;
end;

procedure TfrmPricing.cmbProductSelChange(Sender: TObject);
begin
  ClearError;
  LoadExistingPricing;
end;

procedure TfrmPricing.DrawPieChart;
var
  i          : Integer;
  fTotal     : Double;
  fStart     : Double;
  fSweep     : Double;
  cx, cy, r  : Integer;
  lx, ly     : Integer;
  W, H       : Integer;
  sLegend    : String;
begin
  W := pbCostPie.Width;
  H := pbCostPie.Height;

  {Clear the background }
  pbCostPie.Canvas.Brush.Color := COL_WHITE;
  pbCostPie.Canvas.FillRect(Rect(0, 0, W, H));

  {Calculate total for percentage check }
  fTotal := 0;
  for i := 0 to 3 do
    fTotal := fTotal + FArrPieVals[i];

  if fTotal <= 0 then
    begin
      { No data yet show a placeholder message }
      pbCostPie.Canvas.Font.Name  := 'Arial';
      pbCostPie.Canvas.Font.Size  := 9;
      pbCostPie.Canvas.Font.Color := $00888888;
      pbCostPie.Canvas.Brush.Style := bsClear;
      pbCostPie.Canvas.TextOut(
        16, H div 2 - 8,
        'Select a product and click Calculate to see the cost breakdown.');
      Exit;
    end;

  { Pie centre and radius leave room on the right for the legend }
  cx := (W - 200) div 2;
  cy := H div 2;
  r  := min(cx - 10, cy - 10);

  {Draw each segment }
  fStart := -PI / 2;  {Start at the top (12 o''clock) }

  for i := 0 to 3 do
    begin
      fSweep := (FArrPieVals[i] / fTotal) * 2 * PI;

      pbCostPie.Canvas.Brush.Color := PIE_COLS[i];
      pbCostPie.Canvas.Pen.Color   := COL_WHITE;
      pbCostPie.Canvas.Pen.Width   := 2;

      {bounding rectangle and two points that define the start and end angles }
      pbCostPie.Canvas.Pie(
        cx - r, cy - r, cx + r, cy + r,
        cx + Round(r * Cos(fStart + fSweep)),
        cy + Round(r * Sin(fStart + fSweep)),
        cx + Round(r * Cos(fStart)),
        cy + Round(r * Sin(fStart)));

      fStart := fStart + fSweep;
    end;

  {Legend}
  lx := cx + r + 20;
  ly := cy - 60;

  pbCostPie.Canvas.Font.Name  := 'Arial';
  pbCostPie.Canvas.Font.Size  := 9;
  pbCostPie.Canvas.Pen.Width  := 1;
  pbCostPie.Canvas.Brush.Style := bsSolid;

  for i := 0 to 3 do
    begin
      {Colour swatch }
      pbCostPie.Canvas.Brush.Color := PIE_COLS[i];
      pbCostPie.Canvas.Pen.Color   := PIE_COLS[i];
      pbCostPie.Canvas.FillRect(
        Rect(lx, ly + i * 28, lx + 16, ly + i * 28 + 16));

      {Label name and value }
      sLegend := FArrPieLabels[i] + ' (' + GsCurrencySymbol + ' ' +
        FloatToStrF(FArrPieVals[i], ffFixed, 8, 2) + ')';

      pbCostPie.Canvas.Brush.Color := COL_WHITE;
      pbCostPie.Canvas.Brush.Style := bsClear;
      pbCostPie.Canvas.Font.Color  := clWindowText;
      pbCostPie.Canvas.TextOut(
        lx + 22, ly + i * 28 + 1, sLegend);
    end;

end;

procedure TfrmPricing.ExportToTextFile;
var
  f        : TextFile;
  sFile    : String;
  dTotal   : Double;
  dAvg     : Double;
  iCount   : Integer;
begin
  sFile := GsExportPath + 'pricing_report_' +
    FormatDateTime('yyyymmdd', Now) + '.txt';

  try
    AssignFile(f, sFile);
    Rewrite(f);  { Rewrite overwrites any existing file }

    {Header }
    WriteLn(f, String.Create('=', 62));
    WriteLn(f, 'FASHIONFLOW — PRICING REPORT');
    WriteLn(f, 'Generated : ' +
      FormatDateTime('dd/mm/yyyy hh:nn:ss', Now));
    WriteLn(f, 'Generated by: ' + GsActiveUser);
    WriteLn(f, String.Create('=', 62));
    WriteLn(f, '');
    WriteLn(f, Format('%-28s %10s %7s %12s',
      ['Product Name', 'Total Cost', 'Markup', 'Retail Price']));
    WriteLn(f, String.Create('-', 62));

    {Data rows}
    iCount := 0;
    dTotal := 0;
    dAvg   := 0;

    dmFashionFlow.OpenPricing;
    dmFashionFlow.qryPricing.First;

    while NOT dmFashionFlow.qryPricing.EOF do
      begin
        WriteLn(f, Format('%-28s %s%-9s %s%-5s %s%s',
          [
            Copy(dmFashionFlow.qryPricing.FieldByName('ProductName').AsString, 1, 27),
            GsCurrencySymbol,

            FloatToStrF(
              dmFashionFlow.qryPricing.FieldByName('RawMaterialCost').AsFloat +
              dmFashionFlow.qryPricing.FieldByName('LabourCost').AsFloat +
              dmFashionFlow.qryPricing.FieldByName('OverheadCost').AsFloat,
              ffFixed, 8, 2),
            '',

            FloatToStrF(
              dmFashionFlow.qryPricing.FieldByName('MarkupPercent').AsFloat,
              ffFixed, 4, 0) + '%',
            GsCurrencySymbol,

            FloatToStrF(
              dmFashionFlow.qryPricing.FieldByName('FinalRetailPrice').AsFloat,
              ffFixed, 10, 2)
          ]));

        dTotal := dTotal + dmFashionFlow.qryPricing.FieldByName('FinalRetailPrice').AsFloat;

        Inc(iCount);
        dmFashionFlow.qryPricing.Next;
      end;

    {Footer}
    WriteLn(f, String.Create('-', 62));
    WriteLn(f, '');
    WriteLn(f, 'Total products priced : ' + IntToStr(iCount));

    if iCount > 0 then
      dAvg := dTotal / iCount;

    WriteLn(f, 'Average retail price  : ' + GsCurrencySymbol + ' ' +
      FloatToStrF(dAvg, ffFixed, 10, 2));
    WriteLn(f, '');
    WriteLn(f, String.Create('=', 62));
    WriteLn(f, 'END OF REPORT');

    CloseFile(f);

    WriteToLog('REPORT_EXPORT',
      'Pricing report exported to: ' + sFile +
      ' by ' + GsActiveUser);

    ShowMessage('Report exported successfully.' + #13#10 +
      'File saved to:' + #13#10 + sFile);

  except
    on E: Exception do
      ShowMessage('Export failed: ' + E.Message);
  end;

end;

procedure TfrmPricing.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(objGarment) then
    FreeAndNil(objGarment);

  if dmFashionFlow.qryPricing.Active then
    dmFashionFlow.qryPricing.Close;
  Action := caFree;
  frmPricing := nil;
end;

procedure TfrmPricing.FormCreate(Sender: TObject);
begin
  objGarment       := nil;
  iCurrentProdID := 0;
  bRecordExists  := False;

  {Pie chart data initialised to zero}
  FArrPieVals[0]   := 0; FArrPieVals[1]   := 0;
  FArrPieVals[2]   := 0; FArrPieVals[3]   := 0;
  FArrPieLabels[0] := 'Raw Material';
  FArrPieLabels[1] := 'Labour';
  FArrPieLabels[2] := 'Overhead';
  FArrPieLabels[3] := 'Markup';

  SetLength(arrProductIDs, 0);

  {Wire grid}
  grdPricing.DataSource := dmFashionFlow.srcPricing;

  {Populate product dropdown}
  LoadProducts;

  {Load the pricing grid }
  RefreshGrid;

  {Default markup to the global default }
  edtMarkup.Text := FloatToStrF(GrMarkupDefault, ffFixed, 5, 1);

  sbrStatus.SimpleText :=
    ' Ready  |  Default markup: ' +
    FloatToStrF(GrMarkupDefault, ffFixed, 5, 1) + '%  |  ' +
    'Logged in as: ' + GsActiveUser;
end;

procedure TfrmPricing.FormShow(Sender: TObject);
begin
  rdgDiscType.Items.Add('Percentage (%)');
  rdgDiscType.Items.Add('Fixed Amount (ZAR)');
  rdgDiscType.ItemIndex := 0;

  cmbProductSel.ItemIndex := 0;
  LoadExistingPricing;
end;

procedure TfrmPricing.LoadExistingPricing;
var
  iIdx                          : Integer;
  dRaw, dLab, dOver, dMark     : Double;
  dTotal                        : Double;
begin
  iCurrentProdID := 0;
  bRecordExists  := False;

  iIdx := cmbProductSel.ItemIndex;
  if (iIdx < 0) OR (iIdx >= Length(arrProductIDs)) then
    Exit;

  iCurrentProdID := arrProductIDs[iIdx];
  bRecordExists  := dmFashionFlow.PricingRecordExists(iCurrentProdID);

  if bRecordExists then
    begin
      try
        dmFashionFlow.OpenPricing;
        dmFashionFlow.qryPricing.First;

        while NOT dmFashionFlow.qryPricing.EOF do
          begin
            if dmFashionFlow.qryPricing.FieldByName('ProductID').AsInteger =
               iCurrentProdID then
              begin
                edtRawCost.Text :=
                  FloatToStrF(dmFashionFlow.qryPricing.FieldByName('RawMaterialCost').AsFloat,
                    ffFixed, 10, 2);

                edtLabourCost.Text :=
                  FloatToStrF(dmFashionFlow.qryPricing.FieldByName('LabourCost').AsFloat,
                    ffFixed, 10, 2);

                edtOverhead.Text :=
                  FloatToStrF(dmFashionFlow.qryPricing.FieldByName('OverheadCost').AsFloat,
                    ffFixed, 10, 2);

                edtMarkup.Text :=
                  FloatToStrF(dmFashionFlow.qryPricing.FieldByName('MarkupPercent').AsFloat,
                    ffFixed, 5, 1);

                lblRetailPrice.Caption :='R ' + FloatToStrF(
                    dmFashionFlow.qryPricing.FieldByName('FinalRetailPrice').AsFloat,
                    ffFixed, 10, 2);
                Break;
              end;
            dmFashionFlow.qryPricing.Next;
          end;

        {Update pie chart with loaded values}
        TryStrToFloat(edtRawCost.Text, dRaw);
        TryStrToFloat(edtLabourCost.Text, dLab);
        TryStrToFloat(edtOverhead.Text, dOver);
        TryStrToFloat(edtMarkup.Text, dMark);

        dTotal := dRaw + dLab + dOver;

        FArrPieVals[0] := dRaw;
        FArrPieVals[1] := dLab;
        FArrPieVals[2] := dOver;
        FArrPieVals[3] := dTotal * (dMark / 100);

        lblTotalCost.Caption := 'R ' + FloatToStrF(dTotal,  ffFixed, 10, 2);
        lblRetailPrice.Caption := 'R ' + FloatToStrF(dTotal * (1 + dMark/100), ffFixed, 10, 2);
        lblChartTitle.Caption := 'Cost Breakdown — ' + cmbProductSel.Text;
        pbCostPie.Repaint;

      except
      end;
    end
  else
    begin
      {No existing record, reset fields and clear pie }
      edtRawCost.Text    := '0.00';
      edtLabourCost.Text := '0.00';
      edtOverhead.Text   := '0.00';
      edtMarkup.Text     := FloatToStrF(GrMarkupDefault, ffFixed, 5, 1);

      lblRetailPrice.Caption := 'R 0.00';
      lblTotalCost.Caption   := 'R 0.00';

      FArrPieVals[0] := 0; FArrPieVals[1] := 0;
      FArrPieVals[2] := 0; FArrPieVals[3] := 0;

      lblChartTitle.Caption := 'Cost Breakdown — fill in costs and click Calculate';
      pbCostPie.Repaint;
    end;
end;

procedure TfrmPricing.LoadProducts;
var
  i : Integer;
begin
  cmbProductSel.Items.Clear;
  SetLength(arrProductIDs, 0);
  i := 0;

  try
    dmFashionFlow.OpenProducts('', '');
    dmFashionFlow.qryProducts.First;

    while NOT dmFashionFlow.qryProducts.EOF do
      begin
        cmbProductSel.Items.Add(
          dmFashionFlow.qryProducts.FieldByName('ProductName').AsString);

        SetLength(arrProductIDs, i + 1);
        arrProductIDs[i] :=
          dmFashionFlow.qryProducts.FieldByName('ProductID').AsInteger;

        Inc(i);
        dmFashionFlow.qryProducts.Next;
      end;
  except
  end;

  if cmbProductSel.Items.Count > 0 then
    cmbProductSel.ItemIndex := 0;
end;

procedure TfrmPricing.NumericKeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in ['0'..'9', '.', #8]) then
    Key := #0;
end;

procedure TfrmPricing.pbCostPiePaint(Sender: TObject);
begin
  DrawPieChart
end;

procedure TfrmPricing.RefreshGrid;
begin
   try
    dmFashionFlow.OpenPricing;
    sbrStatus.SimpleText :=
      ' ' + IntToStr(dmFashionFlow.qryPricing.RecordCount) +
      ' pricing record(s)  |  Logged in as: ' + GsActiveUser;
  except
    on E: Exception do
      sbrStatus.SimpleText := ' Error loading pricing: ' + E.Message;
  end;
  SetupGridColumns;
end;

procedure TfrmPricing.SetupGridColumns;
begin
  if grdPricing.Columns.Count < 10 then
    Exit;

  grdPricing.Columns[0].Width         := 200;
  grdPricing.Columns[0].Title.Caption := 'Product Name';

  grdPricing.Columns[1].Width         := 90;
  grdPricing.Columns[1].Title.Caption := 'Category';

  grdPricing.Columns[2].Visible       := False;
  grdPricing.Columns[3].Visible       := False;

  grdPricing.Columns[4].Width         := 110;
  grdPricing.Columns[4].Title.Caption := 'Raw Material (R)';

  grdPricing.Columns[5].Width         := 90;
  grdPricing.Columns[5].Title.Caption := 'Labour (R)';

  grdPricing.Columns[6].Width         := 90;
  grdPricing.Columns[6].Title.Caption := 'Overhead (R)';

  grdPricing.Columns[7].Width         := 75;
  grdPricing.Columns[7].Title.Caption := 'Markup %';

  grdPricing.Columns[8].Width         := 110;
  grdPricing.Columns[8].Title.Caption := 'Retail Price (R)';

  grdPricing.Columns[9].Width         := 90;
  grdPricing.Columns[9].Title.Caption := 'Last Updated';
end;

procedure TfrmPricing.ShowError(sMsg: String);
begin
  lblPricingValidation.Caption := sMsg;
  lblPricingValidation.Visible := True;
end;

function TfrmPricing.ValidateInputs: Boolean;
var
  dRaw, dLab, dOver, dMark : Double;
begin
  Result := False;
  ClearError;

  if cmbProductSel.ItemIndex < 0 then
    begin
      ShowError('Please select a product.');
      cmbProductSel.SetFocus;
      Exit;
    end;

  if iCurrentProdID = 0 then
    begin
      ShowError('Product ID could not be resolved. Please re-select.');
      Exit;
    end;

  if NOT TryStrToFloat(edtRawCost.Text, dRaw) OR (dRaw < 0) then
    begin
      ShowError('Raw material cost must be a number greater than or equal to 0.');
      edtRawCost.Color := COL_LIGHT_RED;
      edtRawCost.SetFocus;
      Exit;
    end;

  if NOT TryStrToFloat(edtLabourCost.Text, dLab) OR (dLab < 0) then
    begin
      ShowError('Labour cost must be a number greater than or equal to 0.');
      edtLabourCost.Color := COL_LIGHT_RED;
      edtLabourCost.SetFocus;
      Exit;
    end;

  if NOT TryStrToFloat(edtOverhead.Text, dOver) OR (dOver < 0) then
    begin
      ShowError('Overhead must be a number greater than or equal to 0.');
      edtOverhead.Color := COL_LIGHT_RED;
      edtOverhead.SetFocus;
      Exit;
    end;

  if NOT TryStrToFloat(edtMarkup.Text, dMark) OR (dMark < 0) or (dMark > 500) then
    begin
      ShowError('Markup % must be between 0 and 500.');
      edtMarkup.Color := COL_LIGHT_RED;
      edtMarkup.SetFocus;
      Exit;
    end;

  Result := True;
end;

end.
