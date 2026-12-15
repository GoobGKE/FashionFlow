unit dmFashionFlow_u;

interface

uses
  System.SysUtils, System.Classes, DB, ADODB, uGlobals_u;

type
  TdmFashionFlow = class(TDataModule)
    conFashionFlow: TADOConnection;
    qryLogin: TADOQuery;
    qryProducts: TADOQuery;
    qryCollection: TADOQuery;
    srcProducts: TDataSource;
    srcCollection: TDataSource;
    qrySuppliers: TADOQuery;
    srcSuppliers: TDataSource;
    qrySuppList: TADOQuery;
    srcSuppList: TDataSource;
    qryProduction: TADOQuery;
    srcProduction: TDataSource;
    qryOrderForQC: TADOQuery;
    srcOrderForQC: TDataSource;
    qryQC: TADOQuery;
    srcQC: TDataSource;
    qryQCMatrix: TADOQuery;
    qryPricing: TADOQuery;
    srcPricing: TDataSource;
    qryPricingCheck: TADOQuery;
    qryLogistics: TADOQuery;
    srcLogistics: TDataSource;
    qryReport: TADOQuery;
    srcReport: TDataSource;
    qryStats: TADOQuery;
    qryKPI1: TADOQuery;
    qryChartData: TADOQuery;
    qryKPI2: TADOQuery;
    qryKPI3: TADOQuery;
    qryKPI4: TADOQuery;
    srcDeliveries: TDataSource;
    srcStores: TDataSource;
    qryStores: TADOQuery;
    qryDeliveries: TADOQuery;
    qryMaterials: TADOQuery;
    srcMaterials: TDataSource;
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
     procedure SetQueryDefaults(qry: TADOQuery);
  public
    { Public declarations }
    procedure ConnectDatabase(sDBPath: String);
    procedure DisconnectDatabase;
    function  IsConnected: Boolean;

    procedure OpenProducts(sFilter: String = ''; sCategory: String = '');
    procedure OpenCollections;
    procedure OpenSuppliers(sFilter: String = ''; sType: String = '');
    procedure OpenSuppList;
    procedure OpenProduction(sFilter: String = ''; sStatus: String = '');
    procedure OpenOrdersForQC;
    procedure OpenQCHistory(iOrderID: Integer = 0);
    procedure LoadQCMatrix(var arrMatrix: array of Integer;var arrIDs:   array of Integer);
    procedure OpenPricing;
    function  PricingRecordExists(iProductID: Integer): Boolean;
    procedure OpenLogistics(sDirection: String = '';sStatus:    String = '';
                            sSearch:    String = '');

    procedure RunReport(sSQL: String);
    procedure RunStats(sSQL: String);
    procedure RefreshKPIs;
    procedure LoadChartData(var arrData: array of Single);
    procedure ExecSQL(sSQL: String);
    function  GetScalar(sSQL: String): Variant;
  end;

var
  dmFashionFlow: TdmFashionFlow;

implementation

{$R *.dfm}

procedure TdmFashionFlow.ConnectDatabase(sDBPath: String);
begin
  conFashionFlow.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=\FashionFlow.mdb;Persist Security Info=False';

  GsDBPath := sDBPath; //Stores Database path in global unit

  try
    conFashionFlow.Connected := True;
    WriteToLog('DB_CONNECT', 'Connected to: ' + sDBPath);
  except
    on E: Exception do
      begin
        raise Exception.Create(
          'Cannot connect to the database.' + #13#10
          + 'Please check that the file exists at:' + #13#10
          + sDBPath + #13#10 + #13#10
          + 'Error detail: ' + E.Message);
      end;
  end;
end;

procedure TdmFashionFlow.DataModuleDestroy(Sender: TObject);
begin
  DisconnectDatabase;
end;

procedure TdmFashionFlow.DisconnectDatabase;
begin
  if conFashionFlow.Connected then
    begin
      {Close all open queries cleanly before disconnecting }
      if qryProducts.Active then
        qryProducts.Close;

      if qrySuppliers.Active then
        qrySuppliers.Close;

      if qryProduction.Active then
        qryProduction.Close;

      if qryQC.Active then
        qryQC.Close;

      if qryPricing.Active then
        qryPricing.Close;

      if qryLogistics.Active then
        qryLogistics.Close;

      if qryReport.Active then
        qryReport.Close;

      if qryDeliveries.Active then
        qryDeliveries.Close;

      conFashionFlow.Connected := False;
    end;
