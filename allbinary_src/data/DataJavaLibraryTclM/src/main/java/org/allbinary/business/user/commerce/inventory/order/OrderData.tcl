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
# package org.allbinary.business.user.commerce.inventory.order

if {[info object isa class ::OrderData]} {
    oo::define ::OrderData superclass ::JObject
} else {
oo::class create ::OrderData {
    superclass ::JObject
}
}

oo::define ::OrderData {
    method initDefaults_OrderData {} {
    }
    method initFields_OrderData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderData} ::OrderData

namespace eval ::OrderData {
    variable ORDERSValue {}
    variable ORDERSSet 0
    proc staticGet_ORDERS {} {
        variable ORDERSValue
        variable ORDERSSet
        if {!$ORDERSSet} {
            set ORDERSSet 1
            set ORDERSValue "ORDERS"
        }
        return $ORDERSValue
    }
    proc staticSet_ORDERS {value} {
        variable ORDERSValue
        variable ORDERSSet
        set ORDERSSet 1
        set ORDERSValue $value
    }
    variable ORDERValue {}
    variable ORDERSet 0
    proc staticGet_ORDER {} {
        variable ORDERValue
        variable ORDERSet
        if {!$ORDERSet} {
            set ORDERSet 1
            set ORDERValue "ORDER"
        }
        return $ORDERValue
    }
    proc staticSet_ORDER {value} {
        variable ORDERValue
        variable ORDERSet
        set ORDERSet 1
        set ORDERValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "ORDER_ID"
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable CUSTOMERCOMMENTValue {}
    variable CUSTOMERCOMMENTSet 0
    proc staticGet_CUSTOMERCOMMENT {} {
        variable CUSTOMERCOMMENTValue
        variable CUSTOMERCOMMENTSet
        if {!$CUSTOMERCOMMENTSet} {
            set CUSTOMERCOMMENTSet 1
            set CUSTOMERCOMMENTValue "ORDER_CUSTOMER_COMMENT"
        }
        return $CUSTOMERCOMMENTValue
    }
    proc staticSet_CUSTOMERCOMMENT {value} {
        variable CUSTOMERCOMMENTValue
        variable CUSTOMERCOMMENTSet
        set CUSTOMERCOMMENTSet 1
        set CUSTOMERCOMMENTValue $value
    }
    variable CUSTOMERCANCELCOMMENTValue {}
    variable CUSTOMERCANCELCOMMENTSet 0
    proc staticGet_CUSTOMERCANCELCOMMENT {} {
        variable CUSTOMERCANCELCOMMENTValue
        variable CUSTOMERCANCELCOMMENTSet
        if {!$CUSTOMERCANCELCOMMENTSet} {
            set CUSTOMERCANCELCOMMENTSet 1
            set CUSTOMERCANCELCOMMENTValue "ORDER_CUSTOMER_CANCEL_COMMENT"
        }
        return $CUSTOMERCANCELCOMMENTValue
    }
    proc staticSet_CUSTOMERCANCELCOMMENT {value} {
        variable CUSTOMERCANCELCOMMENTValue
        variable CUSTOMERCANCELCOMMENTSet
        set CUSTOMERCANCELCOMMENTSet 1
        set CUSTOMERCANCELCOMMENTValue $value
    }
    variable STORECOMMENTValue {}
    variable STORECOMMENTSet 0
    proc staticGet_STORECOMMENT {} {
        variable STORECOMMENTValue
        variable STORECOMMENTSet
        if {!$STORECOMMENTSet} {
            set STORECOMMENTSet 1
            set STORECOMMENTValue "ORDER_STORE_COMMENT"
        }
        return $STORECOMMENTValue
    }
    proc staticSet_STORECOMMENT {value} {
        variable STORECOMMENTValue
        variable STORECOMMENTSet
        set STORECOMMENTSet 1
        set STORECOMMENTValue $value
    }
    variable STORECANCELCOMMENTValue {}
    variable STORECANCELCOMMENTSet 0
    proc staticGet_STORECANCELCOMMENT {} {
        variable STORECANCELCOMMENTValue
        variable STORECANCELCOMMENTSet
        if {!$STORECANCELCOMMENTSet} {
            set STORECANCELCOMMENTSet 1
            set STORECANCELCOMMENTValue "ORDER_STORE_CANCEL_COMMENT"
        }
        return $STORECANCELCOMMENTValue
    }
    proc staticSet_STORECANCELCOMMENT {value} {
        variable STORECANCELCOMMENTValue
        variable STORECANCELCOMMENTSet
        set STORECANCELCOMMENTSet 1
        set STORECANCELCOMMENTValue $value
    }
}


