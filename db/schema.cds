namespace my.procurement;

entity Vendors {
  key ID   : UUID;
  name     : String;
  city     : String;
}

entity Materials {
  key ID   : UUID;
  name     : String;
  price    : Decimal(10,2);
}

entity Requests {
  key ID        : UUID;
  vendor        : Association to Vendors;
  material      : Association to Materials;
  quantity      : Integer;
  totalAmount   : Decimal(10,2);
  status        : String;
}