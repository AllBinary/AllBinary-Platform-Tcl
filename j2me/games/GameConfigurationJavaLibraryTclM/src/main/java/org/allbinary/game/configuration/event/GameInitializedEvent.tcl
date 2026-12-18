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
# package org.allbinary.game.configuration.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::GameInitializedEvent]} {
    oo::define ::GameInitializedEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::GameInitializedEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::GameInitializedEvent {
    method initDefaults_GameInitializedEvent {} {
        my variable resourceLoadingLevel level
        set resourceLoadingLevel {}
        set level 0
    }
    method initFields_GameInitializedEvent {} {
        my jset resourceLoadingLevel [[::ResourceLoadingLevelFactory::getInstance] jget LEVEL]
        
        return
    }
    
    constructor {anyType} {
        my initDefaults_GameInitializedEvent
        next $anyType
        my initFields_GameInitializedEvent
    }
    

    method setLevel {level} {
        my jset level $level
        my jset resourceLoadingLevel [[::ResourceLoadingLevelFactory::getInstance] jget LEVEL]
    }
    

    method getLevel {} {
        return [my jget level]
    }
    

    method setResourceLoadingLevel {resourceLoadingLevel} {
        my jset resourceLoadingLevel $resourceLoadingLevel
        my jset level [[my jget resourceLoadingLevel] getLevel]
    }
    

    method getResourceLoadingLevel {} {
        return [my jget resourceLoadingLevel]
    }
}
jregisterclass {org.allbinary.game.configuration.event.GameInitializedEvent} ::GameInitializedEvent

namespace eval ::GameInitializedEvent {
}


