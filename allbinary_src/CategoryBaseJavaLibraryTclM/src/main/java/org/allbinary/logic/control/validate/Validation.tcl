# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::Validation]} {
    oo::define ::Validation superclass ::JObject
} else {
oo::class create ::Validation {
    superclass ::JObject
}
}

oo::define ::Validation {
    method initDefaults_Validation {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_Validation {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_Validation
        next
        my initFields_Validation
    }
    

    method isValid {} {
        ::error [jexception RuntimeException {}]
    }
    

    method toValidationInfoNode {document} {
        ::error [jexception RuntimeException {}]
    }
    

    method toValidationInfoDoc {} {
        ::error [jexception RuntimeException {}]
    }
    

    method validationInfo {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.logic.control.validate.Validation} ::Validation {::ValidationInterface}

namespace eval ::Validation {
}


