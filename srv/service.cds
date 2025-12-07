using db from '../db/schema';

 service myservice {
 @odata.draft.enabled
    entity Customers as projection on db.Customers ;
    entity Orders as projection on db.Orders ;
    entity Payments as projection on db.Payments;
    entity Delivery as projection on db.Delivery;
    entity Stores as projection on db.Stores ;
    entity Employees as projection on db.Employees;
    entity Products as projection on db.Products;
    function greet(name:String)
    returns String;
    action wish(name:String)
    returns String;

    function total(id:String)
    returns String;
    
}


    
