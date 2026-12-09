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
# package org.allbinary.game.layer.identification

if {[info object isa class ::GroupItemArrayFactoryInterface]} {
    oo::define ::GroupItemArrayFactoryInterface superclass ::JObject
} else {
oo::class create ::GroupItemArrayFactoryInterface {
    superclass ::JObject
}
}

oo::define ::GroupItemArrayFactoryInterface {
    method initDefaults_GroupItemArrayFactoryInterface {} {
    }
    method initFields_GroupItemArrayFactoryInterface {} {
        return
    }
    

    method getInstance {groupInterface} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.layer.identification.GroupItemArrayFactoryInterface} ::GroupItemArrayFactoryInterface

namespace eval ::GroupItemArrayFactoryInterface {
}


