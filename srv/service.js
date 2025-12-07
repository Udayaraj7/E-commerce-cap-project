const cds = require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(function (srv) {

    // greet handler
    srv.on('greet', async (req) => {
        const { name } = req.data;
        console.log(req.data);
        console.log(typeof req.data);
        console.log(typeof name);
        return `Hello ${name}, Welcome to CAP`;
    });

    // wish handler
    srv.on('wish', async (req) => {
        const { name } = req.data;
        console.log(req.data);
        console.log(typeof req.data);
        console.log(typeof name);
        return `Hello ${name}, welcome to CAP action`;
    });

    // TotalSum handler
    this.on ('total', async function (req) {
        debugger;
        console.log("req", req)
        var customerid = req.data.id;
        console.log("custid", customerid);
        let orders = await SELECT ('Orders') .where ({custId  : customerid});
        console.log('orders', orders);

        let sum=0;
        for( let order of orders)
        {
            console.log(order.totalPrice);
            console.log( typeof order.totalPrice);
            sum+=order.totalPrice;
        }
            console.log(sum);
        return JSON.stringify(sum);


    })

});
