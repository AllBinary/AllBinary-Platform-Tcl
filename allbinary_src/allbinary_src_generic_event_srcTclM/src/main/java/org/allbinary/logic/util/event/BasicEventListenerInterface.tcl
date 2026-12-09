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
# package org.allbinary.logic.util.event

if {[info object isa class ::BasicEventListenerInterface]} {
    oo::define ::BasicEventListenerInterface superclass ::JObject
} else {
oo::class create ::BasicEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::BasicEventListenerInterface {
    method initDefaults_BasicEventListenerInterface {} {
    }
    method initFields_BasicEventListenerInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.util.event.BasicEventListenerInterface} ::BasicEventListenerInterface {::EventListenerInterface}

namespace eval ::BasicEventListenerInterface {
}


