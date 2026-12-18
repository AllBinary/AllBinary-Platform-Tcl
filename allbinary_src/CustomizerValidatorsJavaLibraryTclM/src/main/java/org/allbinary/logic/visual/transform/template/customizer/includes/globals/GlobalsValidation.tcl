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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::GlobalsValidation]} {
    oo::define ::GlobalsValidation superclass ::Validation
} else {
oo::class create ::GlobalsValidation {
    superclass ::Validation
}
}

oo::define ::GlobalsValidation {
    method initDefaults_GlobalsValidation {} {
        my variable logUtil storeFrontInterface
        set logUtil {}
        set storeFrontInterface {}
    }
    method initFields_GlobalsValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_GlobalsValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs storeName
                lappend jctorCalls [list jctor_GlobalsValidation_1 {*}$jctorArgs]
                next 
                my initFields_GlobalsValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_GlobalsValidation_2 {*}$jctorArgs]
                next 
                my initFields_GlobalsValidation
                break
            }
            ::error "No matching GlobalsValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GlobalsValidation_1 {storeName} {
        my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
    }
    
    method jctor_GlobalsValidation_2 {document} {
        ::error [jexception Exception [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED]]
    }
    

    method isValid {} {
        try {
            set valid true
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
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
    

    method toXmlNode {document} {
        set node [$document createElement [::GlobalsData::staticGet_NAME]]
        $node appendChild [[::StoreFrontView new [my jget storeFrontInterface]] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation} ::GlobalsValidation {::DomNodeInterface}

namespace eval ::GlobalsValidation {
}


