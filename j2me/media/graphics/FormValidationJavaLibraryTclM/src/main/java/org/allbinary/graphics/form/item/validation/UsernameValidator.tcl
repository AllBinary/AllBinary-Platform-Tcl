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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TextFieldItemValidator}

if {[info object isa class ::UsernameValidator]} {
    oo::define ::UsernameValidator superclass ::TextFieldItemValidator
} else {
oo::class create ::UsernameValidator {
    superclass ::TextFieldItemValidator
}
}

oo::define ::UsernameValidator {
    method initDefaults_UsernameValidator {} {
    }
    method initFields_UsernameValidator {} {
        return
    }
    
    constructor {textFieldItem min max allowOnEmpty} {
        my initDefaults_UsernameValidator
        next $textFieldItem $min $max $allowOnEmpty
        my initFields_UsernameValidator
    }
}
jregisterclass {org.allbinary.graphics.form.item.validation.UsernameValidator} ::UsernameValidator

namespace eval ::UsernameValidator {
}


