unit frmDashboard_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls, vcl.Menus,
  uGlobals_u, dmFashionFlow_u;

type
  TfrmDashboard = class(TForm)

    pnlTopBar      : TPanel;
    lblSysName     : TLabel;
    lblWelcome     : TLabel;
    btnLogout      : TButton;
    pnlSidebar     : TPanel;
    lblNavHeader   : TLabel;
    btnNavProducts   : TButton;
    btnNavSuppliers  : TButton;
    btnNavProduction : TButton;
    btnNavQC         : TButton;
    btnNavPricing    : TButton;
    btnNavLogistics  : TButton;
    btnNavReports    : TButton;
    pnlContent     : TPanel;
    lblDashTitle   : TLabel;
    pnlKPI1        : TPanel;
    lblKPI1Val     : TLabel;
    lblKPI1Title   : TLabel;
    pnlKPI2        : TPanel;
    lblKPI2Val     : TLabel;
    lblKPI2Title   : TLabel;
    pnlKPI3        : TPanel;
    lblKPI3Val     : TLabel;
    lblKPI3Title   : TLabel;
    pnlKPI4        : TPanel;
    lblKPI4Val     : TLabel;
    lblKPI4Title   : TLabel;
    pnlChart       : TPanel;
    lblChartTitle  : TLabel;
    pbChart        : TPaintBox;
    sbrStatus      : TStatusBar;
    tmrRefresh     : TTimer;
    tmrClock       : TTimer;
    btnUserMgnt: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pbChartPaint(Sender: TObject);
    procedure btnNavProductsClick(Sender: TObject);
    procedure btnNavSuppliersClick(Sender: TObject);
    procedure btnNavProductionClick(Sender: TObject);
    procedure btnNavQCClick(Sender: TObject);
    procedure btnNavPricingClick(Sender: TObject);
    procedure btnNavLogisticsClick(Sender: TObject);
    procedure btnNavReportsClick(Sender: TObject);
    procedure btnUserMgntClick(Sender: TObject);
    procedure btnLogoutClick(Sender: TObject);
    procedure tmrRefreshTimer(Sender: TObject);
    procedure tmrClockTimer(Sender: TObject);
  private
    sArrData   : array[0..11] of Single;
    sArrLabels : array[0..11] of String;
    procedure LoadKPIs;
    procedure LoadChartData;
    procedure DrawBarChart;
    procedure SetActiveNavButton(btn: TButton);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDashboard: TfrmDashboard;

implementation

{$R *.dfm}

uses
  frmLogin_u, frmProducts_u, frmSuppliers_u, frmProduction_u, frmQualityControl_u,
  frmPricing_u, frmLogistics_u, frmReports_u, frmAdminVerify_u;

{ TfrmDashboard }

procedure TfrmDashboard.btnLogoutClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to log out?',
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  WriteToLog('LOGOUT','User ' + GsActiveUser + ' logged out');
 
  {Clear the session next login will set these again}
  GsActiveUser := '';
  GsUserRole   := '';
 
  {Stop timers}
  tmrRefresh.Enabled := False;
  tmrClock.Enabled   := False;
 
  {Show login and hide dashboard}
  frmLogin.edtUsername.Clear;
  frmLogin.edtPassword.Clear;
  frmLogin.Show;
  Self.Hide;
end;

procedure TfrmDashboard.btnNavLogisticsClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavLogistics);

  if NOT Assigned(frmLogistics) then
    frmLogistics := TfrmLogistics.Create(Application);

  frmLogistics.Show;
  frmLogistics.BringToFront;
end;

procedure TfrmDashboard.btnNavPricingClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavPricing);

  if NOT Assigned(frmPricing) then
    frmPricing := TfrmPricing.Create(Application);

  frmPricing.Show;
  frmPricing.BringToFront;
end;

procedure TfrmDashboard.btnNavProductionClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavProduction);

  if NOT Assigned(frmProduction) then
    frmProduction := TfrmProduction.Create(Application);

  frmProduction.Show;
  frmProduction.BringToFront;
end;

procedure TfrmDashboard.btnNavProductsClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavProducts);

  if NOT Assigned(frmProducts) then
    frmProducts := TfrmProducts.Create(Application);
    
  frmProducts.Show;
  frmProducts.BringToFront;
end;

