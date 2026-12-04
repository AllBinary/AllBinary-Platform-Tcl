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
# package org.allbinary.game.tracking

if {[info object isa class ::TrackingEventFactory]} {
    oo::define ::TrackingEventFactory superclass ::JObject
} else {
oo::class create ::TrackingEventFactory {
    superclass ::JObject
}
}

oo::define ::TrackingEventFactory {
    method initFields_TrackingEventFactory {} {
        return
    }
    

    constructor {} {
        next
        my initFields_TrackingEventFactory
    }
    

    method getInstance {} {
        return [::TrackingEvent new [::TrackingEventHandler::getInstance]]
    }
}

namespace eval ::TrackingEventFactory {
}


