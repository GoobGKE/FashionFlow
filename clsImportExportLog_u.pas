unit clsImportExportLog_u;

interface

uses
  SysUtils, uGlobals_u;

type
  TImportExportLog = class(TObject)
  private
    FLogID      : Integer;
    FSupplierID : Integer;
    FDirection  : String;
    FCommodity  : String;
    FQuantity   : Double;
    FCustomsRef : String;
    FShipDate   : TDateTime;
    FStatus     : String;
    FValue      : Currency;
  public
    constructor Create(iLID, iSID: Integer; sDir, sComm, sRef: String; rVal: Currency);
    destructor  Destroy; override;
    procedure   UpdateStatus(sNewStatus: String);
    function    GetShipmentInfo : String;
    function    IsHighValue(rThreshold: Currency): Boolean;

    property LogID      : Integer   read FLogID      write FLogID;
    property SupplierID : Integer   read FSupplierID write FSupplierID;
    property Direction  : String    read FDirection  write FDirection;
    property Commodity  : String    read FCommodity  write FCommodity;
    property Quantity   : Double    read FQuantity   write FQuantity;
    property CustomsRef : String    read FCustomsRef write FCustomsRef;
    property ShipDate   : TDateTime read FShipDate   write FShipDate;
    property Status     : String    read FStatus     write FStatus;
    property Value      : Currency  read FValue      write FValue;
  end;

implementation

{ TImportExportLog }

constructor TImportExportLog.Create(iLID, iSID: Integer; sDir, sComm,
  sRef: String; rVal: Currency);
begin
  inherited Create;
  FLogID      := iLID;
  FSupplierID := iSID;
  FDirection  := sDir;
  FCommodity  := sComm;
  FCustomsRef := sRef;
  FValue      := rVal;
  FQuantity   := 0;
  FShipDate   := Now;
  FStatus     := 'Pending';
end;

destructor TImportExportLog.Destroy;
begin

  inherited;
end;

function TImportExportLog.GetShipmentInfo: String;
begin
   Result := FDirection  + ' | ' + FCommodity
          + ' | Ref: '  + FCustomsRef
          + ' | Value: R' + FloatToStrF(FValue, ffFixed, 10, 2)
          + ' | Status: ' + FStatus;
end;

function TImportExportLog.IsHighValue(rThreshold: Currency): Boolean;
begin
  Result := FValue > rThreshold;
end;

procedure TImportExportLog.UpdateStatus(sNewStatus: String);
begin
  FStatus := sNewStatus;
  WriteToLog('STATUS_UPDATE',
    'LogID=' + IntToStr(FLogID)
    + ' NewStatus=' + sNewStatus);
end;

end.
