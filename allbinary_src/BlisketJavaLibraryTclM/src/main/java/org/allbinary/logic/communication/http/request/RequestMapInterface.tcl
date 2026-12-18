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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::RequestMapInterface]} {
    oo::define ::RequestMapInterface superclass ::JObject
} else {
oo::class create ::RequestMapInterface {
    superclass ::JObject
}
}

oo::define ::RequestMapInterface {
    method initDefaults_RequestMapInterface {} {
    }
    method initFields_RequestMapInterface {} {
        return
    }
    

    method getRequestHashMap {} {
        ::error [jexception AbstractMethodError getRequestHashMap]
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.RequestMapInterface} ::RequestMapInterface

namespace eval ::RequestMapInterface {
}


