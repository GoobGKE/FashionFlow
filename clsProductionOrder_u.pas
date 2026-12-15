unit clsProductionOrder_u;

interface

uses
  SysUtils, clsBaseRecord_u, uGlobals_u;

type
  TProductionOrder = class(TBaseRecord)
  private
    FProductID  : Integer;
    FSupplierID : Integer;
    FQuantity   : Integer;
    FOrderDate  : TDateTime;
    FDeadline   : TDateTime;
    FStatus     : String;
    FIsOverdue  : Boolean;
  public
    constructor Create(iOID, iPID, iSID, iQty: Integer;
                       dtDeadline: TDateTime);
    destructor  Destroy; override;
    function    CheckOverdue      : Boolean;
    procedure   AdvanceStatus;
    procedure   CancelOrder(sReason: String);
    function    GetStatusSummary  : String;
    function    DaysUntilDeadline : Integer;
    function    GetSummary        : String; override;
    property ProductID  : Integer   read FProductID  write FProductID;
    property SupplierID : Integer   read FSupplierID write FSupplierID;
    property Quantity   : Integer   read FQuantity   write FQuantity;
    property OrderDate  : TDateTime read FOrderDate;
    property Deadline   : TDateTime read FDeadline   write FDeadline;
    property Status     : String    read FStatus     write FStatus;
    property IsOverdue  : Boolean   read FIsOverdue;
  end;
implementation

{ TProductionOrder }

procedure TProductionOrder.AdvanceStatus;
begin
  if FStatus = 'Pending' then
    FStatus := 'In Production'
  else
    if FStatus = 'In Production' then
      FStatus := 'QC Hold'
    else
      if FStatus = 'QC Hold' then
        FStatus := 'Complete';
end;

procedure TProductionOrder.CancelOrder(sReason: String);
begin
  FStatus := 'Cancelled';
  WriteToLog('ORDER_CANCEL',
    'OrderID=' + IntToStr(ID) + ' Reason: ' + sReason);
end;

function TProductionOrder.CheckOverdue: Boolean;
begin
  FIsOverdue := (Now > FDeadline)
    and (FStatus <> 'Complete')
    and (FStatus <> 'Cancelled');
  Result := FIsOverdue;
end;

constructor TProductionOrder.Create(iOID, iPID, iSID, iQty: Integer;
  dtDeadline: TDateTime);
begin
  inherited Create(iOID);
  FProductID  := iPID;
  FSupplierID := iSID;
  FQuantity   := iQty;
  FOrderDate  := Now;
  FDeadline   := dtDeadline;
  FStatus     := 'Pending';
  FIsOverdue  := False;
  CheckOverdue;
end;

function TProductionOrder.DaysUntilDeadline: Integer;
begin
   Result := Trunc(FDeadline - Now);
end;

destructor TProductionOrder.Destroy;
begin

  inherited;
end;

function TProductionOrder.GetStatusSummary: String;
begin
   Result := 'Order #' + IntToStr(ID)
          + ' | Qty: '    + IntToStr(FQuantity)
          + ' | Status: ' + FStatus
          + ' | Due: '    + DateToStr(FDeadline);
end;

function TProductionOrder.GetSummary: String;
begin
  Result := GetStatusSummary;
end;

end.
