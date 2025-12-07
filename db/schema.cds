namespace db;

entity Customers {
    key custId           : String;
        CustomerName     : String;
        Phno             : Integer;
        address          : String;
        CustomerToOrders : Composition of many Orders
                               on CustomerToOrders.OrdersToCustomer = $self;
}

entity Orders {
    key ordId            : String
        @UI.Placeholder: 'OrderId'
        @Common.Label  : 'orderId';
     key custId           : String
        @readonly
        @UI.Placeholder: 'CustId'
        @Common.Label  : 'customerId';
      prdId            : String
        @UI.Placeholder: 'PrdId'
        @Common.Label  : 'productId';
        orderDate        : Date
        @UI.Placeholder: 'OrderDate';
        totalPrice       : Integer
        @assert.range  : [
            (0),
            1000000
        ]
        @UI.Placeholder: 'totalPrice';
        OrdersToCustomer : Association to one Customers
                               on OrdersToCustomer.custId = custId;
        OrdersToProduct  : Association to one Products
                               on OrdersToProduct.prdId = prdId;
        OrdersToPayment  : Composition of one Payments
                               on OrdersToPayment.ordId = ordId;
        OrdersToDelivery : Composition of one Delivery
                               on OrdersToDelivery.ordId=ordId;
}


entity Payments {
    key ordId           : String;
        paymentId       : Integer;
        paymentType     : String;
        paymentDate     : Date;
        PaymentToOrders : Association to one Orders
                              on PaymentToOrders.ordId = ordId;
}

entity Stores {
    key storeId         : String;
      storeName       : String;
        address         : String;
       
        storeToEmployee : Composition of many Employees
                              on storeToEmployee.employeeToStore = $self;
        //one store can have many products
        StoresToProduct : Composition of many Products
                              on StoresToProduct.ProductToStore = $self;
}


entity Products {
    key prdId           : String;
        ProductName     : String;
        Price           : Integer;
        storeId         : String;
        //each product belongs to  only one store
        ProductToStore  : Association to one Stores
                              on ProductToStore.storeId = storeId;
        ProductToOrders : Association to many Orders
                              on ProductToOrders.prdId = prdId;
}

entity Employees {
    key empId              : String;
        storId             : String;
        empName            : String;
        empAge             : String;

        employeeToStore    : Association to one Stores
                                 on employeeToStore.storeId = storId;

        employeeToDelivery : Composition of many Delivery
                                 on employeeToDelivery.DeliveryToEmployee = $self;
}

entity Delivery {
    key ordId            : String ;
         delId            : String;        
        empId            : String;
        deliveryDate     : Date;

        DeliveryToOrders : Association to one Orders
                               on DeliveryToOrders.ordId = ordId;

        DeliveryToEmployee : Association to one Employees
                               on DeliveryToEmployee.empId = empId;
}