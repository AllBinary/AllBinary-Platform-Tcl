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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseTouchInput}

if {[info object isa class ::RTSTouchButtonsBuilder]} {
    oo::define ::RTSTouchButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::RTSTouchButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::RTSTouchButtonsBuilder {
    method initDefaults_RTSTouchButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_RTSTouchButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_RTSTouchButtonsBuilder
        next
        my initFields_RTSTouchButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [::BasicArrayListD new]
            $list addAllList [[::BasicTouchButtonsBuilder new] getList]
            $list addAllList [[::BuildingScrollTouchButtonsBuilder new] getList]
            $list addAllList [[::UpgradeDowngradeTouchButtonsBuilder new] getList]
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.RTSTouchButtonsBuilder} ::RTSTouchButtonsBuilder

namespace eval ::RTSTouchButtonsBuilder {
}


