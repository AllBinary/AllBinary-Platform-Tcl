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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OrderView}

if {[info object isa class ::ValidationView]} {
    oo::define ::ValidationView superclass ::OrderView
} else {
oo::class create ::ValidationView {
    superclass ::OrderView
}
}

oo::define ::ValidationView {
    method initDefaults_ValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ValidationView
        next $transformInfoInterface
        my initFields_ValidationView
    }
    

    method isValid {} {
        try {
            set valid true
            if {[expr {[[my jget order] isIdValid] == false}]} {
                return false
            } else {
                my jset orderHistory [::OrderHistoryFactory::getInstance [[my jget order] getId]]
                if {[expr {[expr {[my jget orderHistory] eq {}}] || [expr {[[my jget orderHistory] isValid] == false}]}]} {
                    return false
                }
                set orderItems [::OrderItemsEntity new]
                my jset basketReview [$orderItems getBasketReview [[my jget order] getId]]
                if {[expr {[expr {[my jget basketReview] eq {}}] || [expr {[[my jget basketReview] isValid] == false}]}]} {
                    return false
                }
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[[my jget order] isIdValid] == false}]} {
                $stringBuffer append [[my jget order] getIdValidationInfo]
            } else {
                my jset orderHistory [::OrderHistoryFactory::getInstance [[my jget order] getId]]
                if {[expr {[expr {[my jget orderHistory] eq {}}] || [expr {[[my jget orderHistory] isValid] == false}]}]} {
                    $stringBuffer append "Order History data error for: "
                    $stringBuffer append [[my jget order] getId]
                    $stringBuffer append "<br />"
                }
                set orderItems [::OrderItemsEntity new]
                my jset basketReview [$orderItems getBasketReview [[my jget order] getId]]
                if {[expr {[my jget basketReview] eq {}}]} {
                    $stringBuffer append "Order Items data error - does not exist for: "
                    $stringBuffer append [[my jget order] getId]
                    $stringBuffer append "<br />"
                } elseif {[expr {[[my jget basketReview] isValid] == false}]} {
                    $stringBuffer append "Order Items data error - not valid for: "
                    $stringBuffer append [[my jget order] getId]
                    $stringBuffer append "<br />"
                }
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.order.ValidationView} ::ValidationView {::ValidationComponentInterface}

namespace eval ::ValidationView {
}


