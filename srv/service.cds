using { my.procurement as db } from '../db/schema';

service ProcurementService {

  
  entity Vendors   as projection on db.Vendors;

  
  entity Materials as projection on db.Materials;

  
  entity Requests  as projection on db.Requests;
}