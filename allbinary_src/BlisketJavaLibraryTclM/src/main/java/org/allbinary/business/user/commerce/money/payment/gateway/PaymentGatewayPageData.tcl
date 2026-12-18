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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayPageData]} {
    oo::define ::PaymentGatewayPageData superclass ::JObject
} else {
oo::class create ::PaymentGatewayPageData {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayPageData {
    method initDefaults_PaymentGatewayPageData {} {
        my variable MAKEPAYMENT CHECKOUT SHIPPING SHIPPINGADDRESS SHIPPINGADDRESSACTION BILLINGADDRESS PAYMENT AUTHORIZE FINISH
        set MAKEPAYMENT {}
        set CHECKOUT {}
        set SHIPPING {}
        set SHIPPINGADDRESS {}
        set SHIPPINGADDRESSACTION {}
        set BILLINGADDRESS {}
        set PAYMENT {}
        set AUTHORIZE {}
        set FINISH {}
    }
    method initFields_PaymentGatewayPageData {} {
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {location paymentMethod} {
        my initDefaults_PaymentGatewayPageData
        next
        set paymentMethodString [string cat [::PaymentGatewayPageData::staticGet_NAME] $paymentMethod]
        set stringBuffer [::StringMaker new]
        $stringBuffer append $location
        $stringBuffer append "MakePayment"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset MAKEPAYMENT [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "Checkout"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset CHECKOUT [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "Shipping"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset SHIPPING [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "ShippingAddress"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset SHIPPINGADDRESS [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "ShippingAddressAction"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset SHIPPINGADDRESSACTION [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "BillingAddress"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset BILLINGADDRESS [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "Payment"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset PAYMENT [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "Authorize"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset AUTHORIZE [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $paymentMethodString
        $stringBuffer append "PaymentFinish"
        $stringBuffer append [::PaymentGatewayPageData::staticGet_EXTENSION]
        my jset FINISH [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData} ::PaymentGatewayPageData

namespace eval ::PaymentGatewayPageData {
    variable EXTENSIONValue {}
    variable EXTENSIONSet 0
    proc staticGet_EXTENSION {} {
        variable EXTENSIONValue
        variable EXTENSIONSet
        if {!$EXTENSIONSet} {
            set EXTENSIONSet 1
            set EXTENSIONValue ".jsp"
        }
        return $EXTENSIONValue
    }
    proc staticSet_EXTENSION {value} {
        variable EXTENSIONValue
        variable EXTENSIONSet
        set EXTENSIONSet 1
        set EXTENSIONValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable FORWARDMAKEPAYMENTValue {}
    variable FORWARDMAKEPAYMENTSet 0
    proc staticGet_FORWARDMAKEPAYMENT {} {
        variable FORWARDMAKEPAYMENTValue
        variable FORWARDMAKEPAYMENTSet
        if {!$FORWARDMAKEPAYMENTSet} {
            set FORWARDMAKEPAYMENTSet 1
            set FORWARDMAKEPAYMENTValue "MakePayment.jsp"
        }
        return $FORWARDMAKEPAYMENTValue
    }
    proc staticSet_FORWARDMAKEPAYMENT {value} {
        variable FORWARDMAKEPAYMENTValue
        variable FORWARDMAKEPAYMENTSet
        set FORWARDMAKEPAYMENTSet 1
        set FORWARDMAKEPAYMENTValue $value
    }
    variable PAYMENTOPTIONSValue {}
    variable PAYMENTOPTIONSSet 0
    proc staticGet_PAYMENTOPTIONS {} {
        variable PAYMENTOPTIONSValue
        variable PAYMENTOPTIONSSet
        if {!$PAYMENTOPTIONSSet} {
            set PAYMENTOPTIONSSet 1
            set PAYMENTOPTIONSValue [string cat "PaymentOptions" [::PaymentGatewayPageData::staticGet_EXTENSION]]
        }
        return $PAYMENTOPTIONSValue
    }
    proc staticSet_PAYMENTOPTIONS {value} {
        variable PAYMENTOPTIONSValue
        variable PAYMENTOPTIONSSet
        set PAYMENTOPTIONSSet 1
        set PAYMENTOPTIONSValue $value
    }
    variable STARTCHECKOUTValue {}
    variable STARTCHECKOUTSet 0
    proc staticGet_STARTCHECKOUT {} {
        variable STARTCHECKOUTValue
        variable STARTCHECKOUTSet
        if {!$STARTCHECKOUTSet} {
            set STARTCHECKOUTSet 1
            set STARTCHECKOUTValue [string cat "StartCheckout" [::PaymentGatewayPageData::staticGet_EXTENSION]]
        }
        return $STARTCHECKOUTValue
    }
    proc staticSet_STARTCHECKOUT {value} {
        variable STARTCHECKOUTValue
        variable STARTCHECKOUTSet
        set STARTCHECKOUTSet 1
        set STARTCHECKOUTValue $value
    }
}