procedure TfrmDashboard.btnNavQCClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavQC);

  if NOT Assigned(frmQualityControl) then
    frmQualityControl := TfrmQualityControl.Create(Application);

  frmQualityControl.Show;
  frmQualityControl.BringToFront;
end;

procedure TfrmDashboard.btnNavReportsClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavReports);

  if NOT Assigned(frmReports) then
    frmReports := TfrmReports.Create(Application);

  frmReports.Show;
  frmReports.BringToFront;
end;

procedure TfrmDashboard.btnNavSuppliersClick(Sender: TObject);
begin
  SetActiveNavButton(btnNavSuppliers);

  if NOT Assigned(frmSuppliers) then
    frmSuppliers := TfrmSuppliers.Create(Application);
    
  frmSuppliers.Show;
  frmSuppliers.BringToFront;
end;

procedure TfrmDashboard.btnUserMgntClick(Sender: TObject);
begin
  {Double check role}
  if GsUserRole <> 'Admin' then
    begin
      ShowMessage('Access denied. This area is for administrators only.');
      Exit;
    end;
 
  SetActiveNavButton(btnUserMgnt);
 
  if NOT Assigned(frmAdminVerify) then
    frmAdminVerify := TfrmAdminVerify.Create(Application);

  frmAdminVerify.Show;
  frmAdminVerify.BringToFront;
end;

procedure TfrmDashboard.DrawBarChart;
const
  DEPTH    = 12;   {How many pixels deep the 3D effect is }
  MARGIN_L = 44;   {left margin space for Y axis labels }
  MARGIN_B = 32;   {bottom margin space for X axis labels }
  MARGIN_T = 10;   {top margin }
  MARGIN_R = 16;   {right margin }
var
  iBar : Integer;
  fBarW, fGap : Single;
  fX, fY, fH : Single;
  fMax : Single;
  W, H : Integer;
  iGridLine : Integer;
  fGridY : Single;
  aFront, aTop, aSide : TColor;
begin
  W := pbChart.Width;
  H := pbChart.Height;
 
  with pbChart.Canvas do
    begin
      {Background}
      Brush.Color := clWhite;
      FillRect(Rect(0, 0, W, H));
 
      {Find the maximum value for scaling}
      fMax := 1;
      for iBar := 0 to 11 do
        if sArrData[iBar] > fMax then
          fMax := sArrData[iBar];
 
      {Horizontal grid lines}
      Pen.Color   := $00EEEEEE;
      Pen.Width   := 1;
      Font.Name   := 'Arial';
      Font.Size   := 7;
      Font.Color  := $00888888;
      Brush.Style := bsClear;
 
      for iGridLine := 0 to 4 do
        begin
          fGridY := MARGIN_T +(1 - iGridLine / 4) * (H - MARGIN_B - MARGIN_T);
          MoveTo(MARGIN_L, Round(fGridY));
          LineTo(W - MARGIN_R, Round(fGridY));
          {Y axis label }
          TextOut(2, Round(fGridY) - 7,
          IntToStr(Round(iGridLine / 4 * fMax)));
        end;
 
      {Bars}
      fGap  := 4;
      fBarW := (W - MARGIN_L - MARGIN_R - DEPTH - fGap) / 12 - fGap;
 
      for iBar := 0 to 11 do
        begin
          fX := MARGIN_L + iBar * (fBarW + fGap) + fGap;
          fH := (sArrData[iBar] / fMax) * (H - MARGIN_B - MARGIN_T);
          fY := MARGIN_T + (H - MARGIN_B - MARGIN_T) - fH;
 
          {Alternate between two colour schemes for visual variety}
          if iBar mod 2 = 0 then
            begin
              aFront := $00B6752E;  { mid blue  }
              aTop   := $00D0A060;  { light top }
              aSide  := $004E1F79;  { dark side }
            end
          else
            begin
              aFront := $005A6B1A;  { teal      }
              aTop   := $0085A030;  { light top }
              aSide  := $001A4A3D;  { dark side }
            end;
 
          {Front face }
          Brush.Color := aFront;
          Brush.Style := bsSolid;
          Pen.Color   := aFront;
          FillRect(Rect(Round(fX),Round(fY),Round(fX + fBarW), H - MARGIN_B));
 
          {Top face}
          Brush.Color := aTop;
          Pen.Color   := aTop;
          Polygon([Point(Round(fX), Round(fY)), Point(Round(fX) + DEPTH, Round(fY) - DEPTH),
                  Point(Round(fX + fBarW) + DEPTH, Round(fY) - DEPTH),Point(Round(fX + fBarW),
                   Round(fY))]);
 
          {Right side face }
          Brush.Color := aSide;
          Pen.Color   := aSide;
          Polygon([Point(Round(fX + fBarW), Round(fY)),
                  Point(Round(fX + fBarW) + DEPTH,  Round(fY) - DEPTH),
                  Point(Round(fX + fBarW) + DEPTH,  H - MARGIN_B - DEPTH),
                  Point(Round(fX + fBarW), H - MARGIN_B)]);
 
          {Value label above the bar }
          Brush.Style := bsClear;
          Font.Color  := $001F4E79;
          Font.Size   := 7;
          if sArrData[iBar] > 0 then
            TextOut(Round(fX + fBarW / 2) - 6,Round(fY) - DEPTH - 13,
                        IntToStr(Round(sArrData[iBar])));
 
          {X axis label }
          Font.Color := $00555555;
          TextOut(Round(fX + fBarW / 2) - 6,H - MARGIN_B + 4,sArrLabels[iBar]);
        end;
 
      {Axes}
      Pen.Color   := $001F4E79;
      Pen.Width   := 2;
      Brush.Style := bsClear;
      MoveTo(MARGIN_L, MARGIN_T);
      LineTo(MARGIN_L, H - MARGIN_B);
      LineTo(W - MARGIN_R, H - MARGIN_B);
    end;
