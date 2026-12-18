#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# II
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::MetasValidation]} {
    oo::define ::MetasValidation superclass ::Validation
} else {
oo::class create ::MetasValidation {
    superclass ::Validation
}
}

oo::define ::MetasValidation {
    method initDefaults_MetasValidation {} {
        my variable logUtil storeFrontInterface metaValidationVector
        set logUtil {}
        set storeFrontInterface {}
        set metaValidationVector {}
    }
    method initFields_MetasValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_MetasValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs storeName
                lappend jctorCalls [list jctor_MetasValidation_1 {*}$jctorArgs]
                next 
                my initFields_MetasValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_MetasValidation_2 {*}$jctorArgs]
                next 
                my initFields_MetasValidation
                break
            }
            ::error "No matching MetasValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_MetasValidation_1 {storeName} {
        my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        my jset metaValidationVector [::BasicArrayListD new]
        set contentValue [string cat [[my jget storeFrontInterface] getName] " E-Commerce Site"]
        set keywordsMetaValidation [::MetaValidation new [[::HtmlMetaAttributeDataFactory::getInstance] jget NAME] "Keywords" [[::HtmlMetaAttributeValuesData::getInstance] jget KEYWORDS] $contentValue]
        set abstractMetaValidation [::MetaValidation new [[::HtmlMetaAttributeDataFactory::getInstance] jget NAME] "Abstract" [[::HtmlMetaAttributeValuesData::getInstance] jget ABSTRACT] $contentValue]
        set descriptionMetaValidation [::MetaValidation new [[::HtmlMetaAttributeDataFactory::getInstance] jget NAME] "Description" [[::HtmlMetaAttributeValuesData::getInstance] jget DESCRIPTION] $contentValue]
        [my jget metaValidationVector] add $keywordsMetaValidation
        [my jget metaValidationVector] add $abstractMetaValidation
        [my jget metaValidationVector] add $descriptionMetaValidation
    }
    
    method jctor_MetasValidation_2 {document} {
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
        my variable metaValidationVector
        set node [$document createElement [[::HtmlMetasData::getInstance] jget NAME]]
        set metaArray [$metaValidationVector toArrayType [jarray [$metaValidationVector size] {} {ClassOrInterfaceType}]]
        set size [$metaArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set metaValidation [$metaArray get $i]
            $node appendChild [$metaValidation toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation} ::MetasValidation {::DomNodeInterface}

namespace eval ::MetasValidation {
}


