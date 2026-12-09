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
# package org.allbinary.game.score
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScoreCommandsBaseFactory}

if {[info object isa class ::HighScoreCommandsFactory]} {
    oo::define ::HighScoreCommandsFactory superclass ::HighScoreCommandsBaseFactory
} else {
oo::class create ::HighScoreCommandsFactory {
    superclass ::HighScoreCommandsBaseFactory
}
}

oo::define ::HighScoreCommandsFactory {
    method initDefaults_HighScoreCommandsFactory {} {
    }
    method initFields_HighScoreCommandsFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_HighScoreCommandsFactory
        next [jarrayfrom [list [[::HighScoreCommands::getInstance] jget PERSONAL] [[::HighScoreCommands::getInstance] jget WORLD]] {ClassOrInterfaceType}]
        my initFields_HighScoreCommandsFactory
    }
}
jregisterclass {org.allbinary.game.score.HighScoreCommandsFactory} ::HighScoreCommandsFactory

namespace eval ::HighScoreCommandsFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HighScoreCommandsFactory new]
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
        return [::HighScoreCommandsFactory::staticGet_instance]
    }
}


