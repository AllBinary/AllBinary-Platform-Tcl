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
# package views.generic.basket.mini
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::MiniBasketView]} {
    oo::define ::MiniBasketView superclass ::HttpStoreComponentView
} else {
oo::class create ::MiniBasketView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::MiniBasketView {
    method initDefaults_MiniBasketView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_MiniBasketView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_MiniBasketView
        next $transformInfoInterface
        my initFields_MiniBasketView
    }
    

    method toXmlNode {document} {
        try {
            set basketInterface [[[my getWeblisketSession] getOrder] getBasket]
            set basketNode [$document createElement [::BasketData::staticGet_BASKET]]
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
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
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
jregisterclass {views.generic.basket.mini.MiniBasketView} ::MiniBasketView {::DomNodeInterface}

namespace eval ::MiniBasketView {
}


