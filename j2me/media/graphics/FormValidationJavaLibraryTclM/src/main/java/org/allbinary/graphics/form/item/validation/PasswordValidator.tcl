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

if {[info object isa class ::PasswordValidator]} {
    oo::define ::PasswordValidator superclass ::TextFieldItemValidator
} else {
oo::class create ::PasswordValidator {
    superclass ::TextFieldItemValidator
}
}

oo::define ::PasswordValidator {
    method initDefaults_PasswordValidator {} {
    }
    method initFields_PasswordValidator {} {
        return
    }
    
    constructor {textFieldItem min max allowOnEmpty} {
        my initDefaults_PasswordValidator
        next $textFieldItem $min $max $allowOnEmpty
        my initFields_PasswordValidator
    }
}
jregisterclass {org.allbinary.graphics.form.item.validation.PasswordValidator} ::PasswordValidator

namespace eval ::PasswordValidator {
}


