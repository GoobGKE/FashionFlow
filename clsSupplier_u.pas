unit clsSupplier_u;

interface

uses
  SysUtils;

type
  TSupplier = class(TObject)
  private
    FSupplierID   : Integer;
    FCompanyName  : String;
    FCountry      : String;
    FContact      : String;
    FPhone        : String;
    FEmail        : String;
    FSupplierType : String;
    FRating       : Integer;
    FIsActive     : Boolean;
  public
    constructor Create(iID: Integer; sName, sCountry, sType: String);
    destructor  Destroy; override;
    function    GetRatingLabel : String;
    function    GetContactInfo : String;
    procedure   Deactivate;
    procedure   UpdateRating(iNewRating: Integer);

    property SupplierID   : Integer read FSupplierID   write FSupplierID;
    property CompanyName  : String  read FCompanyName  write FCompanyName;
    property Country      : String  read FCountry      write FCountry;
    property Contact      : String  read FContact      write FContact;
    property Phone        : String  read FPhone        write FPhone;
    property Email        : String  read FEmail        write FEmail;
    property SupplierType : String  read FSupplierType write FSupplierType;
    property Rating       : Integer read FRating;
    property IsActive     : Boolean read FIsActive     write FIsActive;
  end;

implementation

{ TSupplier }

constructor TSupplier.Create(iID: Integer; sName, sCountry, sType: String);
begin
  inherited Create;
  FSupplierID   := iID;
  FCompanyName  := sName;
  FCountry      := sCountry;
  FSupplierType := sType;
  FContact      := '';
  FPhone        := '';
  FEmail        := '';
  FRating       := 3;
  FIsActive     := True;
end;

procedure TSupplier.Deactivate;
begin
  FIsActive := False;
end;

destructor TSupplier.Destroy;
begin

  inherited;
end;

function TSupplier.GetContactInfo: String;
begin
  Result := FCompanyName + ' | ' + FContact
          + ' | ' + FPhone + ' | ' + FEmail;
end;

function TSupplier.GetRatingLabel: String;
begin
  case FRating of
    1 : Result := 'Poor';
    2 : Result := 'Fair';
    3 : Result := 'Good';
    4 : Result := 'Very Good';
    5 : Result := 'Excellent';
  else
    Result := 'Unknown';
  end;
end;

procedure TSupplier.UpdateRating(iNewRating: Integer);
begin
  if (iNewRating < 1) or (iNewRating > 5) then
    raise Exception.Create('Rating must be between 1 and 5.')
  else
    FRating := iNewRating;
end;

end.
