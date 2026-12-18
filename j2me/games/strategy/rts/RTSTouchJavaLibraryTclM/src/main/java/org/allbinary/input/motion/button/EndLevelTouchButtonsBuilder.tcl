# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TouchButtonsListBuilder}

if {[info object isa class ::EndLevelTouchButtonsBuilder]} {
    oo::define ::EndLevelTouchButtonsBuilder superclass ::TouchButtonsListBuilder
} else {
oo::class create ::EndLevelTouchButtonsBuilder {
    superclass ::TouchButtonsListBuilder
}
}

oo::define ::EndLevelTouchButtonsBuilder {
    method initDefaults_EndLevelTouchButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EndLevelTouchButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_EndLevelTouchButtonsBuilder
        next
        my initFields_EndLevelTouchButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [::BasicArrayListD new]
            $list addAllList [[::BasicTouchButtonsBuilder new] getList]
            $list addAllList [[::BuildingScrollTouchButtonsBuilder new] getList]
            $list addAllList [[::UpgradeDowngradeTouchButtonsBuilder new] getList]
            my addList $list
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder} ::EndLevelTouchButtonsBuilder

namespace eval ::EndLevelTouchButtonsBuilder {
}


