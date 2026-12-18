#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::BasicViewData]} {
    oo::define ::BasicViewData superclass ::JObject
} else {
oo::class create ::BasicViewData {
    superclass ::JObject
}
}

oo::define ::BasicViewData {
    method initDefaults_BasicViewData {} {
        my variable GENERICDIR USERDIR ADDRESSDIR BILLINGADDRESSDIR SHIPPINGADDRESSDIR COMMERCEDIR INVENTORYDIR BASKETDIR ITEMDIR MONEYDIR SHIPPINGDIR ORDERDIR ORDEREMAILDIR ORDERHISTORYDIR ORDERREVIEWDIR PAYMENTDIR GENERATIONDIR PRODUCTSDIR IGNOREXMLXSL REVIEWORDERVIEWXSL ORDERVIEWXSL INVENTORYXSL BASKETXSL CHECKOUTBASKETXSL MINIBASKETXSL BILLINGADDRESSCHANGEFORMXSL BILLINGADDRESSINPUTFORMXSL BILLINGADDRESSVIEWXSL SHIPPINGADDRESSCHANGEFORMXSL SHIPPINGADDRESSINPUTFORMXSL SHIPPINGADDRESSVIEWXSL NEWTAXADDRESSXSL EDITTAXADDRESSXSL SHIPPINGMETHODSXSL ORDERCUSTOMEREMAILVIEWXSL ORDERMANAGEREMAILVIEWXSL EDITCUSTOMERXSL ORDERHISTORYXSL PAYMENTVIEWXSL SUMMARYXSL PAYMENTGATEWAYOPTIONSXSL MAKEPAYMENTVIEWXSL
        set GENERICDIR {}
        set USERDIR {}
        set ADDRESSDIR {}
        set BILLINGADDRESSDIR {}
        set SHIPPINGADDRESSDIR {}
        set COMMERCEDIR {}
        set INVENTORYDIR {}
        set BASKETDIR {}
        set ITEMDIR {}
        set MONEYDIR {}
        set SHIPPINGDIR {}
        set ORDERDIR {}
        set ORDEREMAILDIR {}
        set ORDERHISTORYDIR {}
        set ORDERREVIEWDIR {}
        set PAYMENTDIR {}
        set GENERATIONDIR {}
        set PRODUCTSDIR {}
        set IGNOREXMLXSL {}
        set REVIEWORDERVIEWXSL {}
        set ORDERVIEWXSL {}
        set INVENTORYXSL {}
        set BASKETXSL {}
        set CHECKOUTBASKETXSL {}
        set MINIBASKETXSL {}
        set BILLINGADDRESSCHANGEFORMXSL {}
        set BILLINGADDRESSINPUTFORMXSL {}
        set BILLINGADDRESSVIEWXSL {}
        set SHIPPINGADDRESSCHANGEFORMXSL {}
        set SHIPPINGADDRESSINPUTFORMXSL {}
        set SHIPPINGADDRESSVIEWXSL {}
        set NEWTAXADDRESSXSL {}
        set EDITTAXADDRESSXSL {}
        set SHIPPINGMETHODSXSL {}
        set ORDERCUSTOMEREMAILVIEWXSL {}
        set ORDERMANAGEREMAILVIEWXSL {}
        set EDITCUSTOMERXSL {}
        set ORDERHISTORYXSL {}
        set PAYMENTVIEWXSL {}
        set SUMMARYXSL {}
        set PAYMENTGATEWAYOPTIONSXSL {}
        set MAKEPAYMENTVIEWXSL {}
    }
    method initFields_BasicViewData {} {
        my jset GENERICDIR "generic/"
        my jset USERDIR [string cat [my jget GENERICDIR] "user/"]
        my jset ADDRESSDIR [string cat [my jget USERDIR] "address/"]
        my jset BILLINGADDRESSDIR [string cat [my jget ADDRESSDIR] "billing/"]
        my jset SHIPPINGADDRESSDIR [string cat [my jget ADDRESSDIR] "shipping/"]
        my jset COMMERCEDIR [string cat [my jget USERDIR] "commerce/"]
        my jset INVENTORYDIR [string cat [my jget COMMERCEDIR] "inventory/"]
        my jset BASKETDIR [string cat [my jget INVENTORYDIR] "basket/"]
        my jset ITEMDIR [string cat [my jget INVENTORYDIR] "item/"]
        my jset MONEYDIR [string cat [my jget COMMERCEDIR] "money/"]
        my jset SHIPPINGDIR [string cat [my jget COMMERCEDIR] "shipping/"]
        my jset ORDERDIR [string cat [my jget INVENTORYDIR] "order/"]
        my jset ORDEREMAILDIR [string cat [my jget ORDERDIR] "email/"]
        my jset ORDERHISTORYDIR [string cat [my jget ORDERDIR] "history/"]
        my jset ORDERREVIEWDIR [string cat [my jget ORDERDIR] "review/"]
        my jset PAYMENTDIR [string cat [my jget MONEYDIR] "payment/"]
        my jset GENERATIONDIR [string cat [my jget GENERICDIR] "generation/"]
        my jset PRODUCTSDIR [string cat [my jget GENERICDIR] "products/"]
        my jset IGNOREXMLXSL [string cat [my jget GENERICDIR] "ignoreXmlView.xsl"]
        my jset REVIEWORDERVIEWXSL [string cat [my jget ORDERREVIEWDIR] "reviewOrderView.xsl"]
        my jset ORDERVIEWXSL [my jget REVIEWORDERVIEWXSL]
        my jset INVENTORYXSL [string cat [my jget INVENTORYDIR] "inventory.xsl"]
        my jset BASKETXSL [string cat [my jget BASKETDIR] "basket.xsl"]
        my jset CHECKOUTBASKETXSL [string cat [my jget BASKETDIR] "staticBasket.xsl"]
        my jset MINIBASKETXSL [string cat [my jget BASKETDIR] "miniBasket.xsl"]
        my jset BILLINGADDRESSCHANGEFORMXSL [string cat [my jget BILLINGADDRESSDIR] "billingAddressChangeForm.xsl"]
        my jset BILLINGADDRESSINPUTFORMXSL [string cat [my jget BILLINGADDRESSDIR] "billingAddressInputForm.xsl"]
        my jset BILLINGADDRESSVIEWXSL [string cat [my jget BILLINGADDRESSDIR] "billingAddressView.xsl"]
        my jset SHIPPINGADDRESSCHANGEFORMXSL [string cat [my jget SHIPPINGADDRESSDIR] "shippingAddressChangeForm.xsl"]
        my jset SHIPPINGADDRESSINPUTFORMXSL [string cat [my jget SHIPPINGADDRESSDIR] "shippingAddressInputForm.xsl"]
        my jset SHIPPINGADDRESSVIEWXSL [string cat [my jget SHIPPINGADDRESSDIR] "shippingAddressView.xsl"]
        my jset NEWTAXADDRESSXSL [string cat [my jget SHIPPINGADDRESSDIR] "newTaxAddressView.xsl"]
        my jset EDITTAXADDRESSXSL [string cat [my jget SHIPPINGADDRESSDIR] "editTaxAddressView.xsl"]
        my jset SHIPPINGMETHODSXSL [string cat [my jget SHIPPINGDIR] "shippingMethods.xsl"]
        my jset ORDERCUSTOMEREMAILVIEWXSL [string cat [my jget ORDEREMAILDIR] "orderCustomerEmailView.xsl"]
        my jset ORDERMANAGEREMAILVIEWXSL [string cat [my jget ORDEREMAILDIR] "orderManagerEmailView.xsl"]
        my jset EDITCUSTOMERXSL [string cat [my jget USERDIR] "editCustomerInputForm.xsl"]
        my jset ORDERHISTORYXSL [string cat [my jget ORDERHISTORYDIR] "orderHistory.xsl"]
        my jset PAYMENTVIEWXSL [string cat [my jget PAYMENTDIR] "paymentView.xsl"]
        my jset SUMMARYXSL [string cat [my jget ITEMDIR] "summary/summary.xsl"]
        my jset PAYMENTGATEWAYOPTIONSXSL [string cat [my jget PAYMENTDIR] "paymentGatewayOptions.xsl"]
        my jset MAKEPAYMENTVIEWXSL [string cat [string cat [my jget PAYMENTDIR] "invoice/"] "makePayment.xsl"]
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicViewData
        next
        my initFields_BasicViewData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.BasicViewData} ::BasicViewData

namespace eval ::BasicViewData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicViewData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::BasicViewData::staticGet_instance]
    }
}