end;

procedure TfrmDashboard.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
  frmDashboard := nil;
end;

procedure TfrmDashboard.FormCreate(Sender: TObject);
begin
  {Month labels for the chart X-axis}
  sArrLabels[0]  := 'Jan';
  sArrLabels[1]  := 'Feb';
  sArrLabels[2]  := 'Mar';
  sArrLabels[3]  := 'Apr';
  sArrLabels[4]  := 'May';
  sArrLabels[5]  := 'Jun';
  sArrLabels[6]  := 'Jul';
  sArrLabels[7]  := 'Aug';
  sArrLabels[8]  := 'Sep';
  sArrLabels[9]  := 'Oct';
  sArrLabels[10] := 'Nov';
  sArrLabels[11] := 'Dec';

  lblWelcome.Caption := 'Welcome, ' + GsActiveUser + ' | ' + GsUserRole;
  btnUserMgnt.Visible := GsUserRole = 'Admin';

  LoadKPIs;
  LoadChartData;

  tmrRefresh.Enabled := True;
  tmrClock.Enabled := True;

  with sbrStatus do
    begin
      Panels[0].Text := ' Ready';
      Panels[1].Text := ' ' + FormatDateTime('dd/mm/yyyy',Now);
      Panels[2].Text := ' ' + FormatDateTime('hh:nn:ss', Now);
      Panels[3].Text := ' ' + GsActiveUser + ' (' + GsUserRole + ')';
    end;
  WriteToLog('DASHBPARD_OPEN','User ' + GsActiveUser + ' opened dashboard');
end;

procedure TfrmDashboard.LoadChartData;
var
  i, iMon : integer;
begin
  for i := 0 to 11 do
    sArrData[i] := 0;

  with dmFashionFlow do
    begin

      try
        qryChartData.Close;
        qryChartData.SQL.Text := 
                'SELECT MONTH(OrderDate) AS MonthNum, COUNT(*) AS OrderCount ' +
                'FROM tblProductionOrder ' +
                ' WHERE YEAR(OrderDate) = YEAR(Date()) ' +
                'GROUP BY MONTH(OrderDate) ' +
                'ORDER BY MONTH(OrderDate)';
        qryChartData.Open;

        while NOT qryChartData.Eof do
          begin
            iMon := qryChartData.FieldByName('MonthNum').AsInteger - 1;

            if (iMon >= 0) AND (iMon <= 11) then
              sArrData[iMon] := qryChartData.FieldByName('OrderCount').AsFloat;
            qryChartData.Next;
            
          end;
        qryChartData.Close;
      except

      end;

    end;

  pbChart.Repaint;
end;

procedure TfrmDashboard.LoadKPIs;
var
  vResult : Variant;
  dVal : double;
