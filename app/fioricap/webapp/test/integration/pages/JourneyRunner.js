sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/cap/fioricap/test/integration/pages/SalesOrderList.gen",
	"com/cap/fioricap/test/integration/pages/SalesOrderObjectPage.gen",
	"com/cap/fioricap/test/integration/pages/SalesItemsObjectPage.gen"
], function (JourneyRunner, SalesOrderListGenerated, SalesOrderObjectPageGenerated, SalesItemsObjectPageGenerated) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/cap/fioricap') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderListGenerated: SalesOrderListGenerated,
			onTheSalesOrderObjectPageGenerated: SalesOrderObjectPageGenerated,
			onTheSalesItemsObjectPageGenerated: SalesItemsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

