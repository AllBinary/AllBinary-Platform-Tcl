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
# package org.allbinary.logic.util.visitor

if {[info object isa class ::VisitorInterface]} {
    oo::define ::VisitorInterface superclass ::JObject
} else {
oo::class create ::VisitorInterface {
    superclass ::JObject
}
}

oo::define ::VisitorInterface {
    method initDefaults_VisitorInterface {} {
    }
    method initFields_VisitorInterface {} {
        return
    }
    

    method visit {anyType} {
        ::error [jexception AbstractMethodError visit]
    }
}
jregisterclass {org.allbinary.logic.util.visitor.VisitorInterface} ::VisitorInterface

namespace eval ::VisitorInterface {
}


