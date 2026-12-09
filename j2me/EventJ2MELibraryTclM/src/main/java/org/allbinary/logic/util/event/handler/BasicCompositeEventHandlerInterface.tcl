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
# package org.allbinary.logic.util.event.handler

if {[info object isa class ::BasicCompositeEventHandlerInterface]} {
    oo::define ::BasicCompositeEventHandlerInterface superclass ::JObject
} else {
oo::class create ::BasicCompositeEventHandlerInterface {
    superclass ::JObject
}
}

oo::define ::BasicCompositeEventHandlerInterface {
    method initDefaults_BasicCompositeEventHandlerInterface {} {
    }
    method initFields_BasicCompositeEventHandlerInterface {} {
        return
    }
    

    method getEventHandler {} {
        ::error [jexception AbstractMethodError getEventHandler]
    }
    

    method setEventHandler {basicEventHandlerInterface} {
        ::error [jexception AbstractMethodError setEventHandler]
    }
}
jregisterclass {org.allbinary.logic.util.event.handler.BasicCompositeEventHandlerInterface} ::BasicCompositeEventHandlerInterface

namespace eval ::BasicCompositeEventHandlerInterface {
}


