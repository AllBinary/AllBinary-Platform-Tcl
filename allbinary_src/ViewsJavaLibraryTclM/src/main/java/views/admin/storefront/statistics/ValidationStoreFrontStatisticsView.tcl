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
# package views.admin.storefront.statistics
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreFrontStatisticsComponent}

#extends StoreFrontComponent
if {[info object isa class ::ValidationStoreFrontStatisticsView]} {
    oo::define ::ValidationStoreFrontStatisticsView superclass ::StoreFrontStatisticsComponent
} else {
oo::class create ::ValidationStoreFrontStatisticsView {
    superclass ::StoreFrontStatisticsComponent
}
}

oo::define ::ValidationStoreFrontStatisticsView {
    method initDefaults_ValidationStoreFrontStatisticsView {} {
        my variable logUtil newStoreFrontInterface
        set logUtil {}
        set newStoreFrontInterface {}
    }
    method initFields_ValidationStoreFrontStatisticsView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ValidationStoreFrontStatisticsView
        next $transformInfoInterface
        my initFields_ValidationStoreFrontStatisticsView
    }
    

    method isValid {} {
        try {
            set valid true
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
            $stringBuffer append "Never"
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
jregisterclass {views.admin.storefront.statistics.ValidationStoreFrontStatisticsView} ::ValidationStoreFrontStatisticsView {::ValidationComponentInterface}

namespace eval ::ValidationStoreFrontStatisticsView {
}


