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

if {[info object isa class ::GameSkillType]} {
    oo::define ::GameSkillType superclass ::JObject
} else {
oo::class create ::GameSkillType {
    superclass ::JObject
}
}

oo::define ::GameSkillType {
    method initDefaults_GameSkillType {} {
        my variable SPELL_GAME_SKILL_TYPE name
        set SPELL_GAME_SKILL_TYPE {}
        set name {}
    }
    method initFields_GameSkillType {} {
        my jset SPELL_GAME_SKILL_TYPE "SpellGameSkillType: "
        
        return
    }
    
    constructor {name} {
        my initDefaults_GameSkillType
        next
        my initFields_GameSkillType
        my setName $name
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method toString {} {
        return [string cat [my jget SPELL_GAME_SKILL_TYPE] [my getName]]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.skill.GameSkillType} ::GameSkillType

namespace eval ::GameSkillType {
    variable MANAValue {}
    variable MANASet 0
    proc staticGet_MANA {} {
        variable MANAValue
        variable MANASet
        if {!$MANASet} {
            set MANASet 1
            set MANAValue [::GameSkillType new "Mana"]
        }
        return $MANAValue
    }
    proc staticSet_MANA {value} {
        variable MANAValue
        variable MANASet
        set MANASet 1
        set MANAValue $value
    }
    variable REPLENISHValue {}
    variable REPLENISHSet 0
    proc staticGet_REPLENISH {} {
        variable REPLENISHValue
        variable REPLENISHSet
        if {!$REPLENISHSet} {
            set REPLENISHSet 1
            set REPLENISHValue [::GameSkillType new "Replenish"]
        }
        return $REPLENISHValue
    }
    proc staticSet_REPLENISH {value} {
        variable REPLENISHValue
        variable REPLENISHSet
        set REPLENISHSet 1
        set REPLENISHValue $value
    }
    variable TIMEDValue {}
    variable TIMEDSet 0
    proc staticGet_TIMED {} {
        variable TIMEDValue
        variable TIMEDSet
        if {!$TIMEDSet} {
            set TIMEDSet 1
            set TIMEDValue [::GameSkillType new "Timed"]
        }
        return $TIMEDValue
    }
    proc staticSet_TIMED {value} {
        variable TIMEDValue
        variable TIMEDSet
        set TIMEDSet 1
        set TIMEDValue $value
    }
    variable ATTACKValue {}
    variable ATTACKSet 0
    proc staticGet_ATTACK {} {
        variable ATTACKValue
        variable ATTACKSet
        if {!$ATTACKSet} {
            set ATTACKSet 1
            set ATTACKValue [::GameSkillType new "Attack"]
        }
        return $ATTACKValue
    }
    proc staticSet_ATTACK {value} {
        variable ATTACKValue
        variable ATTACKSet
        set ATTACKSet 1
        set ATTACKValue $value
    }
    variable TRANSPORTValue {}
    variable TRANSPORTSet 0
    proc staticGet_TRANSPORT {} {
        variable TRANSPORTValue
        variable TRANSPORTSet
        if {!$TRANSPORTSet} {
            set TRANSPORTSet 1
            set TRANSPORTValue [::GameSkillType new "Transport"]
        }
        return $TRANSPORTValue
    }
    proc staticSet_TRANSPORT {value} {
        variable TRANSPORTValue
        variable TRANSPORTSet
        set TRANSPORTSet 1
        set TRANSPORTValue $value
    }
}