end;

procedure TdmFashionFlow.ExecSQL(sSQL: String);
begin
  qryReport.Close;
  qryReport.SQL.Text := sSQL;
  qryReport.ExecSQL;
end;

//GetScalar returns a single value from a SELECT (e.g. COUNT, AVG, SUM)
function TdmFashionFlow.GetScalar(sSQL: String): Variant;
begin
  //Returns a single value from a SELECT
  Result := 0;

  qryStats.Close;
  qryStats.SQL.Text := sSQL;
  qryStats.Open;

  if NOT qryStats.IsEmpty then
    Result := qryStats.Fields[0].Value;
  qryStats.Close;
end;

function TdmFashionFlow.IsConnected: Boolean;
begin
  Result := conFashionFlow.Connected;
end;

procedure TdmFashionFlow.LoadChartData(var arrData: array of Single);
var
  i : Integer;
begin
  //Loads monthly production volumes for the dashboard bar chart.
  for i := 0 to 11 do
    arrData[i] := 0;

  qryChartData.Close;
  qryChartData.SQL.Text :=
    'SELECT MONTH(OrderDate) AS MonthNum, COUNT(*) AS OrderCount '
    + 'FROM tblProductionOrder '
    + 'WHERE YEAR(OrderDate) = YEAR(NOW()) '
    + 'GROUP BY MONTH(OrderDate) '
    + 'ORDER BY MONTH(OrderDate)';
  qryChartData.Open;

  while NOT qryChartData.EOF do
    begin
      i := qryChartData.FieldByName('MonthNum').AsInteger - 1;

      if (i >= 0) AND (i <= 11) then
        arrData[i] := qryChartData.FieldByName('OrderCount').AsFloat;
      qryChartData.Next;
    end;
  qryChartData.Close;

end;


procedure TdmFashionFlow.LoadQCMatrix(var arrMatrix, arrIDs: array of Integer);
var
  iRow, iCol : Integer;
begin
  {Loads all QC scores into the 2D array used by sgQCMatrix.}
  FillChar(arrMatrix, SizeOf(arrMatrix), 0);
  FillChar(arrIDs,    SizeOf(arrIDs),    0);

  qryQCMatrix.Close;
  qryQCMatrix.SQL.Text :=
    'SELECT OrderID, CriteriaIndex, Score '
    + 'FROM tblQualityControl '
    + 'WHERE CriteriaIndex BETWEEN 1 AND 10 '
    + 'ORDER BY OrderID, CriteriaIndex';
  qryQCMatrix.Open;

  while NOT qryQCMatrix.EOF do
    begin
      iRow := qryQCMatrix.FieldByName('OrderID').AsInteger;
      iCol := qryQCMatrix.FieldByName('CriteriaIndex').AsInteger;

      {Safety bounds check }
      if (iRow >= 1) AND (iRow <= 50) AND (iCol >= 1) AND (iCol <= 10) then
        begin
          arrIDs[iRow - 1] := iRow;
        end;

      qryQCMatrix.Next;
    end;
  qryQCMatrix.Close;

end;

procedure TdmFashionFlow.OpenCollections;
begin
  qryCollection.Close;
  qryCollection.SQL.Text :=
    'SELECT CollectionID, CollectionName '
    + 'FROM tblCollection '
    + 'ORDER BY CollectionName';
  qryCollection.Open;
end;

procedure TdmFashionFlow.OpenLogistics(sDirection, sStatus, sSearch: String);
var
  sSQL : String;
