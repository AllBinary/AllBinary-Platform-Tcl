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
# package org.allbinary.logic.control.contraints.size

if {[info object isa class ::SizeConstraintInterface]} {
    oo::define ::SizeConstraintInterface superclass ::JObject
} else {
oo::class create ::SizeConstraintInterface {
    superclass ::JObject
}
}

oo::define ::SizeConstraintInterface {
    method initDefaults_SizeConstraintInterface {} {
    }
    method initFields_SizeConstraintInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.control.contraints.size.SizeConstraintInterface} ::SizeConstraintInterface {::MinMaxIntConstraintInterface}

namespace eval ::SizeConstraintInterface {
}


