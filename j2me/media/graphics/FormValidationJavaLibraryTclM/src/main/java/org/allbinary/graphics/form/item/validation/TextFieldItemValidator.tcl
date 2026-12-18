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
# package org.allbinary.graphics.form.item.validation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ValidatorBase}

if {[info object isa class ::TextFieldItemValidator]} {
    oo::define ::TextFieldItemValidator superclass ::ValidatorBase
} else {
oo::class create ::TextFieldItemValidator {
    superclass ::ValidatorBase
}
}

oo::define ::TextFieldItemValidator {
    method initDefaults_TextFieldItemValidator {} {
        my variable textFieldItem min max allowOnEmpty
        set textFieldItem {}
        set min 0
        set max 0
        set allowOnEmpty false
    }
    method initFields_TextFieldItemValidator {} {
        
        
        
        
        return
    }
    
    constructor {textFieldItem min max allowOnEmpty} {
        my initDefaults_TextFieldItemValidator
        next
        my jset textFieldItem $textFieldItem
        my jset min $min
        my jset max $max
        my jset allowOnEmpty $allowOnEmpty
    }
    

    method isValid {} {
        my variable min max
        set booleanFactory [::BooleanFactory::getInstance]
        set result [$booleanFactory jget TRUE]
        set string [[my jget textFieldItem] getString]
        set textLength [string length $string]
        if {[expr {[expr {[expr {$textLength == 0}] && [my jget allowOnEmpty]}] || [expr {[expr {$textLength > $min}] && [expr {$textLength < $max}]}]}]} {
        } else {
            if {[expr {$textLength < $min}]} {
                set result [$booleanFactory jget FALSE]
            } elseif {[expr {$textLength > $max}]} {
                set result [$booleanFactory jget FALSE]
            }
        }
        return $result
    }
    

    method toList {} {
        my variable textFieldItem min max
        set list [::BasicArrayListD new]
        set string [$textFieldItem getString]
        set textLength [string length $string]
        if {[expr {[expr {$textLength > $min}] && [expr {$textLength < $max}]}]} {
        } else {
            set label [$textFieldItem getLabel]
            set name [jsubstring $label 0 [jint [expr {[string length $label] - 2}]]]
            if {[expr {$textLength < $min}]} {
                $list add [jstr [[[::StringMaker new] append $name] append " is to short"]]
            } elseif {[expr {$textLength > $max}]} {
                $list add [jstr [[[::StringMaker new] append $name] append " is to long"]]
            }
        }
        return $list
    }
}
jregisterclass {org.allbinary.graphics.form.item.validation.TextFieldItemValidator} ::TextFieldItemValidator

namespace eval ::TextFieldItemValidator {
}


