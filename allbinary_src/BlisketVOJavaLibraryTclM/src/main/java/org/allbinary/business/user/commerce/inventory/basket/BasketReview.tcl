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

if {[info object isa class ::BasketReview]} {
    oo::define ::BasketReview superclass ::JObject
} else {
oo::class create ::BasketReview {
    superclass ::JObject
}
}

oo::define ::BasketReview {
    method initDefaults_BasketReview {} {
        my variable items
        set items {}
    }
    method initFields_BasketReview {} {
        my jset items [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_BasketReview
        next
        my initFields_BasketReview
    }
    

    method isValid {} {
        return true
    }
    

    method addItem {item} {
        [my jget items] add $item
    }
    

    method getItems {} {
        return [my jget items]
    }
    

    method removeItem {id} {
        my variable items
        set itemArray [$items toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            if {[expr {[[$item getId] compareTo $id] == 0}]} {
                $items remove $item
            }
        }
    }
    

    method adjustItem {id num} {
        set itemArray [[my jget items] toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            if {[expr {[[$item getId] compareTo $id] == 0}]} {
                $item setNumber $num
            }
        }
    }
    

    method getTotalWeight {} {
        set weightFloat 0.0
        set itemArray [[my jget items] toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            set weightFloat [expr {$weightFloat + [junbox [$item getWeight] floatValue]}]
        }
        return [jstr $weightFloat]
    }
    

    method getNumberOfItems {} {
        return [[my jget items] size]
    }
    

    method getIds {} {
        set idSet [::HashSet new]
        set itemArray [[my jget items] toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            $idSet add [$item getId]
        }
        return $idSet
    }
    

    method getNumberOf {id} {
        set itemArray [[my jget items] toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            if {[expr {[[$item getId] compareTo $id] == 0}]} {
                return [$item getNumber]
            }
        }
        return 0
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::BasketData::staticGet_BASKET]]
        set itemArray [[my jget items] toArray]
        set size [$itemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$itemArray get $index]
            $node appendChild [[::ItemView new $item [::BasicArrayListD new]] toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.basket.BasketReview} ::BasketReview

namespace eval ::BasketReview {
}


