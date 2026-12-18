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
# package org.allbinary.game.init
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseGameInitialization}

if {[info object isa class ::CommonGameInitialization]} {
    oo::define ::CommonGameInitialization superclass ::BaseGameInitialization
} else {
oo::class create ::CommonGameInitialization {
    superclass ::BaseGameInitialization
}
}

oo::define ::CommonGameInitialization {
    method initDefaults_CommonGameInitialization {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_CommonGameInitialization {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {resourceInitializationArray portion} {
        my initDefaults_CommonGameInitialization
        next $resourceInitializationArray $portion
        my initFields_CommonGameInitialization
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args abeClientInformation commandListener level
        my [jsupermethod [self class] init] $abeClientInformation $commandListener $level
        set resourceLoadingLevelFactory [::ResourceLoadingLevelFactory::getInstance]
        if {[expr {[expr {![my isGameInitialized]}] && [expr {$level == [[$resourceLoadingLevelFactory jget LOAD_ALL] getLevel]}]}]} {
            my setGameInitialized true
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            [::SmallIntegerSingletonFactory::getInstance] init
            $progressCanvas addNormalPortion 50 "Integers"
            [::PointFactory::getInstance] init
            $progressCanvas addNormalPortion 50 "Points"
            ::AngleFactory::getInstance
            $progressCanvas addNormalPortion 50 "Angles"
            my initGame
            [[my jget resourceInitializationArray] get [my jget GAME_RESOURCES]] init
        }
        my [jsupermethod [self class] resourceInitialization] $level
            return
        }
        return [next {*}$args]
    }
    

    method initGame {} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
}
jregisterclass {org.allbinary.game.init.CommonGameInitialization} ::CommonGameInitialization

namespace eval ::CommonGameInitialization {
}


