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
# package views.admin.orderhistory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::UserNameOrderHistoryView]} {
    oo::define ::UserNameOrderHistoryView superclass ::HttpStoreComponentView
} else {
oo::class create ::UserNameOrderHistoryView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::UserNameOrderHistoryView {
    method initDefaults_UserNameOrderHistoryView {} {
        my variable logUtil request userName shipped partiallyShipped processing preprocessing cancelled ON
        set logUtil {}
        set request {}
        set userName {}
        set shipped {}
        set partiallyShipped {}
        set processing {}
        set preprocessing {}
        set cancelled {}
        set ON {}
    }
    method initFields_UserNameOrderHistoryView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        my jset ON "on"
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_UserNameOrderHistoryView
        next $transformInfoInterface
        my initFields_UserNameOrderHistoryView
        my jset request [[my getPageContext] getRequest]
        my jset userName [[my jget request] getParameter [::UserData::staticGet_USERNAME]]
        my jset preprocessing [[my jget request] getParameter [::OrderHistoryData::staticGet_PREPROCESSINGNAME]]
        my jset shipped [[my jget request] getParameter [::OrderHistoryData::staticGet_SHIPPEDNAME]]
        my jset partiallyShipped [[my jget request] getParameter [::OrderHistoryData::staticGet_PARTIALLYSHIPPEDNAME]]
        my jset processing [[my jget request] getParameter [::OrderHistoryData::staticGet_PROCESSINGNAME]]
        my jset cancelled [[my jget request] getParameter [::OrderHistoryData::staticGet_CANCELLEDNAME]]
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
    

    method toXmlNode {document} {
        my variable logUtil
        try {
            set node [$document createElement [::OrderData::staticGet_ORDERS]]
            set orderHistoryEntity [::OrderHistoryEntity new]
            set orderReviewVector [$orderHistoryEntity getOrders [my jget userName]]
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
            return {}
        }
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF "Started" [self] [[my jget commonStrings] jget IS_VALID]
        }
        if {[expr {[[::UserName::getInstance] isValid [my jget userName]] == true}]} {
            return true
        }
        return false
            return
        }
        return [next {*}$args]
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        my variable userName
        if {[expr {$userName eq {}}]} {
            return "No User Name Specified<br />"
        }
        if {[expr {[[::UserName::getInstance] isValid $userName] == false}]} {
            return "Invalid User Name<br />"
        }
        return "Unknown Error<br />"
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.orderhistory.UserNameOrderHistoryView} ::UserNameOrderHistoryView {::ValidationComponentInterface ::DomNodeInterface}

namespace eval ::UserNameOrderHistoryView {
}


