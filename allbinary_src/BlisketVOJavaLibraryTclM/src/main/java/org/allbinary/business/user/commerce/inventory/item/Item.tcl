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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicItem}

if {[info object isa class ::Item]} {
    oo::define ::Item superclass ::BasicItem
} else {
oo::class create ::Item {
    superclass ::BasicItem
}
}

oo::define ::Item {
    method initDefaults_Item {} {
        my variable group tax shippingType shippingCost shippedDate shippingAddress special
        set group {}
        set tax {}
        set shippingType {}
        set shippingCost {}
        set shippedDate {}
        set shippingAddress {}
        set special {}
    }
    method initFields_Item {} {
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_Item
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs itemHashMap
                lappend jctorCalls [list jctor_Item_1 {*}$jctorArgs]
                next $itemHashMap
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_Item_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching Item constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Item_1 {itemHashMap} {
        
        my setData $itemHashMap
    }
    
    method jctor_Item_2 {} {
        set EMPTY [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset group $EMPTY
        my jset tax $EMPTY
        my jset shippingType $EMPTY
        my jset shippingCost $EMPTY
        my jset shippingAddress [::StreetAddress new]
    }
    

    method setData {itemHashMap} {
        my jset group [$itemHashMap get [::ShippingMethodData::staticGet_GROUP]]
        my jset tax [$itemHashMap get [::OrderHistoryData::staticGet_TAX]]
        my jset shippingType [$itemHashMap get [::ShippingMethodData::staticGet_NAME]]
        my jset shippingCost [$itemHashMap get [::ShippingMethodData::staticGet_COST]]
        my jset shippedDate [$itemHashMap get [::OrderHistoryData::staticGet_SHIPPEDDATE]]
        $itemHashMap put [::StreetAddressData::staticGet_NAME] [$itemHashMap get [::ShippingAddressData::staticGet_NAME]]
        $itemHashMap put [::StreetAddressData::staticGet_STREET] [$itemHashMap get [::ShippingAddressData::staticGet_STREET]]
        $itemHashMap put [::StreetAddressData::staticGet_CITY] [$itemHashMap get [::ShippingAddressData::staticGet_CITY]]
        $itemHashMap put [::StreetAddressData::staticGet_STATE] [$itemHashMap get [::ShippingAddressData::staticGet_STATE]]
        $itemHashMap put [::StreetAddressData::staticGet_CODE] [$itemHashMap get [::ShippingAddressData::staticGet_CODE]]
        $itemHashMap put [::StreetAddressData::staticGet_COUNTRY] [$itemHashMap get [::ShippingAddressData::staticGet_COUNTRY]]
        my jset shippingAddress [::StreetAddress new $itemHashMap]
    }
    

    method setGroup {value} {
        my jset group $value
    }
    

    method setTax {value} {
        my jset tax $value
    }
    

    method setShippingType {value} {
        my jset shippingType $value
    }
    

    method setShippingCost {value} {
        my jset shippingCost $value
    }
    

    method setShippingAddress {value} {
        my jset shippingAddress $value
    }
    

    method setSpecial {value} {
        my jset special $value
    }
    

    method getGroup {} {
        return [my jget group]
    }
    

    method getTax {} {
        return [my jget tax]
    }
    

    method getShippingType {} {
        return [my jget shippingType]
    }
    

    method getShippingCost {} {
        return [my jget shippingCost]
    }
    

    method getShippingAddress {} {
        return [my jget shippingAddress]
    }
    

    method getSpecial {} {
        return [my jget special]
    }
    

    method toHashMap {} {
        set hashMap [my [jsupermethod [self class] toHashMap]]
        $hashMap put [::ShippingMethodData::staticGet_GROUP] [my jget group]
        $hashMap put [::OrderHistoryData::staticGet_TAX] [my jget tax]
        $hashMap put [::ShippingMethodData::staticGet_NAME] [my jget shippingType]
        $hashMap put [::ShippingMethodData::staticGet_COST] [my jget shippingCost]
        $hashMap put [::OrderHistoryData::staticGet_SHIPPEDDATE] [my jget shippedDate]
        $hashMap put [[::EntryData::getInstance] jget SPECIAL] [my jget special]
        return $hashMap
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.Item} ::Item {::OrderItemInterface}

namespace eval ::Item {
}


