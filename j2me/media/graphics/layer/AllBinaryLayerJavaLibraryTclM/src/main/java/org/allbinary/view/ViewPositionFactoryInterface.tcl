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
# package org.allbinary.view

if {[info object isa class ::ViewPositionFactoryInterface]} {
    oo::define ::ViewPositionFactoryInterface superclass ::JObject
} else {
oo::class create ::ViewPositionFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ViewPositionFactoryInterface {
    method initDefaults_ViewPositionFactoryInterface {} {
    }
    method initFields_ViewPositionFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.view.ViewPositionFactoryInterface} ::ViewPositionFactoryInterface

namespace eval ::ViewPositionFactoryInterface {
}


