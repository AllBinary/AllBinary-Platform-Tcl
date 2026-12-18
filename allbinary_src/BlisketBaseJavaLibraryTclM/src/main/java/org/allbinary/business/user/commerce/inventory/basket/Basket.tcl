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

if {[info object isa class ::Basket]} {
    oo::define ::Basket superclass ::JObject
} else {
oo::class create ::Basket {
    superclass ::JObject
}
}

oo::define ::Basket {
    method initDefaults_Basket {} {
        my variable items
        set items {}
    }
    method initFields_Basket {} {
        my jset items [[::StdUtil::getInstance] createHashMap]
        return
    }
    
    constructor {} {
        my initDefaults_Basket
        next
        my initFields_Basket
    }
    

    method addItem {id num} {
        my variable items
        if {[$items containsKey $id]} {
            set oldNumStr [jstringfrom [$items get $id]]
            set oldNumInt [jstr $oldNumStr]
            set numInt [jstr $num]
            set newNumInt [jint [expr {[junbox $oldNumInt intValue] + [junbox $numInt intValue]}]]
            $items put $id [jstr $newNumInt]
        } else {
            $items put $id $num
        }
    }
    

    method removeItem {id} {
        [my jget items] remove $id
    }
    

    method adjustItem {id num} {
        my variable items
        if {[expr {[junbox [jstr $num] intValue] > 0}]} {
            $items put $id $num
        } else {
            $items remove $id
        }
    }
    

    method getTotalWeight {} {
        set itemsAndNumberInBasket [my getItems]
        set totalWeight [::Money new]
        if {[expr {[$itemsAndNumberInBasket size] > 0}]} {
            set items [$itemsAndNumberInBasket keySet]
            set product {}
            set weightFloat {}
            set itemArray [$items toArray]
            set size [$itemArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set product [jstringfrom [$itemArray get $index]]
                set weightFloat [[::InventoryEntity new] getWeight $product]
                set weightFloat [expr {[junbox [my getNumberOf $product] floatValue] * [junbox $weightFloat floatValue]}]
                $totalWeight add [jstr $weightFloat]
            }
        }
        return [jstr $totalWeight]
    }
    

    method getNumberOfItems {} {
        return [[my jget items] size]
    }
    

    method getIds {} {
        set set [[my jget items] keySet]
        return $set
    }
    

    method getItems {} {
        return [my jget items]
    }
    

    method getNumberOf {product} {
        set numStr [[my jget items] get $product]
        return [jstr $numStr]
    }
    

    method getSubTotal {} {
        set itemsAndNumberInBasket [my getItems]
        set subTotal [::Money new]
        if {[expr {[$itemsAndNumberInBasket size] > 0}]} {
            set items [$itemsAndNumberInBasket keySet]
            set inventoryEntityFactory [::InventoryEntityFactory::getInstance]
            set inventoryEntity [$inventoryEntityFactory getInventoryEntityInstance]
            set itemArray [$items toArray]
            set size [$itemArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set product [jstringfrom [$itemArray get $index]]
                set itemInterface [$inventoryEntity getItem $product]
                set productTotal [$itemInterface getPrice]
                $productTotal multiply [junbox [my getNumberOf $product] intValue]
                $subTotal add [jstr $productTotal]
            }
        }
        return $subTotal
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.basket.Basket} ::Basket {::BasketInterface ::Serializable}

namespace eval ::Basket {
}


