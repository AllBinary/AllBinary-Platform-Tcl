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
# package org.allbinary.android.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Init}

if {[info object isa class ::TouchButtonAndroidResources]} {
    oo::define ::TouchButtonAndroidResources superclass ::Init
} else {
oo::class create ::TouchButtonAndroidResources {
    superclass ::Init
}
}

oo::define ::TouchButtonAndroidResources {
    method initDefaults_TouchButtonAndroidResources {} {
    }
    method initFields_TouchButtonAndroidResources {} {
        return
    }

    constructor {} {
        next
    }
    

    method init {} {
        set resourceUtil [::ResourceUtil::getInstance]
        set androidResources [::AndroidResources::getInstance]
        set RESOURCE_STRING_ARRAY [jarrayfrom [list [::TouchButtonBlankResource::getInstance] [::TouchButtonGenericActionResource::getInstance] [::TouchButtonStartResource::getInstance] [::TouchButtonUpResource::getInstance] [::TouchButtonDownResource::getInstance] [::TouchButtonTurnLeftResource::getInstance] [::TouchButtonTurnRightResource::getInstance] [::TouchButtonStrafeLeftResource::getInstance] [::TouchButtonStrafeRightResource::getInstance]] {ClassOrInterfaceType}]
        set RESOURCE_ARRAY [jarray [$RESOURCE_STRING_ARRAY length] 0 {INT}]
        if {[expr {[[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE] == 128}]} {
            $RESOURCE_ARRAY set 0 [[$androidResources jget raw] jget touch_button_128_by_128]
            $RESOURCE_ARRAY set 1 [[$androidResources jget raw] jget touch_button_generic_action_128_by_128]
            $RESOURCE_ARRAY set 2 [[$androidResources jget raw] jget touch_button_start_128_by_128]
            $RESOURCE_ARRAY set 3 [[$androidResources jget raw] jget touch_button_up_arrow_128_by_128]
            $RESOURCE_ARRAY set 4 [[$androidResources jget raw] jget touch_button_down_arrow_128_by_128]
            $RESOURCE_ARRAY set 5 [[$androidResources jget raw] jget touch_button_turn_left_arrow_128_by_128]
            $RESOURCE_ARRAY set 6 [[$androidResources jget raw] jget touch_button_turn_right_arrow_128_by_128]
            $RESOURCE_ARRAY set 7 [[$androidResources jget raw] jget touch_button_strafe_left_arrow_128_by_128]
            $RESOURCE_ARRAY set 8 [[$androidResources jget raw] jget touch_button_strafe_right_arrow_128_by_128]
            if {[[[::OperatingSystemFactory::getInstance] getOperatingSystemInstance] isOverScan]} {
                $resourceUtil addResource [[$RESOURCE_STRING_ARRAY get 2] jget HINT] [jstr [[$androidResources jget raw] jget ouya_o]]
            }
        } else {
            $RESOURCE_ARRAY set 0 [[$androidResources jget raw] jget touch_button_64_by_64]
            $RESOURCE_ARRAY set 1 [[$androidResources jget raw] jget touch_button_generic_action_64_by_64]
            $RESOURCE_ARRAY set 2 [[$androidResources jget raw] jget touch_button_start_64_by_64]
            $RESOURCE_ARRAY set 3 [[$androidResources jget raw] jget touch_button_up_arrow_64_by_64]
            $RESOURCE_ARRAY set 4 [[$androidResources jget raw] jget touch_button_down_arrow_64_by_64]
            $RESOURCE_ARRAY set 5 [[$androidResources jget raw] jget touch_button_turn_left_arrow_64_by_64]
            $RESOURCE_ARRAY set 6 [[$androidResources jget raw] jget touch_button_turn_right_arrow_64_by_64]
            $RESOURCE_ARRAY set 7 [[$androidResources jget raw] jget touch_button_strafe_left_arrow_64_by_64]
            $RESOURCE_ARRAY set 8 [[$androidResources jget raw] jget touch_button_strafe_right_arrow_64_by_64]
        }
        for {set index 0} {[expr {$index < [$RESOURCE_ARRAY length]}]} {jpostincr index 1} {
            $resourceUtil addResource [[$RESOURCE_STRING_ARRAY get $index] jget RESOURCE] [jstr [$RESOURCE_ARRAY get $index]]
        }
    }
}
jregisterclass {org.allbinary.android.input.motion.button.TouchButtonAndroidResources} ::TouchButtonAndroidResources

namespace eval ::TouchButtonAndroidResources {
}


