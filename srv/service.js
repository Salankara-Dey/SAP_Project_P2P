const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

  this.before('CREATE', 'Requests', (req) => {
    const data = req.data;

    const price = 1000;
    data.totalAmount = data.quantity * price;

    if (data.totalAmount > 50000) {
      data.status = 'Pending Approval';
    } else {
      data.status = 'Approved';
    }
  });

});