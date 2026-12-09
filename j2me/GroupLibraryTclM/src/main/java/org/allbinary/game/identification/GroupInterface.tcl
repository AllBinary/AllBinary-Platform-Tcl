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
# package org.allbinary.game.identification

if {[info object isa class ::GroupInterface]} {
    oo::define ::GroupInterface superclass ::JObject
} else {
oo::class create ::GroupInterface {
    superclass ::JObject
}
}

oo::define ::GroupInterface {
    method initDefaults_GroupInterface {} {
    }
    method initFields_GroupInterface {} {
        return
    }
    

    method getGroupName {} {
        ::error [jexception AbstractMethodError getGroupName]
    }
    

    method getGroupId {} {
        ::error [jexception AbstractMethodError getGroupId]
    }
}
jregisterclass {org.allbinary.game.identification.GroupInterface} ::GroupInterface

namespace eval ::GroupInterface {
}


