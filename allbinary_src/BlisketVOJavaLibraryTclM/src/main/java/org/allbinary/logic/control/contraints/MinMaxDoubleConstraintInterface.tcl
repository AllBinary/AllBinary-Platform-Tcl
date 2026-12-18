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
# package org.allbinary.logic.control.contraints

if {[info object isa class ::MinMaxDoubleConstraintInterface]} {
    oo::define ::MinMaxDoubleConstraintInterface superclass ::JObject
} else {
oo::class create ::MinMaxDoubleConstraintInterface {
    superclass ::JObject
}
}

oo::define ::MinMaxDoubleConstraintInterface {
    method initDefaults_MinMaxDoubleConstraintInterface {} {
    }
    method initFields_MinMaxDoubleConstraintInterface {} {
        return
    }
    

    method getMax {} {
        ::error [jexception AbstractMethodError getMax]
    }
    

    method getMin {} {
        ::error [jexception AbstractMethodError getMin]
    }
    

    method setMax {max} {
        ::error [jexception AbstractMethodError setMax]
    }
    

    method setMin {min} {
        ::error [jexception AbstractMethodError setMin]
    }
}
jregisterclass {org.allbinary.logic.control.contraints.MinMaxDoubleConstraintInterface} ::MinMaxDoubleConstraintInterface

namespace eval ::MinMaxDoubleConstraintInterface {
}


