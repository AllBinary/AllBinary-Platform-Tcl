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
# package org.allbinary.input.automation.module.game.skill

if {[info object isa class ::GameSkill]} {
    oo::define ::GameSkill superclass ::JObject
} else {
oo::class create ::GameSkill {
    superclass ::JObject
}
}

oo::define ::GameSkill {
    method initDefaults_GameSkill {} {
        my variable gameSkillType extra time vector GAME_SKILL_LABEL EXTRA_LABEL TIME_LABEL
        set gameSkillType {}
        set extra {}
        set time 0
        set vector {}
        set GAME_SKILL_LABEL {}
        set EXTRA_LABEL {}
        set TIME_LABEL {}
    }
    method initFields_GameSkill {} {
        
        
        
        
        my jset GAME_SKILL_LABEL "GameSkill: "
        my jset EXTRA_LABEL "Extra: "
        my jset TIME_LABEL "Time: "
        return
    }
    
    constructor {gameSkillType extra time} {
        my initDefaults_GameSkill
        next
        my initFields_GameSkill
        my setGameSkillType $gameSkillType
        my setExtra $extra
        my setTime $time
        my jset vector [::BasicArrayListD new]
        [::GameSkill::staticGet_hashMap] put [jstr [[[[::StringMaker new] append [[my getGameSkillType] getName]] append [[::CommonSeps::getInstance] jget SPACE]] append $extra]] [self]
    }
    

    method getGameSkillType {} {
        return [my jget gameSkillType]
    }
    

    method setGameSkillType {gameSkillType} {
        my jset gameSkillType $gameSkillType
    }
    

    method getExtra {} {
        return [my jget extra]
    }
    

    method setExtra {extra} {
        my jset extra $extra
    }
    

    method getTime {} {
        return [my jget time]
    }
    

    method setTime {time} {
        my jset time $time
    }
    

    method addProperty {gameSkillPropertyInterface} {
        [my jget vector] add $gameSkillPropertyInterface
    }
    

    method getProperties {} {
        return [my jget vector]
    }
    
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget GAME_SKILL_LABEL]
        $stringBuffer append [jstr [my getGameSkillType]]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [my jget EXTRA_LABEL]
        $stringBuffer append [my getExtra]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [my jget TIME_LABEL]
        $stringBuffer appendlong [my getTime]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.skill.GameSkill} ::GameSkill

namespace eval ::GameSkill {
    variable hashMapValue {}
    variable hashMapSet 0
    proc staticGet_hashMap {} {
        variable hashMapValue
        variable hashMapSet
        if {!$hashMapSet} {
            set hashMapSet 1
            set hashMapValue [[::StdUtil::getInstance] createHashMap]
        }
        return $hashMapValue
    }
    proc staticSet_hashMap {value} {
        variable hashMapValue
        variable hashMapSet
        set hashMapSet 1
        set hashMapValue $value
    }
    proc getInstance {gameSkillType extra} {
        return [[::GameSkill::staticGet_hashMap] get [jstr [[[[::StringMaker new] append [$gameSkillType getName]] append [[::CommonSeps::getInstance] jget SPACE]] append $extra]]]
    }
}


