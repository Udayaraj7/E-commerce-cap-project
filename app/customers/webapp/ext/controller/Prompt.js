


sap.ui.define([
    "sap/m/MessageToast"
], function(MessageToast) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
         * @param aSelectedContexts the selected contexts of the table rows.
         */
        changeText: function () {
            debugger
    let newText = prompt("Enter new button text:");



    if (newText !== null && newText!=="") {
        sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::Prompt")
            .setText(newText);
    }
    sap.ui.core.Element
            .getElementById("customers::CustomersObjectPage--fe::CustomAction::Prompt")
            .setText("default");
}

    };
});
