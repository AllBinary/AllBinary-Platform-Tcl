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

if {[info object isa class ::ValidatorFactory]} {
    oo::define ::ValidatorFactory superclass ::JObject
} else {
oo::class create ::ValidatorFactory {
    superclass ::JObject
}
}

oo::define ::ValidatorFactory {
    method initDefaults_ValidatorFactory {} {
    }
    method initFields_ValidatorFactory {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.control.validate.ValidatorFactory} ::ValidatorFactory

namespace eval ::ValidatorFactory {
}


