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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CssStyleValidation}

if {[info object isa class ::EditCssStyleValidation]} {
    oo::define ::EditCssStyleValidation superclass ::CssStyleValidation
} else {
oo::class create ::EditCssStyleValidation {
    superclass ::CssStyleValidation
}
}

oo::define ::EditCssStyleValidation {
    method initDefaults_EditCssStyleValidation {} {
    }
    method initFields_EditCssStyleValidation {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_EditCssStyleValidation_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Document}]} {
                lassign $jctorArgs document
                lappend jctorCalls [list jctor_EditCssStyleValidation_2 {*}$jctorArgs]
                next $document
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_EditCssStyleValidation_3 {*}$jctorArgs]
                next $hashMap
                break
            }
            ::error "No matching EditCssStyleValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_EditCssStyleValidation_1 {} {
    }
    
    method jctor_EditCssStyleValidation_2 {document} {
        
    }
    
    method jctor_EditCssStyleValidation_3 {hashMap} {
        
    }
    

    method isValid {} {
        return [my [jsupermethod [self class] isValid]]
    }
    

    method validationInfo {} {
        return [my [jsupermethod [self class] validationInfo]]
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method toXmlNode {document} {
        set node [$document createElement [[::StylesData::getInstance] jget NAME]]
        set styleNode [$document createElement [[::StyleData::getInstance] jget NAME]]
        $node appendChild $styleNode
        $styleNode appendChild [[::ColorsView new] toXmlNode $document]
        set size [[my jget cssStyleElementVector] size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set styleDomNodeInterface [[my jget cssStyleElementVector] get $i]
            $styleNode appendChild [$styleDomNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation} ::EditCssStyleValidation {::ValidationInterface ::DomNodeInterface}

namespace eval ::EditCssStyleValidation {
}


