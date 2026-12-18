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
# package org.allbinary.business.user.commerce.inventory.basket

if {[info object isa class ::BasketInterface]} {
    oo::define ::BasketInterface superclass ::JObject
} else {
oo::class create ::BasketInterface {
    superclass ::JObject
}
}

oo::define ::BasketInterface {
    method initDefaults_BasketInterface {} {
    }
    method initFields_BasketInterface {} {
        return
    }
    

    method addItem {id num} {
        ::error [jexception AbstractMethodError addItem]
    }
    

    method removeItem {id} {
        ::error [jexception AbstractMethodError removeItem]
    }
    

    method adjustItem {id num} {
        ::error [jexception AbstractMethodError adjustItem]
    }
    

    method getTotalWeight {} {
        ::error [jexception AbstractMethodError getTotalWeight]
    }
    

    method getNumberOfItems {} {
        ::error [jexception AbstractMethodError getNumberOfItems]
    }
    

    method getIds {} {
        ::error [jexception AbstractMethodError getIds]
    }
    

    method getItems {} {
        ::error [jexception AbstractMethodError getItems]
    }
    

    method getNumberOf {product} {
        ::error [jexception AbstractMethodError getNumberOf]
    }
    

    method getSubTotal {} {
        ::error [jexception AbstractMethodError getSubTotal]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.basket.BasketInterface} ::BasketInterface

namespace eval ::BasketInterface {
}


