
sap.ui.define([
     "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';
 
    return {
        totalSum: async function (oContext, aSelectedContexts) {

            debugger

            // by current url
            // var url = window.location.href;
            // console.log(url);
            // const id = url.match(/custId='([^']+)'/)[1];

            //from ui
            const id=sap.ui.core.Element.getElementById("customers::CustomersObjectPage--fe::FormContainer::GeneratedFacet1::FormElement::DataField::custId::Field-display").getText();
 
            console.log(id);
            let oModel = sap.ui.core.Element.getElementById("customers::CustomersObjectPage--fe::ObjectPageDynamicHeaderTitle-_actionsToolbar").getModel();
            let oFunc = oModel.bindContext(`/total(...)`);
            oFunc.setParameter("id", id)
            await oFunc.execute();
            const result=oFunc.getBoundContext().getObject();
            //get result
            const total=result.value;
            sap.m.MessageBox.success("BE total sum is =="+total);
            
            
        }
    };
});