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

if {[info object isa class ::UpgradeDowngradeTouchButtonsBuilder]} {
    oo::define ::UpgradeDowngradeTouchButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::UpgradeDowngradeTouchButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::UpgradeDowngradeTouchButtonsBuilder {
    method initDefaults_UpgradeDowngradeTouchButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_UpgradeDowngradeTouchButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_UpgradeDowngradeTouchButtonsBuilder
        next
        my initFields_UpgradeDowngradeTouchButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [::BasicArrayListD new]
            set touchButtonLocationHelper [::TouchButtonLocationHelper new]
            set cellPositionFactory [::CellPositionFactory::getInstance]
            set basicTouchButtonCellPositionFactory [::BasicTouchButtonCellPositionFactory new]
            if {[expr {[expr {[$basicTouchButtonCellPositionFactory jget SECOND_FROM_TOP_LEFT] != [$cellPositionFactory jget NONE]}] && [expr {[$basicTouchButtonCellPositionFactory jget SECOND_FROM_TOP_RIGHT] != [$cellPositionFactory jget NONE]}]}]} {
                set commonButtons [::CommonButtons::getInstance]
                set UP [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget SPECIAL_BUTTON_TWO] [::TouchButtonUpgradeResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget SECOND_FROM_TOP_LEFT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
                set DOWN [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget SPECIAL_BUTTON_ONE] [::TouchButtonDowngradeResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget SECOND_FROM_TOP_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
                $list add $UP
                $list add $DOWN
            }
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder} ::UpgradeDowngradeTouchButtonsBuilder

namespace eval ::UpgradeDowngradeTouchButtonsBuilder {
}


