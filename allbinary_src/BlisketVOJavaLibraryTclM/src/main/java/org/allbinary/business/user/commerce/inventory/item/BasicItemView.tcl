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

if {[info object isa class ::BasicItemView]} {
    oo::define ::BasicItemView superclass ::JObject
} else {
oo::class create ::BasicItemView {
    superclass ::JObject
}
}

oo::define ::BasicItemView {
    method initDefaults_BasicItemView {} {
        my variable logUtil commonStrings basicItemData itemInterface vector
        set logUtil {}
        set commonStrings {}
        set basicItemData {}
        set itemInterface {}
        set vector {}
    }
    method initFields_BasicItemView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        return
    }
    
    constructor {itemInterface vector} {
        my initDefaults_BasicItemView
        next
        my initFields_BasicItemView
        my jset itemInterface $itemInterface
        my jset vector $vector
    }
    

    method toXmlNode {document} {
        my variable basicItemData itemInterface vector
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "toXmlNode"
        }
        set hashMap [$itemInterface toHashMap]
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        $hashMap put [$basicItemData jget IMAGE] $EMPTY_STRING
        set stringUtil [::StringUtil::getInstance]
        set keySet [$hashMap keySet]
        set node [$document createElement [$basicItemData jget ITEM]]
        set nameArray [$keySet toArray]
        set size2 [$nameArray length]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            set name [$nameArray get $index]
            set value [$hashMap get $name]
            set value [$stringUtil getNonNull $value]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        set totalNode [::ModDomHelper::createNameValueNodes $document [$basicItemData jget TOTAL] [jstr [$itemInterface getTotal]]]
        $node appendChild $totalNode
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set domNodeInterface [$vector get $index]
            set customNode [$domNodeInterface toXmlNode $document]
            $node appendChild $customNode
        }
        return $node
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method view {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.BasicItemView} ::BasicItemView {::DomNodeInterface}

namespace eval ::BasicItemView {
}


