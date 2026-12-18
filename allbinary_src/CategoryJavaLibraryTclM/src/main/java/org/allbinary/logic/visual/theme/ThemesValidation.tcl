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
# package org.allbinary.logic.visual.theme
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::ThemesValidation]} {
    oo::define ::ThemesValidation superclass ::Validation
} else {
oo::class create ::ThemesValidation {
    superclass ::Validation
}
}

oo::define ::ThemesValidation {
    method initDefaults_ThemesValidation {} {
        my variable themeVector
        set themeVector {}
    }
    method initFields_ThemesValidation {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_ThemesValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ThemesValidation_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_ThemesValidation_2 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_ThemesValidation_3 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching ThemesValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ThemesValidation_1 {} {
        my jset themeVector [::BasicArrayListD new]
    }
    
    method jctor_ThemesValidation_2 {node} {
    }
    
    method jctor_ThemesValidation_3 {hashMap} {
    }
    

    method isValid {} {
        return true
    }
    

    method validationInfo {} {
        return {}
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method toXmlNode {document} {
        my variable themeVector
        set node [$document createElement [[::ThemesData::getInstance] jget NAME]]
        set size [$themeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set themeDomNodeInterface [$themeVector get $i]
            $node appendChild [$themeDomNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemesValidation} ::ThemesValidation {::DomNodeInterface}

namespace eval ::ThemesValidation {
}


