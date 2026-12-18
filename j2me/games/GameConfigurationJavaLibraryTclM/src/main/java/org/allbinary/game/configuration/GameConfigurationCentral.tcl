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
# package org.allbinary.game.configuration

if {[info object isa class ::GameConfigurationCentral]} {
    oo::define ::GameConfigurationCentral superclass ::JObject
} else {
oo::class create ::GameConfigurationCentral {
    superclass ::JObject
}
}

oo::define ::GameConfigurationCentral {
    method initDefaults_GameConfigurationCentral {} {
        my variable logUtil SCALE ORIENTATION SENSOR_UPDATE_RATE VIBRATION CHALLENGE_LEVEL COLLIDE_DAMAGE DURABILITY_CHALLENGE_LEVEL SPEED_CHALLENGE_LEVEL ATTACK_CHALLENGE_LEVEL CONTROL_LEVEL PLAYER_INPUT_WAIT SPEED SOUND_VOLUME MAX_GAME_OBJECTS MAX_LAYERS gameControlFidelity
        set logUtil {}
        set SCALE {}
        set ORIENTATION {}
        set SENSOR_UPDATE_RATE {}
        set VIBRATION {}
        set CHALLENGE_LEVEL {}
        set COLLIDE_DAMAGE {}
        set DURABILITY_CHALLENGE_LEVEL {}
        set SPEED_CHALLENGE_LEVEL {}
        set ATTACK_CHALLENGE_LEVEL {}
        set CONTROL_LEVEL {}
        set PLAYER_INPUT_WAIT {}
        set SPEED {}
        set SOUND_VOLUME {}
        set MAX_GAME_OBJECTS {}
        set MAX_LAYERS {}
        set gameControlFidelity 0
    }
    method initFields_GameConfigurationCentral {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        my jset gameControlFidelity 36
        return
    }
    
    
    constructor {} {
        my initDefaults_GameConfigurationCentral
        next
        my initFields_GameConfigurationCentral
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        my jset SCALE [::GameConfiguration new "Scale" [$smallIntegerSingletonFactory getAt 2] [$smallIntegerSingletonFactory getAt 2] [$smallIntegerSingletonFactory getAt 3]]
        my jset ORIENTATION [::GameConfiguration new "Orientation" [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 8]]
        my jset SENSOR_UPDATE_RATE [::GameConfiguration new "Sensor Update Rate" [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 3]]
        my jset VIBRATION [::GameConfiguration new "Vibration" [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 3]]
        my jset CHALLENGE_LEVEL [::GameConfiguration new "Global Challenge Level" [$smallIntegerSingletonFactory getAt 3] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset COLLIDE_DAMAGE [::GameConfiguration new "Collide Damage Challenge Level" [$smallIntegerSingletonFactory getAt 3] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset DURABILITY_CHALLENGE_LEVEL [::GameConfiguration new "Enemy Durability Challenge Level" [$smallIntegerSingletonFactory getAt 3] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset SPEED_CHALLENGE_LEVEL [::GameConfiguration new "Enemy Speed Challenge Level" [$smallIntegerSingletonFactory getAt 3] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset ATTACK_CHALLENGE_LEVEL [::GameConfiguration new "Enemy Attack Challenge Level" [$smallIntegerSingletonFactory getAt 3] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset CONTROL_LEVEL [::GameConfiguration new "Control Fidelity" [$smallIntegerSingletonFactory getAt 5] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset PLAYER_INPUT_WAIT [::GameConfiguration new "Input Wait" [$smallIntegerSingletonFactory getAt 5] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset SPEED [::GameConfiguration new "Game Speed (Device Specific)" [$smallIntegerSingletonFactory getAt 5] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 10]]
        my jset SOUND_VOLUME [::GameConfiguration new "Sound Volume" [$smallIntegerSingletonFactory getAt 6] [$smallIntegerSingletonFactory getAt 0] [$smallIntegerSingletonFactory getAt 10]]
        my jset MAX_GAME_OBJECTS [::GameConfiguration new "Max Game Objects" [$smallIntegerSingletonFactory getAt 20] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 50]]
        my jset MAX_LAYERS [::GameConfiguration new "Max Layers" [$smallIntegerSingletonFactory getAt 20] [$smallIntegerSingletonFactory getAt 1] [$smallIntegerSingletonFactory getAt 50]]
    }
    

    method load {abeClientInformation} {
        my variable logUtil SCALE
        set commonStrings [::CommonStrings::getInstance]
        try {
            set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
            set keyValuePersistance [::GameConfigurationPersistanceSingleton::getInstance]
            $keyValuePersistance clear
            $keyValuePersistance loadAll $abeClientInformation
            set list [$keyValuePersistance getIds]
            if {[expr {[$list size] > 0}]} {
                set hashtable [$keyValuePersistance get 0]
                set anyType [$SCALE getName]
                set value [$hashtable get $anyType]
                $SCALE setValue [$smallIntegerSingletonFactory getAt [junbox [jstr $value] intValue]]
            } else {
                $logUtil putF "No Game Configuration To Load" [self] [$commonStrings jget LOAD]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget LOAD] $e
        }
    }
    

    method setGameControlFidelity {gameControlFidelity} {
        my jset gameControlFidelity $gameControlFidelity
    }
    

    method getGameControlFidelity {} {
        return [my jget gameControlFidelity]
    }
    

    method toString {} {
        my variable SCALE ORIENTATION SENSOR_UPDATE_RATE VIBRATION CHALLENGE_LEVEL COLLIDE_DAMAGE DURABILITY_CHALLENGE_LEVEL SPEED_CHALLENGE_LEVEL ATTACK_CHALLENGE_LEVEL CONTROL_LEVEL SPEED MAX_GAME_OBJECTS MAX_LAYERS
        set stringBuffer [::StringMaker new]
        set commonStrings [::CommonSeps::getInstance]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$SCALE getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$SCALE getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$ORIENTATION getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$ORIENTATION getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$SENSOR_UPDATE_RATE getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$SENSOR_UPDATE_RATE getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$VIBRATION getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$VIBRATION getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$CHALLENGE_LEVEL getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$CHALLENGE_LEVEL getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$COLLIDE_DAMAGE getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$COLLIDE_DAMAGE getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$DURABILITY_CHALLENGE_LEVEL getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$DURABILITY_CHALLENGE_LEVEL getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$SPEED_CHALLENGE_LEVEL getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$SPEED_CHALLENGE_LEVEL getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$ATTACK_CHALLENGE_LEVEL getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$ATTACK_CHALLENGE_LEVEL getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$CONTROL_LEVEL getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$CONTROL_LEVEL getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$SPEED getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$SPEED getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$MAX_GAME_OBJECTS getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$MAX_GAME_OBJECTS getValue] intValue]
        $stringBuffer append [$commonStrings jget COMMA_SEP]
        $stringBuffer append [$MAX_LAYERS getName]
        $stringBuffer append [$commonStrings jget EQUALS]
        $stringBuffer appendint [junbox [$MAX_LAYERS getValue] intValue]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.configuration.GameConfigurationCentral} ::GameConfigurationCentral

namespace eval ::GameConfigurationCentral {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        if {[expr {[::GameConfigurationCentral::staticGet_SINGLETON] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::GameConfigurationCentral::staticSet_SINGLETON [::GameConfigurationCentral new]
        }
        return [::GameConfigurationCentral::staticGet_SINGLETON]
    }
}


