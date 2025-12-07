using myservice as service from '../../srv/service';
annotate service.Stores with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'storeId',
                Value : storeId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'storeName',
                Value : storeName,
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
            Label : 'Products',
            ID : 'Products',
            Target : 'StoresToProduct/@UI.LineItem#Products',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Employees',
            ID : 'Employees',
            Target : 'storeToEmployee/@UI.LineItem#Employees',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'storeId',
            Value : storeId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'storeName',
            Value : storeName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'address',
            Value : address,
        },
    ],
    UI.FieldGroup #Employees : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.Products with @(
    UI.LineItem #Products : [
        {
            $Type : 'UI.DataField',
            Value : prdId,
            Label : 'prdId',
        },
        {
            $Type : 'UI.DataField',
            Value : Price,
            Label : 'Price',
        },
        {
            $Type : 'UI.DataField',
            Value : ProductName,
            Label : 'ProductName',
        },
        {
            $Type : 'UI.DataField',
            Value : storeId,
            Label : 'storeId',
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
                Value : prdId,
                Label : 'prdId',
            },
            {
                $Type : 'UI.DataField',
                Value : Price,
                Label : 'Price',
            },
            {
                $Type : 'UI.DataField',
                Value : ProductName,
                Label : 'ProductName',
            },
            {
                $Type : 'UI.DataField',
                Value : storeId,
                Label : 'storeId',
            },
        ],
    },
);

annotate service.Employees with @(
    UI.LineItem #Employees : [
        {
            $Type : 'UI.DataField',
            Value : empAge,
            Label : 'empAge',
        },
        {
            $Type : 'UI.DataField',
            Value : empId,
            Label : 'empId',
        },
        {
            $Type : 'UI.DataField',
            Value : empName,
            Label : 'empName',
        },
        {
            $Type : 'UI.DataField',
            Value : storId,
            Label : 'storId',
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
                Value : empAge,
                Label : 'empAge',
            },
            {
                $Type : 'UI.DataField',
                Value : empId,
                Label : 'empId',
            },
            {
                $Type : 'UI.DataField',
                Value : empName,
                Label : 'empName',
            },
            {
                $Type : 'UI.DataField',
                Value : storId,
                Label : 'storId',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Deliveries',
            ID : 'Deliveries',
            Target : 'employeeToDelivery/@UI.LineItem#Deliveries',
        },
    ],
);

annotate service.Delivery with @(
    UI.LineItem #Deliveries : [
        {
            $Type : 'UI.DataField',
            Value : delId,
            Label : 'delId',
        },
        {
            $Type : 'UI.DataField',
            Value : deliveryDate,
            Label : 'deliveryDate',
        },
        {
            $Type : 'UI.DataField',
            Value : empId,
            Label : 'empId',
        },
        {
            $Type : 'UI.DataField',
            Value : ordId,
            Label : 'ordId',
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
                Value : delId,
                Label : 'delId',
            },
            {
                $Type : 'UI.DataField',
                Value : deliveryDate,
                Label : 'deliveryDate',
            },
            {
                $Type : 'UI.DataField',
                Value : empId,
                Label : 'empId',
            },
            {
                $Type : 'UI.DataField',
                Value : ordId,
                Label : 'ordId',
            },
        ],
    },
);