begin
  try
    with dmFashionFlow do
      begin
      {KPI 1 Active production orders}
        vResult := GetScalar(
            'SELECT COUNT(*) FROM tblProductionOrder ' +
            'WHERE Status NOT IN (''Complete'', ''Cancelled'')');

        if NOT VarIsNull(vResult) then
          lblKPI1Val.Caption := IntToStr(Integer(vResult))
        else
          lblKPI1Val.Caption := '0';

      {KPI 2 QC pass rate }
        vResult := GetScalar(
          'SELECT IIF(COUNT(*)=0, 0, ' +
          '  ROUND(SUM(IIF(PassFail=True,1,0)) * 100.0 / COUNT(*), 1)) ' +
          'FROM tblQualityControl');

        if NOT VarIsNull(vResult) then
          lblKPI2Val.Caption := FloatToStrF(Double(vResult), ffFixed, 5, 1) + '%'
        else
          lblKPI2Val.Caption := '0%';

      {KPI 3 Average supplier rating}
        vResult := GetScalar(
          'SELECT ROUND(AVG(Rating * 1.0), 1) ' +
          'FROM tblSupplier ' +
          'WHERE IsActive = True');

        if NOT VarIsNull(vResult) then
          lblKPI3Val.Caption := FloatToStrF(Double(vResult), ffFixed, 3, 1)
        else
          lblKPI3Val.Caption := '0.0';

      {KPI 4 Total production value}
        vResult := GetScalar(
          'SELECT SUM(p.FinalRetailPrice * o.Quantity) ' +
          'FROM tblProductionOrder o ' +
          'INNER JOIN tblPricing p ON o.ProductID = p.ProductID ' +
          'WHERE o.Status NOT IN (''Cancelled'')');

        if NOT VarIsNull(vResult) then
          begin
            dVal := Double(vResult);

            {Format large numbers readably }
            if dVal >= 1000000 then
              lblKPI4Val.Caption := 'R ' + FloatToStrF(dVal / 1000000, ffFixed, 6, 2) + 'M'
            else
              if dVal >= 1000 then
                lblKPI4Val.Caption := 'R ' + FloatToStrF(dVal / 1000, ffFixed, 6, 1) + 'k'
              else
                lblKPI4Val.Caption := 'R ' + FloatToStrF(dVal, ffFixed, 10, 2);
          end
        else
          lblKPI4Val.Caption := 'R 0';

        {Update status bar to show when KPIs were last refreshed }
        sbrStatus.Panels[0].Text :=' KPIs refreshed: ' + FormatDateTime('hh:nn:ss', Now);
      end;

  except
    on E: Exception do
    begin
      {If KPI queries fail}
      lblKPI1Val.Caption := '--';
      lblKPI2Val.Caption := '--';
      lblKPI3Val.Caption := '--';
      lblKPI4Val.Caption := '--';
      sbrStatus.Panels[0].Text := ' KPI error: ' + E.Message;
    end;
  end;
end;


procedure TfrmDashboard.pbChartPaint(Sender: TObject);
begin
  DrawBarChart;
end;

procedure TfrmDashboard.SetActiveNavButton(btn: TButton);
var
  arrBtns : array[0..7] of TButton;
  i : Integer;
begin
  arrBtns[0] := btnNavProducts;
  arrBtns[1] := btnNavSuppliers;
  arrBtns[2] := btnNavProduction;
  arrBtns[3] := btnNavQC;
  arrBtns[4] := btnNavPricing;
  arrBtns[5] := btnNavLogistics;
  arrBtns[6] := btnNavReports;
  arrBtns[7] := btnUserMgnt;

   {Reset all buttons to default sidebar style}
  for i := 0 to 7 do
    begin
      arrBtns[i].Font.Color := $00B8D0E8;  { light blue text }
    end;

  btn.Font.Color := clTeal;
end;

procedure TfrmDashboard.tmrClockTimer(Sender: TObject);
begin
  sbrStatus.Panels[1].Text :=
    ' ' + FormatDateTime('dd/mm/yyyy', Now);

  sbrStatus.Panels[2].Text :=
    ' ' + FormatDateTime('hh:nn:ss', Now);
end;

procedure TfrmDashboard.tmrRefreshTimer(Sender: TObject);
begin
  LoadKPIs;
  LoadChartData;
end;

end.
