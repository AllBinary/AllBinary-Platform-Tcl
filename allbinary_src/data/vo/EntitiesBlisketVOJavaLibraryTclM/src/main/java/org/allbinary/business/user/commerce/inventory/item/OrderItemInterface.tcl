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
# package org.allbinary.business.user.commerce.inventory.item

if {[info object isa class ::OrderItemInterface]} {
    oo::define ::OrderItemInterface superclass ::JObject
} else {
oo::class create ::OrderItemInterface {
    superclass ::JObject
}
}

oo::define ::OrderItemInterface {
    method initDefaults_OrderItemInterface {} {
    }
    method initFields_OrderItemInterface {} {
        return
    }
    

    method setGroup {value} {
        ::error [jexception AbstractMethodError setGroup]
    }
    

    method setTax {value} {
        ::error [jexception AbstractMethodError setTax]
    }
    

    method setShippingType {value} {
        ::error [jexception AbstractMethodError setShippingType]
    }
    

    method setShippingCost {value} {
        ::error [jexception AbstractMethodError setShippingCost]
    }
    

    method setShippingAddress {value} {
        ::error [jexception AbstractMethodError setShippingAddress]
    }
    

    method setSpecial {value} {
        ::error [jexception AbstractMethodError setSpecial]
    }
    

    method getGroup {} {
        ::error [jexception AbstractMethodError getGroup]
    }
    

    method getTax {} {
        ::error [jexception AbstractMethodError getTax]
    }
    

    method getShippingType {} {
        ::error [jexception AbstractMethodError getShippingType]
    }
    

    method getShippingCost {} {
        ::error [jexception AbstractMethodError getShippingCost]
    }
    

    method getShippingAddress {} {
        ::error [jexception AbstractMethodError getShippingAddress]
    }
    

    method getSpecial {} {
        ::error [jexception AbstractMethodError getSpecial]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.OrderItemInterface} ::OrderItemInterface {::ItemInterface}

namespace eval ::OrderItemInterface {
}


