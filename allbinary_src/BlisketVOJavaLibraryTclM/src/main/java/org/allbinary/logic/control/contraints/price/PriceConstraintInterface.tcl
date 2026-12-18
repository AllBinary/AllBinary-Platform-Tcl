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
# package org.allbinary.logic.control.contraints.price

if {[info object isa class ::PriceConstraintInterface]} {
    oo::define ::PriceConstraintInterface superclass ::JObject
} else {
oo::class create ::PriceConstraintInterface {
    superclass ::JObject
}
}

oo::define ::PriceConstraintInterface {
    method initDefaults_PriceConstraintInterface {} {
    }
    method initFields_PriceConstraintInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.control.contraints.price.PriceConstraintInterface} ::PriceConstraintInterface {::MinMaxDoubleConstraintInterface}

namespace eval ::PriceConstraintInterface {
}


