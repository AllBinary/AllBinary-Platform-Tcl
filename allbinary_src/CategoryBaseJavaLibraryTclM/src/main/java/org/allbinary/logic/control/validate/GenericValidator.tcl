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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ValidatorBase}

if {[info object isa class ::GenericValidator]} {
    oo::define ::GenericValidator superclass ::ValidatorBase
} else {
oo::class create ::GenericValidator {
    superclass ::ValidatorBase
}
}

oo::define ::GenericValidator {
    method initDefaults_GenericValidator {} {
    }
    method initFields_GenericValidator {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.control.validate.GenericValidator} ::GenericValidator

namespace eval ::GenericValidator {
}


