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
# package views.generic.order.history
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::OrderHistoryView]} {
    oo::define ::OrderHistoryView superclass ::HttpStoreComponentView
} else {
oo::class create ::OrderHistoryView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::OrderHistoryView {
    method initDefaults_OrderHistoryView {} {
        my variable logUtil request shipped partiallyShipped processing preprocessing cancelled
        set logUtil {}
        set request {}
        set shipped {}
        set partiallyShipped {}
        set processing {}
        set preprocessing {}
        set cancelled {}
    }
    method initFields_OrderHistoryView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_OrderHistoryView
        next $transformInfoInterface
        my initFields_OrderHistoryView
        my jset request [[my getPageContext] getRequest]
        my jset preprocessing [[my jget request] getParameter [::OrderHistoryData::staticGet_PREPROCESSINGNAME]]
        my jset shipped [[my jget request] getParameter [::OrderHistoryData::staticGet_SHIPPEDNAME]]
        my jset partiallyShipped [[my jget request] getParameter [::OrderHistoryData::staticGet_PARTIALLYSHIPPEDNAME]]
        my jset processing [[my jget request] getParameter [::OrderHistoryData::staticGet_PROCESSINGNAME]]
        my jset cancelled [[my jget request] getParameter [::OrderHistoryData::staticGet_CANCELLEDNAME]]
    }
    

    method toXmlNode {document} {
        my variable logUtil
        try {
            set node [$document createElement [::OrderData::staticGet_ORDERS]]
            set orderHistoryEntity [::OrderHistoryEntity new]
            set orderReviewVector [$orderHistoryEntity getOrders [[my getWeblisketSession] getUserName]]
            set size [$orderReviewVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set orderHistory [$orderReviewVector get $index]
                set orderHistoryNode [$orderHistory toXmlNode $document]
                set orderNode [$document createElement [$orderHistory getPaymentMethod]]
                $node appendChild [$orderHistory toXmlNode $document]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Attempt to View a users order history" [self] "view"
            }
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PREPROCESSINGNAME] [::OrderHistoryData::staticGet_PREPROCESSING]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PROCESSINGNAME] [::OrderHistoryData::staticGet_PROCESSING]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_CANCELLEDNAME] [::OrderHistoryData::staticGet_CANCELLED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_PARTIALLYSHIPPEDNAME] [::OrderHistoryData::staticGet_PARTIALLYSHIPPED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::OrderHistoryData::staticGet_SHIPPEDNAME] [::OrderHistoryData::staticGet_SHIPPED]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [::GLOBALS2::staticGet_VIEWNAME] [::GLOBALS2::staticGet_VIEW]]
            return $node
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
jregisterclass {views.generic.order.history.OrderHistoryView} ::OrderHistoryView {::DomNodeInterface}

namespace eval ::OrderHistoryView {
}