begin
  sSQL :=
    'SELECT l.LogID, s.CompanyName, l.Direction, ' +
    '       l.Commodity, l.Quantity, l.UnitType, ' +
    '       l.Value, l.CustomsRef, l.ShipmentDate, l.Status ' +
    'FROM (tblImportExport l ' +
    'INNER JOIN tblSupplier s ON l.SupplierID = s.SupplierID) ' +
    'WHERE 1=1 ';

  if (Trim(sDirection) <> '') AND (sDirection <> 'All') then
    sSQL := sSQL + 'AND l.Direction = ''' + sDirection + ''' ';

  if (Trim(sStatus) <> '') AND (sStatus <> 'All Statuses') then
    sSQL := sSQL + 'AND l.Status = ''' + sStatus + ''' ';

  if Trim(sSearch) <> '' then
    sSQL := sSQL +
      'AND (l.Commodity LIKE ''%' + sSearch + '%'' ' +
      'OR l.CustomsRef LIKE ''%' + sSearch + '%'') ';

  sSQL := sSQL + 'ORDER BY l.ShipmentDate DESC';

  qryLogistics.Close;
  qryLogistics.SQL.Text := sSQL;
  qryLogistics.Open;
end;

procedure TdmFashionFlow.OpenOrdersForQC;
begin
  qryOrderForQC.Close;
  qryOrderForQC.SQL.Text :=
    'SELECT o.OrderID, p.ProductName, o.Status ' +
    'FROM (tblProductionOrder o ' +
    'INNER JOIN tblProduct p ON o.ProductID = p.ProductID) ' +
    'WHERE o.Status IN (''In Production'', ''QC Hold'') ' +
    'ORDER BY o.DeadlineDate ASC';
  qryOrderForQC.Open;
end;

procedure TdmFashionFlow.OpenPricing;
begin
  qryPricing.Close;
  qryPricing.SQL.Text :=
    'SELECT pr.ProductName, pr.Category, ' +
    '       p.PricingID, p.ProductID, ' +
    '       p.RawMaterialCost, p.LabourCost, p.OverheadCost, ' +
    '       p.MarkupPercent, p.FinalRetailPrice, p.LastUpdated ' +
    'FROM (tblPricing p ' +
    'INNER JOIN tblProduct pr ON p.ProductID = pr.ProductID) ' +
    'ORDER BY pr.ProductName';
  qryPricing.Open;
end;

procedure TdmFashionFlow.OpenProduction(sFilter, sStatus: String);
var
  sSQL : String;
begin
  {3 tables join so the grid shows ProductName and CompanyName }
  sSQL := 'SELECT o.OrderID, p.ProductName, s.CompanyName, ' +
  'o.Quantity, o.OrderDate, o.DeadlineDate, ' +
  'o.ActualCompleteDate, o.Status, o.Notes ' +
  'FROM ((tblProductionOrder o ' +
  'INNER JOIN tblProduct p ON o.ProductID = p.ProductID) ' +
  'INNER JOIN tblSupplier s ON o.SupplierID = s.SupplierID) ' +
  'WHERE 1=1 ';

  if Trim(sFilter) <> '' then
    sSQL := sSQL + 'AND p.ProductName LIKE ''%' + sFilter + '%'' ';

  if (Trim(sStatus) <> '') AND (sStatus <> 'All Statuses') then
    sSQL := sSQL + 'AND o.Status = ''' + sStatus + ''' ';

  sSQL := sSQL + 'ORDER BY o.DeadlineDate ASC';

  qryProduction.Close;
  qryProduction.SQL.Text := sSQL;
  qryProduction.Open;

end;

procedure TdmFashionFlow.OpenProducts(sFilter, sCategory: String);
var
  sSQL : String;
begin
  sSQL := 'SELECT p.*, c.CollectionName '
        + 'FROM tblProduct p '
        + 'LEFT JOIN tblCollection c ON p.CollectionID = c.CollectionID '
        + 'WHERE 1=1 ';

  {Search filter}
  if Trim(sFilter) <> '' then
    sSQL := sSQL + 'AND p.ProductName LIKE ''%' + sFilter + '%'' ';

  {Category filter}
  if (Trim(sCategory) <> '') and (sCategory <> 'All Categories') then
    sSQL := sSQL + 'AND p.Category = ''' + sCategory + ''' ';

  sSQL := sSQL + 'ORDER BY p.ProductName';

  qryProducts.Close;
  qryProducts.SQL.Text := sSQL;
  qryProducts.Open;

end;

procedure TdmFashionFlow.OpenQCHistory(iOrderID: Integer);
var
  sSQL : String;
begin
  sSQL :='SELECT QCID, OrderID, InspectionDate, ' +
          'Inspector, DefectsFound, PassFail, ' +
          'FollowUpRequired, [Notes] ' +
          'FROM tblQualityControl ' +
          'WHERE 1=1 ';

  if iOrderID > 0 then
    sSQL := sSQL + 'AND OrderID = ' + IntToStr(iOrderID) + ' ';

  sSQL := sSQL + 'ORDER BY InspectionDate DESC';

  qryQC.Close;
  qryQC.SQL.Text := sSQL;
  qryQC.Open;
end;

procedure TdmFashionFlow.OpenSuppliers(sFilter, sType: String);
var
  sSQL : String;
begin
  sSQL := 'SELECT * FROM tblSupplier WHERE 1=1 ';

  if Trim(sFilter) <> '' then
    sSQL := sSQL + 'AND CompanyName LIKE ''%' + sFilter + '%'' ';

  if (Trim(sType) <> '') AND (sType <> 'All Types') then
    sSQL := sSQL + 'AND SupplierType = ''' + sType + ''' ';

  sSQL := sSQL + 'ORDER BY CompanyName';

  qrySuppliers.Close;
  qrySuppliers.SQL.Text := sSQL;
  qrySuppliers.Open;

end;

procedure TdmFashionFlow.OpenSuppList;
begin
  qrySuppList.Close;
  qrySuppList.SQL.Text :=
    'SELECT SupplierID, CompanyName '
    + 'FROM tblSupplier '
    + 'WHERE IsActive = True '
    + 'ORDER BY CompanyName';
  qrySuppList.Open;
end;

function TdmFashionFlow.PricingRecordExists(iProductID: Integer): Boolean;
var
  iCount : Integer;
begin
  qryPricingCheck.Close;
  qryPricingCheck.SQL.Text :=
    'SELECT COUNT(*) AS RecCount '
    + 'FROM tblPricing '
    + 'WHERE ProductID = ' + IntToStr(iProductID);

  qryPricingCheck.Open;

  iCount := qryPricingCheck.FieldByName('RecCount').AsInteger;
  qryPricingCheck.Close;

  Result := iCount > 0;

end;

procedure TdmFashionFlow.RefreshKPIs;
begin
  {KPI 1 active production orders}
  qryKPI1.Close;
  qryKPI1.SQL.Text :=
    'SELECT COUNT(*) AS KPI1 FROM tblProductionOrder '
    + 'WHERE Status NOT IN (''Complete'', ''Cancelled'')';
  qryKPI1.Open;

  {KPI 2 QC pass rate}
  qryKPI2.Close;
  qryKPI2.SQL.Text :=
    'SELECT '
    + 'ROUND( '
    + '(SELECT COUNT(*) FROM tblQualityControl WHERE PassFail = True) '
    + '* 100.0 / '
    + 'IIF((SELECT COUNT(*) FROM tblQualityControl) = 0, 1, '
    + '(SELECT COUNT(*) FROM tblQualityControl)), 1) AS KPI2 '
    + 'FROM tblQualityControl';
  qryKPI2.Open;

  {KPI 3 average supplier rating}
  qryKPI3.Close;
  qryKPI3.SQL.Text :=
    'SELECT ROUND(AVG(Rating * 1.0), 1) AS KPI3 '
    + 'FROM tblSupplier WHERE IsActive = True';
  qryKPI3.Open;

  {KPI 4 total production value (sum of retail price x quantity)}
  qryKPI4.Close;
  qryKPI4.SQL.Text :=
  'SELECT SUM(p.FinalRetailPrice * o.Quantity) AS KPI4 ' +
  'FROM (tblProductionOrder o ' +
  'INNER JOIN tblPricing p ON o.ProductID = p.ProductID) ' +
  'WHERE o.Status NOT IN (''Cancelled'')';
  qryKPI4.Open;
end;

procedure TdmFashionFlow.RunReport(sSQL: String);
begin
  qryReport.Close;
  qryReport.SQL.Text := sSQL;
  qryReport.Open;
end;

procedure TdmFashionFlow.RunStats(sSQL: String);
begin
  qryStats.Close;
  qryStats.SQL.Text := sSQL;
  qryStats.Open;
end;


procedure TdmFashionFlow.SetQueryDefaults(qry: TADOQuery);
begin
  qry.CursorType := ctStatic;
  qry.CursorLocation := clUseClient;
  qry.LockType := ltOptimistic;
end;

end.
