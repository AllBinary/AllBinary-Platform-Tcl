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
# package org.allbinary.game.paint.help
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HelpPaintable}

if {[info object isa class ::BasicInputMappingHelpPaintable]} {
    oo::define ::BasicInputMappingHelpPaintable superclass ::HelpPaintable
} else {
oo::class create ::BasicInputMappingHelpPaintable {
    superclass ::HelpPaintable
}
}

oo::define ::BasicInputMappingHelpPaintable {
    method initDefaults_BasicInputMappingHelpPaintable {} {
        my variable gameInputMappingArray NONE
        set gameInputMappingArray {}
        set NONE {}
    }
    method initFields_BasicInputMappingHelpPaintable {} {
        
        my jset NONE [[::GameKeyFactory::getInstance] jget NONE]
        return
    }
    
    constructor {gameInputMappingArray basicColor} {
        my initDefaults_BasicInputMappingHelpPaintable
        next "Help Screen" [[::BasicColorFactory::getInstance] jget BLACK] $basicColor
        my initFields_BasicInputMappingHelpPaintable
        my jset gameInputMappingArray $gameInputMappingArray
        my update [my jget NONE] [my jget NONE]
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args selectedGameKey selectedInput
        my variable gameInputMappingArray
        set gameKeyMapping [[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance]
        set EQUAL " = "
        set stringMaker [::StringMaker new]
        set size [$gameInputMappingArray length]
        set keyInfo [jarray $size {} {ClassOrInterfaceType}]
        set gameInputMapping {}
        set gameKey {}
        set list {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set gameInputMapping [$gameInputMappingArray get $index]
            set gameKey [$gameInputMapping getGameKey]
            set list [[$gameKeyMapping getInputMapping] getMappedInput $gameKey]
            $stringMaker delete 0 [$stringMaker length]
            $keyInfo set $index [jstr [[[$stringMaker append [$gameInputMapping getName]] append $EQUAL] append [my get $list]]]
        }
        my [jsupermethod [self class] setInputInfoP] $keyInfo
            return
        }
        return [next {*}$args]
    }
    

    method get {keyList} {
        set commonSeps [::CommonSeps::getInstance]
        set stringBuffer [::StringMaker new]
        set AND "and "
        set key {}
        set size [$keyList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [[$keyList jget objectArray] get $index]
            $stringBuffer append [$key getName]
            if {[expr {[jint [expr {$index + 1}]] < [$keyList size]}]} {
                if {[expr {[$keyList size] == 2}]} {
                    [$stringBuffer append [$commonSeps jget SPACE]] append $AND
                } else {
                    if {[expr {[jint [expr {$index + 2}]] == [$keyList size]}]} {
                        $stringBuffer append [$commonSeps jget COMMA_SEP]
                        $stringBuffer append $AND
                    } else {
                        $stringBuffer append [$commonSeps jget COMMA_SEP]
                    }
                }
            }
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.paint.help.BasicInputMappingHelpPaintable} ::BasicInputMappingHelpPaintable

namespace eval ::BasicInputMappingHelpPaintable {
}


