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
# package org.allbinary.business.category.properties
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryPropertiesView}

if {[info object isa class ::CategoryPropertiesValidationView]} {
    oo::define ::CategoryPropertiesValidationView superclass ::CategoryPropertiesView
} else {
oo::class create ::CategoryPropertiesValidationView {
    superclass ::CategoryPropertiesView
}
}

oo::define ::CategoryPropertiesValidationView {
    method initDefaults_CategoryPropertiesValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CategoryPropertiesValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {categoryPropertiesInterface} {
        my initDefaults_CategoryPropertiesValidationView
        next $categoryPropertiesInterface
        my initFields_CategoryPropertiesValidationView
    }
    

    method isValid {} {
        return [[my jget categoryPropertiesInterface] isValid]
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[my jget categoryPropertiesInterface] validationInfo]
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation info error" [self] "validationInfo()" $e
            }
            return "Error Validating Data"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.business.category.properties.CategoryPropertiesValidationView} ::CategoryPropertiesValidationView {::ValidationInterface}

namespace eval ::CategoryPropertiesValidationView {
}


