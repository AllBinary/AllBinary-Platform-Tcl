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
# package org.allbinary.graphics.color

if {[info object isa class ::BasicColorCompositeSetterInterface]} {
    oo::define ::BasicColorCompositeSetterInterface superclass ::JObject
} else {
oo::class create ::BasicColorCompositeSetterInterface {
    superclass ::JObject
}
}

oo::define ::BasicColorCompositeSetterInterface {
    method initDefaults_BasicColorCompositeSetterInterface {} {
    }
    method initFields_BasicColorCompositeSetterInterface {} {
        return
    }
    

    method setBasicColorP {basicColor} {
        ::error [jexception AbstractMethodError setBasicColorP]
    }
}
jregisterclass {org.allbinary.graphics.color.BasicColorCompositeSetterInterface} ::BasicColorCompositeSetterInterface

namespace eval ::BasicColorCompositeSetterInterface {
}


