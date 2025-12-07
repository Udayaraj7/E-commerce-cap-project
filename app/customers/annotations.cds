using myservice as service from '../../srv/service';
annotate service.Customers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'custId',
                Value : custId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CustomerName',
                Value : CustomerName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Phno',
                Value : Phno,
            },
            {
                $Type : 'UI.DataField',
                Label : 'address',
                Value : address,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Orders',
            ID : 'Orders',
            Target : 'CustomerToOrders/@UI.LineItem#Orders',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'custId',
            Value : custId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'CustomerName',
            Value : CustomerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Phno',
            Value : Phno,
        },
        {
            $Type : 'UI.DataField',
            Label : 'address',
            Value : address,
        },
    ],
    UI.FieldGroup #Products : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : CustomerToOrders.OrdersToProduct.prdId,
                Label : 'prdId',
            },
            {
                $Type : 'UI.DataField',
                Value : CustomerToOrders.OrdersToProduct.Price,
                Label : 'Price',
            },
            {
                $Type : 'UI.DataField',
                Value : CustomerToOrders.OrdersToProduct.ProductName,
                Label : 'ProductName',
            },
            {
                $Type : 'UI.DataField',
                Value : CustomerToOrders.OrdersToProduct.storeId,
                Label : 'storeId',
            },
        ],
    },
);

annotate service.Orders with @(
    UI.LineItem #Orders : [
        {
            $Type : 'UI.DataField',
            Value : custId,
        },
        {
            $Type : 'UI.DataField',
            Value : orderDate,
            Label : 'orderDate',
        },
        {
            $Type : 'UI.DataField',
            Value : ordId,
        },
        {
            $Type : 'UI.DataField',
            Value : prdId,
        },
        {
            $Type : 'UI.DataField',
            Value : totalPrice,
            Label : 'totalPrice',
        },
    ],
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'general information',
            ID : 'generalinformation',
            Target : '@UI.FieldGroup#generalinformation',
        },
    ],
    UI.FieldGroup #generalinformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : custId,
            },
            {
                $Type : 'UI.DataField',
                Value : orderDate,
                Label : 'orderDate',
            },
            {
                $Type : 'UI.DataField',
                Value : ordId,
            },
            {
                $Type : 'UI.DataField',
                Value : prdId,
            },
            {
                $Type : 'UI.DataField',
                Value : totalPrice,
                Label : 'totalPrice',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Payments',
            ID : 'Payments',
            Target : '@UI.FieldGroup#Payments',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Delivery',
            ID : 'Delivery',
            Target : '@UI.FieldGroup#Delivery',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Products',
            ID : 'Products',
            Target : '@UI.FieldGroup#Products',
        },
    ],
    UI.FieldGroup #Payments : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrdersToPayment.ordId,
                Label : 'ordId',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToPayment.paymentDate,
                Label : 'paymentDate',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToPayment.paymentId,
                Label : 'paymentId',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToPayment.paymentType,
                Label : 'paymentType',
            },
        ],
    },
    UI.FieldGroup #Delivery : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrdersToDelivery.delId,
                Label : 'delId',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToDelivery.deliveryDate,
                Label : 'deliveryDate',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToDelivery.empId,
                Label : 'empId',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToDelivery.ordId,
                Label : 'ordId',
            },
        ],
    },
    UI.LineItem #Products : [
        {
            $Type : 'UI.DataField',
            Value : OrdersToProduct.prdId,
            Label : 'prdId',
        },
        {
            $Type : 'UI.DataField',
            Value : OrdersToProduct.Price,
            Label : 'Price',
        },
        {
            $Type : 'UI.DataField',
            Value : OrdersToProduct.ProductName,
            Label : 'ProductName',
        },
        {
            $Type : 'UI.DataField',
            Value : OrdersToProduct.storeId,
            Label : 'storeId',
        },
    ],
    UI.FieldGroup #Products : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrdersToProduct.prdId,
                Label : 'prdId',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToProduct.Price,
                Label : 'Price',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToProduct.ProductName,
                Label : 'ProductName',
            },
            {
                $Type : 'UI.DataField',
                Value : OrdersToProduct.storeId,
                Label : 'storeId',
            },
        ],
    },
);

