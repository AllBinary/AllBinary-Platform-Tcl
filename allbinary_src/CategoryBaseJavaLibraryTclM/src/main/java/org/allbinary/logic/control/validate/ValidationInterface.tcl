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
# package org.allbinary.logic.control.validate

if {[info object isa class ::ValidationInterface]} {
    oo::define ::ValidationInterface superclass ::JObject
} else {
oo::class create ::ValidationInterface {
    superclass ::JObject
}
}

oo::define ::ValidationInterface {
    method initDefaults_ValidationInterface {} {
    }
    method initFields_ValidationInterface {} {
        return
    }
    

    method isValid {} {
        ::error [jexception AbstractMethodError isValid]
    }
    

    method toValidationInfoNode {document} {
        ::error [jexception AbstractMethodError toValidationInfoNode]
    }
    

    method toValidationInfoDoc {} {
        ::error [jexception AbstractMethodError toValidationInfoDoc]
    }
    

    method validationInfo {} {
        ::error [jexception AbstractMethodError validationInfo]
    }
}
jregisterclass {org.allbinary.logic.control.validate.ValidationInterface} ::ValidationInterface

namespace eval ::ValidationInterface {
}


