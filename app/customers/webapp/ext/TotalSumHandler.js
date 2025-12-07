sap.ui.define([
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator"
], function (Filter, FilterOperator) {
    "use strict";

    return {

        onTotalSum: async function (oContext) {
            debugger;

            // Get model from binding context
            // const oModel = oContext.getModel();
            // const custId = oContext.getProperty("custId");

            // Bind Orders list with filter
            // const oListBinding = oModel.bindList("/Orders", null, null, [
            //     new Filter("custId", FilterOperator.EQ, custId)
            // ]);

            // try {
            //     const aContexts = await oListBinding.requestContexts();

            //     if (!aContexts || aContexts.length === 0) {
            //         alert("No orders found for this customer.");
            //         return;
            //     }

            //     let total = 0;

            //     aContexts.forEach(ctx => {
            //         total += Number(ctx.getProperty("totalPrice") || 0);
            //     });

            //     alert("Total Orders Price: " + total);

            // } catch (error) {
            //     console.error(error);
            //     alert("Error while reading orders.");
            // }
        const orders=sap.ui.core.Element.getElementById("customers::CustomersObjectPage--fe::table::CustomerToOrders::LineItem::Orders-innerTable").getItems();
        console.log(orders);
        let sum=0;
        for(let order of orders)
        {
                let orderObject=order.getBindingContext().getObject();
                console.log(orderObject);

                sum+=orderObject.totalPrice;
        }
        sap.ui.core.Element.getElementById("customers::CustomersObjectPage--fe::table::CustomerToOrders::LineItem::Orders-innerTable").getItems()[0].getBindingContext().getObject().totalPrice;


        sap.m.MessageBox.alert("FE total sum =="+sum);
        console.log(sum);
        

        }

    };
});
