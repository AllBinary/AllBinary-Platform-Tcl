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

if {[info object isa class ::GameConfigurationUtil]} {
    oo::define ::GameConfigurationUtil superclass ::JObject
} else {
oo::class create ::GameConfigurationUtil {
    superclass ::JObject
}
}

oo::define ::GameConfigurationUtil {
    method initDefaults_GameConfigurationUtil {} {
        my variable logUtil commonStrings GAUGE_UPDATE FROM TO COMPETITION_VALUE
        set logUtil {}
        set commonStrings {}
        set GAUGE_UPDATE {}
        set FROM {}
        set TO {}
        set COMPETITION_VALUE 0
    }
    method initFields_GameConfigurationUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset GAUGE_UPDATE "Gauge Update: "
        my jset FROM " from: "
        my jset TO " to: "
        my jset COMPETITION_VALUE 1
        return
    }

    constructor {} {
        my initDefaults_GameConfigurationUtil
        next
        my initFields_GameConfigurationUtil
    }
    
    

    method change {gameOptionsForm gauge} {
        my update $gauge
        set gameConfigurationSingleton [::GameConfigurationSingleton::getInstance]
        set gameConfiguration [$gameConfigurationSingleton getInstanceByName [$gauge getLabel]]
        my updateChallange $gameOptionsForm $gameConfiguration
    }
    

    method update {gauge} {
        set gameConfigurationSingleton [::GameConfigurationSingleton::getInstance]
        set gameConfiguration [$gameConfigurationSingleton getInstanceByName [$gauge getLabel]]
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set value [$smallIntegerSingletonFactory getAt [expr {[$gauge getValue] + [junbox [$gameConfiguration getMinValue] intValue]}]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget GAUGE_UPDATE]
        $stringBuffer append [$gameConfiguration getName]
        $stringBuffer append [my jget FROM]
        $stringBuffer appendint [junbox [$gameConfiguration getValue] intValue]
        $stringBuffer append [my jget TO]
        $stringBuffer appendint [junbox $value intValue]
        [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget UPDATE]
        $gameConfiguration setValue $value
    }
    

    method setDefault {gauge} {
        set gameConfigurationSingleton [::GameConfigurationSingleton::getInstance]
        set gameConfiguration [$gameConfigurationSingleton getInstanceByName [$gauge getLabel]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Gauge Default: "
        $stringBuffer append [$gameConfiguration getName]
        $stringBuffer append [my jget TO]
        $stringBuffer appendint [junbox [$gameConfiguration getDefaultValue] intValue]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "setDefault"
        $gauge setValue [jint [expr {[junbox [$gameConfiguration getDefaultValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
        $gameConfiguration setValue [$gameConfiguration getDefaultValue]
    }
    

    method updateChallange {gameOptionsForm gameConfiguration} {
        set gameConfigurationSingleton [::GameConfigurationSingleton::getInstance]
        set gameConfigurationCentral [::GameConfigurationCentral::getInstance]
        if {[expr {$gameConfiguration eq [$gameConfigurationCentral jget CHALLENGE_LEVEL]}]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "updateChallange"
            [$gameConfigurationCentral jget COLLIDE_DAMAGE] setValue [$gameConfiguration getValue]
            [$gameConfigurationCentral jget ATTACK_CHALLENGE_LEVEL] setValue [$gameConfiguration getValue]
            [$gameConfigurationCentral jget DURABILITY_CHALLENGE_LEVEL] setValue [$gameConfiguration getValue]
            [$gameConfigurationCentral jget SPEED_CHALLENGE_LEVEL] setValue [$gameConfiguration getValue]
            set size [$gameOptionsForm size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set item [$gameOptionsForm get $index]
                if {[jinstanceof $item ::GameConfigurationGauge]} {
                    set gauge $item
                    set name [$item getLabel]
                    set nextGameConfiguration [$gameConfigurationSingleton getInstanceByName $name]
                    if {[expr {$nextGameConfiguration eq [$gameConfigurationCentral jget COLLIDE_DAMAGE]}]} {
                        $gauge setValue [jint [expr {[junbox [[$gameConfigurationCentral jget COLLIDE_DAMAGE] getValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
                    } elseif {[expr {$nextGameConfiguration eq [$gameConfigurationCentral jget DURABILITY_CHALLENGE_LEVEL]}]} {
                        $gauge setValue [jint [expr {[junbox [[$gameConfigurationCentral jget DURABILITY_CHALLENGE_LEVEL] getValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
                    } elseif {[expr {$nextGameConfiguration eq [$gameConfigurationCentral jget ATTACK_CHALLENGE_LEVEL]}]} {
                        $gauge setValue [jint [expr {[junbox [[$gameConfigurationCentral jget ATTACK_CHALLENGE_LEVEL] getValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
                    } elseif {[expr {$nextGameConfiguration eq [$gameConfigurationCentral jget SPEED_CHALLENGE_LEVEL]}]} {
                        $gauge setValue [jint [expr {[junbox [[$gameConfigurationCentral jget SPEED_CHALLENGE_LEVEL] getValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
                    }
                }
            }
        }
    }
    

    method updateCompetitionValue {} {
        my variable COMPETITION_VALUE
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "updateCompetitionValue"
        set gameConfigurationCentral [::GameConfigurationCentral::getInstance]
        my jset COMPETITION_VALUE [jint [expr {[jint [expr {[jint [expr {[junbox [[$gameConfigurationCentral jget COLLIDE_DAMAGE] getValue] intValue] + [junbox [[$gameConfigurationCentral jget ATTACK_CHALLENGE_LEVEL] getValue] intValue]}]] + [junbox [[$gameConfigurationCentral jget DURABILITY_CHALLENGE_LEVEL] getValue] intValue]}]] + [junbox [[$gameConfigurationCentral jget SPEED_CHALLENGE_LEVEL] getValue] intValue]}]]
        my jset COMPETITION_VALUE [expr {$COMPETITION_VALUE >> 2}]
    }
    

    method getCompetitionValue {} {
        return [my jget COMPETITION_VALUE]
    }
}
jregisterclass {org.allbinary.game.configuration.GameConfigurationUtil} ::GameConfigurationUtil

namespace eval ::GameConfigurationUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameConfigurationUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GameConfigurationUtil::staticGet_instance]
    }
}


