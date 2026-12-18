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
# package views.generic.basket
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::BasketView]} {
    oo::define ::BasketView superclass ::HttpStoreComponentView
} else {
oo::class create ::BasketView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::BasketView {
    method initDefaults_BasketView {} {
        my variable logUtil request
        set logUtil {}
        set request {}
    }
    method initFields_BasketView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_BasketView
        next $transformInfoInterface
        my initFields_BasketView
        my jset request [[my getPageContext] getRequest]
    }
    

    method toXmlNode {document} {
        my variable logUtil
        try {
            set inventoryEntity [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            set basketInterface [[[my getWeblisketSession] getOrder] getBasket]
            set basketNode [$document createElement [::BasketData::staticGet_BASKET]]
            set itemsAndNumberInBasket [$basketInterface getItems]
            set numberOfResults 1
            set items [$itemsAndNumberInBasket keySet]
            set productArray [$items toArray]
            set size [$productArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set product [jstringfrom [$productArray get $index]]
                set itemInterface [$inventoryEntity getItem $product]
                if {[expr {$itemInterface ne {}}]} {
                    set basicItemView [::BasicItemView new $itemInterface [::BasicArrayListD new]]
                    set node [$basicItemView toXmlNode $document]
                    set numberInBasket [jstr [$basketInterface getNumberOf $product]]
                    $node appendChild [::ModDomHelper::createNameValueNodes $document [::BasketData::staticGet_ITEMTOTALINBASKET] $numberInBasket]
                    set itemPrice [$itemInterface getPrice]
                    set itemTotal [::Money new $itemPrice]
                    $itemTotal multiply [junbox [$basketInterface getNumberOf $product] intValue]
                    $node appendChild [::ModDomHelper::createNameValueNodes $document [::BasketData::staticGet_ITEMTOTAL] [jstr $itemTotal]]
                    $basketNode appendChild $node
                } else {
                    $logUtil putF [string cat "Product Failed: " $product] [self] "toXmlNode"
                }
                jpostincr numberOfResults 1
            }
            set totalNumberNode [$document createElement [::SearchData::staticGet_TOTAL_NUMBER_ITEMS]]
            set totalNumberTextNode [$document createTextNode [jstr [$basketInterface getNumberOfItems]]]
            $totalNumberNode appendChild $totalNumberTextNode
            set totalWeightNode [$document createElement [::BasketData::staticGet_TOTALWEIGHT]]
            set totalWeightTextNode [$document createTextNode [jstr [$basketInterface getTotalWeight]]]
            $totalWeightNode appendChild $totalWeightTextNode
            set subTotalNode [$document createElement [::BasketData::staticGet_SUBTOTAL]]
            set subTotalTextNode [$document createTextNode [jstr [$basketInterface getSubTotal]]]
            $subTotalNode appendChild $subTotalTextNode
            $basketNode appendChild $totalNumberNode
            $basketNode appendChild $totalWeightNode
            $basketNode appendChild $subTotalNode
            return $basketNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.generic.basket.BasketView} ::BasketView {::DomNodeInterface}

namespace eval ::BasketView {
}


