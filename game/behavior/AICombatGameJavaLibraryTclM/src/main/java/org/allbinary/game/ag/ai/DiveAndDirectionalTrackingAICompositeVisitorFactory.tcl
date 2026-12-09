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
# package org.allbinary.game.ag.ai

if {[info object isa class ::DiveAndDirectionalTrackingAICompositeVisitorFactory]} {
    oo::define ::DiveAndDirectionalTrackingAICompositeVisitorFactory superclass ::JObject
} else {
oo::class create ::DiveAndDirectionalTrackingAICompositeVisitorFactory {
    superclass ::JObject
}
}

oo::define ::DiveAndDirectionalTrackingAICompositeVisitorFactory {
    method initDefaults_DiveAndDirectionalTrackingAICompositeVisitorFactory {} {
    }
    method initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_DiveAndDirectionalTrackingAICompositeVisitorFactory
        next
        my initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory
    }
    

    method getInstance {diveBombAI} {
        return [::Visitor::getInstance]
    }
}
jregisterclass {org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAICompositeVisitorFactory} ::DiveAndDirectionalTrackingAICompositeVisitorFactory

namespace eval ::DiveAndDirectionalTrackingAICompositeVisitorFactory {
}


