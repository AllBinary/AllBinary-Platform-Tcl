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

if {[info object isa class ::BuildingScrollTouchButtonsBuilder]} {
    oo::define ::BuildingScrollTouchButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::BuildingScrollTouchButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::BuildingScrollTouchButtonsBuilder {
    method initDefaults_BuildingScrollTouchButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BuildingScrollTouchButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BuildingScrollTouchButtonsBuilder
        next
        my initFields_BuildingScrollTouchButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [::BasicArrayListD new]
            set touchButtonLocationHelper [::TouchButtonLocationHelper new]
            set commonButtons [::CommonButtons::getInstance]
            set basicTouchButtonCellPositionFactory [::BasicTouchButtonCellPositionFactory new]
            set LEFT [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget LEFT] [::TouchButtonStrafeLeftResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget TOP_LEFT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set RIGHT [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget RIGHT] [::TouchButtonStrafeRightResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget TOP_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            $list add $LEFT
            $list add $RIGHT
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.BuildingScrollTouchButtonsBuilder} ::BuildingScrollTouchButtonsBuilder

namespace eval ::BuildingScrollTouchButtonsBuilder {
}


