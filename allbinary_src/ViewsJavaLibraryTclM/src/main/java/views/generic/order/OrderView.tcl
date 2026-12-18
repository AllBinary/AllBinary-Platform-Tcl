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
# package views.generic.order
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::OrderView]} {
    oo::define ::OrderView superclass ::HttpStoreComponentView
} else {
oo::class create ::OrderView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::OrderView {
    method initDefaults_OrderView {} {
        my variable logUtil request order orderHistory basketReview
        set logUtil {}
        set request {}
        set order {}
        set orderHistory {}
        set basketReview {}
    }
    method initFields_OrderView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_OrderView
        next $transformInfoInterface
        my initFields_OrderView
        my jset request [[my getPageContext] getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable order
        set id [[my jget request] getParameter [::OrderData::staticGet_ID]]
        if {[expr {$id eq {}}]} {
            set id [[[my getWeblisketSession] getOrder] getId]
        }
        my jset order [::Order new [::Basket new]]
        $order setId $id
    }
    

    method toXmlNode {document} {
        my variable orderHistory
        try {
            set orderHistoryNode [$orderHistory toXmlNode $document]
            set node [$document createElement [$orderHistory getPaymentMethod]]
            $orderHistoryNode appendChild [[my jget basketReview] toXmlNode $document]
            $node appendChild $orderHistoryNode
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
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
jregisterclass {views.generic.order.OrderView} ::OrderView {::DomNodeInterface}

namespace eval ::OrderView {
}


