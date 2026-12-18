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

if {[info object isa class ::ItemView]} {
    oo::define ::ItemView superclass ::JObject
} else {
oo::class create ::ItemView {
    superclass ::JObject
}
}

oo::define ::ItemView {
    method initDefaults_ItemView {} {
        my variable itemInterface vector
        set itemInterface {}
        set vector {}
    }
    method initFields_ItemView {} {
        
        
        return
    }
    
    constructor {itemInterface vector} {
        my initDefaults_ItemView
        next
        my jset itemInterface $itemInterface
        my jset vector $vector
    }
    

    method toXmlNode {document} {
        my variable itemInterface
        set hashMap [$itemInterface toHashMap]
        set keySet [$hashMap keySet]
        set node [$document createElement [::ItemData::staticGet_ITEM]]
        set basicItemView [::BasicItemView new $itemInterface [my jget vector]]
        $node appendChild [$basicItemView toXmlNode $document]
        set stringUtil [::StringUtil::getInstance]
        set nameArray [$keySet toArray]
        set size [$nameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set name [$nameArray get $index]
            set value [$hashMap get $name]
            set value [$stringUtil getNonNull $value]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        set shippingAddressNode [$document createElement [::StreetAddressData::staticGet_NAME]]
        $shippingAddressNode appendChild [[$itemInterface getShippingAddress] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.ItemView} ::ItemView

namespace eval ::ItemView {
}


