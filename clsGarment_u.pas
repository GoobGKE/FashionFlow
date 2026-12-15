unit clsGarment_u;

interface

uses
  SysUtils;

type
  TGarment = class(TObject)
  private
    FProductID   : Integer;
    FProductName : String;
    FCategory    : String;
    FSeason      : String;
    FStatus      : String;
    FRawCost     : Currency;
    FLabourCost  : Currency;
    FOverhead    : Currency;
    FMarkup      : Double;
    FRetailPrice : Currency;
  public
    constructor Create(iID: Integer; sName, sCat, sSeason: String);
    destructor  Destroy; override;

    function    CalculateCost  : Currency;
    function    GetSummary     : String;
    function    IsDiscontinued : Boolean;

    procedure   ApplyDiscountPerc(rPerc: Real);    overload;
    procedure   ApplyDiscount(cAmt: Currency); overload;

    property ProductID   : Integer  read FProductID   write FProductID;
    property ProductName : String   read FProductName write FProductName;
    property Category    : String   read FCategory    write FCategory;
    property Season      : String   read FSeason      write FSeason;
    property Status      : String   read FStatus      write FStatus;
    property RawCost     : Currency read FRawCost     write FRawCost;
    property LabourCost  : Currency read FLabourCost  write FLabourCost;
    property Overhead    : Currency read FOverhead    write FOverhead;
    property Markup      : Double   read FMarkup      write FMarkup;
    property RetailPrice : Currency read FRetailPrice;
  end;

implementation

{ TGarment }

procedure TGarment.ApplyDiscountPerc(rPerc: Real);
begin
  if (rPerc < 0) or (rPerc > 100) then
    raise Exception.Create(
      'Discount percentage must be between 0 and 100.');
  FRetailPrice := FRetailPrice * (1 - rPerc / 100);
end;

procedure TGarment.ApplyDiscount(cAmt: Currency);
begin
  if cAmt > FRetailPrice then
    raise Exception.Create(
      'Discount amount cannot exceed the retail price.');
  FRetailPrice := FRetailPrice - cAmt;
end;

function TGarment.CalculateCost: Currency;
var
  cTotal : currency;
begin
  cTotal := FRawCost + FLabourCost + FOverhead;
  FRetailPrice := cTotal * (1 + FMarkup / 100);
  Result := FRetailPrice;
end;

constructor TGarment.Create(iID: Integer; sName, sCat, sSeason: String);
begin
  inherited Create;

  FProductID := iID;
  FProductName := sName;
  FCategory := sCat;
  FSeason := sSeason;
  FStatus := 'Active';
  FRawCost := 0;
  FLabourCost := 0;
  FOverhead := 0;
  FMarkup := 0;
  FRetailPrice := 0;
end;

destructor TGarment.Destroy;
begin

  inherited;
end;

function TGarment.GetSummary: String;
begin
  Result := FProductName + ' | ' + FCategory + ' | ' + FSeason
          + ' | R ' + FloatToStrF(FRetailPrice, ffFixed, 10, 2);
end;

function TGarment.IsDiscontinued: Boolean;
begin
  Result := FStatus = 'Discontinued';
end;

end.
