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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameCommandCanvas}

if {[info object isa class ::GameInputMappingCanvas]} {
    oo::define ::GameInputMappingCanvas superclass ::GameCommandCanvas
} else {
oo::class create ::GameInputMappingCanvas {
    superclass ::GameCommandCanvas
}
}

oo::define ::GameInputMappingCanvas {
    method initDefaults_GameInputMappingCanvas {} {
        my variable paintable helpPaintable colorFillPaintable inputMapping NONE abeClientInformation selectedGameKey selectedInput inputFactory
        set paintable {}
        set helpPaintable {}
        set colorFillPaintable {}
        set inputMapping {}
        set NONE {}
        set abeClientInformation {}
        set selectedGameKey {}
        set selectedInput {}
        set inputFactory {}
    }
    method initFields_GameInputMappingCanvas {} {
        
        
        
        
        my jset NONE [[::GameKeyFactory::getInstance] jget NONE]
        
        my jset selectedGameKey [my jget NONE]
        my jset selectedInput [my jget NONE]
        my jset inputFactory [::InputFactory::getInstance]
        return
    }
    
    constructor {abeClientInformation commandListener allBinaryGameLayerManager helpPaintable} {
        my initDefaults_GameInputMappingCanvas
        next $commandListener [::GameInputMappingCanvas::staticGet_NAME] [$allBinaryGameLayerManager getBackgroundBasicColor] [$allBinaryGameLayerManager getForegroundBasicColor]
        my initFields_GameInputMappingCanvas
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        if {[expr {$helpPaintable eq {}}]} {
            ::error [jexception Exception "Help Paintable Exception"]
        }
        my jset abeClientInformation $abeClientInformation
        my jset helpPaintable $helpPaintable
        my jset inputMapping [[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance]
        my jset paintable [::ProcessPaintable new]
        my jset colorFillPaintable [[::ColorFillPaintableFactory::getInstance] getInstance [$allBinaryGameLayerManager getBackgroundBasicColor] false]
    }
    

    method close {} {
        my variable NONE
        my [jsupermethod [self class] close]
        [my jget paintable] process
        my jset selectedGameKey $NONE
        my jset selectedInput $NONE
        my update
    }
    

    method initCommands {cmdListener} {
        my removeAllCommands
        my addCommand [[::GameCommandsFactory::getInstance] jget CLOSE_AND_SHOW_GAME_CANVAS]
        my addCommand [::GameInputMappingCanvas::staticGet_DEFAULT]
        my addCommand [::GameInputMappingInstructionsCanvas::staticGet_DISPLAY]
        my setCommandListener $cmdListener
    }
    

    method keyPressed {keyCode} {
        my keyPressedByDevice $keyCode 0
    }
    

    method keyReleased {keyCode} {
        my keyReleasedByDevice $keyCode 0
    }
    

    method keyRepeated {keyCode} {
        my keyRepeatedByDevice $keyCode 0
    }
    

    method keyPressedByDevice {keyCode deviceId} {
        my addGameKey $keyCode false
        my [jsupermethod [self class] keyPressedByDevice] $keyCode 0
    }
    

    method addGameKey {keyCode repeated} {
        try {
            [my jget logUtil] putF [jstr [[[::StringMaker new] append "Raw Device Key Code: "] append [::Integer::toHexString $keyCode]]] [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT]
            set gameKey [[my jget inputToGameKeyMapping] getInstanceForCanvas [self] $keyCode]
            set input [[my jget inputFactory] getInstanceById $keyCode]
            my processInputMapping $gameKey $input
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Key Event Error" [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT] $e
        }
    }
    

    method processInputMapping {gameKey input} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Start Passed GameKey: "
        $stringBuffer append [[my jget stringUtil] toString1 $gameKey]
        $stringBuffer append " Input: "
        $stringBuffer append [[my jget stringUtil] toString1 $input]
        [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget PROCESS]
        if {[expr {[my jget selectedGameKey] ne [my jget NONE]}]} {
            my gameActionCrud $gameKey $input
        } else {
            my setSelectedAction $gameKey
        }
    }
    

    method setSelectedAction {gameKey} {
        my variable selectedGameKey selectedInput
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Selected GameKey: "] append [[my jget stringUtil] toString1 $gameKey]]] [self] "setSelectedAction"
        my jset selectedGameKey $gameKey
        my jset selectedInput [my jget NONE]
        [my jget helpPaintable] update $selectedGameKey $selectedInput
        [my jget repaintBehavior] onChangeRepaint [self]
    }
    

    method gameActionCrud {gameKey input} {
        my variable inputMapping selectedGameKey selectedInput
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Start GameKey: "
        $stringBuffer append [[my jget stringUtil] toString1 $selectedGameKey]
        $stringBuffer append " Input: "
        $stringBuffer append [[my jget stringUtil] toString1 $selectedInput]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "gameActionCrud"
        if {[expr {$selectedInput eq [my jget NONE]}]} {
            set list [[$inputMapping getInputMapping] getMappedInput $selectedGameKey]
            set isInputAlreadyMappedToSelectedAction [$list contains $input]
            if {$isInputAlreadyMappedToSelectedAction} {
                [my jget logUtil] putF [jstr [[[::StringMaker new] append "Already Mapped Input: "] append [[my jget stringUtil] toString1 $input]]] [self] "gameActionCrud"
                my jset selectedInput $input
                [my jget helpPaintable] update $selectedGameKey $selectedInput
                [my jget repaintBehavior] onChangeRepaint [self]
            } else {
                my addNewMapping $gameKey $input
            }
        } elseif {[$inputMapping isDelete $input]} {
            my deleteCurrentMapping
        } else {
            my setSelectedAction $gameKey
        }
    }
    

    method addNewMapping {gameKey input} {
        my variable inputMapping selectedGameKey selectedInput
        set METHOD_NAME "addNewMapping"
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] $METHOD_NAME
        set isInputAlreadyMapped [[$inputMapping getInputMapping] isMapped $input]
        if {[expr {[expr {!$isInputAlreadyMapped}] && [expr {![$inputMapping isSystemInput $input]}]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Add Key Mapping : GameKey: "
            $stringBuffer append [[my jget stringUtil] toString1 $selectedGameKey]
            $stringBuffer append " Input: "
            $stringBuffer append [[my jget stringUtil] toString1 $selectedInput]
            [my jget logUtil] putF [jstr $stringBuffer] [self] $METHOD_NAME
            [$inputMapping getInputMapping] add $selectedGameKey $input
            my jset selectedInput $input
            my update
        } else {
            [my jget logUtil] putF "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" [self] $METHOD_NAME
            my setSelectedAction $gameKey
        }
    }
    

    method deleteCurrentMapping {} {
        my variable inputMapping selectedGameKey selectedInput
        set METHOD_NAME "deleteCurrentMapping"
        set list [[$inputMapping getInputMapping] getMappedInput $selectedGameKey]
        if {[expr {[$list size] > 1}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Start GameKey: "
            $stringBuffer append "Remove Key Mapping: GameKey: "
            $stringBuffer append [[my jget stringUtil] toString1 $selectedGameKey]
            $stringBuffer append " Input: "
            $stringBuffer append [[my jget stringUtil] toString1 $selectedInput]
            [my jget logUtil] putF [jstr $stringBuffer] [self] $METHOD_NAME
            [$inputMapping getInputMapping] remove $selectedGameKey $selectedInput
            my jset selectedInput [my jget NONE]
            my update
        } else {
            [my jget logUtil] putF "Can't Remove Last Key Mapping" [self] $METHOD_NAME
        }
    }
    
    method setDefault {args} {
        if {[llength $args] == 0} {
        my variable NONE
        [my jget inputMapping] setDefault [my jget abeClientInformation]
        [my jget helpPaintable] update $NONE $NONE
        [my jget repaintBehavior] onChangeRepaint [self]
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        [my jget inputMapping] update [my jget abeClientInformation]
        [my jget helpPaintable] update [my jget selectedGameKey] [my jget selectedInput]
        [my jget repaintBehavior] onChangeRepaint [self]
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget colorFillPaintable] paint $graphics
        [my jget helpPaintable] paint $graphics
        [my jget paintable] paint $graphics
        my [jsupermethod [self class] paint] $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameInputMappingCanvas} ::GameInputMappingCanvas {::InputMappingInterface}

namespace eval ::GameInputMappingCanvas {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GameInputMappingCanvas"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable DISPLAYValue {}
    variable DISPLAYSet 0
    proc staticGet_DISPLAY {} {
        variable DISPLAYValue
        variable DISPLAYSet
        if {!$DISPLAYSet} {
            set DISPLAYSet 1
            set DISPLAYValue [::Command new "Controls" [[::StringUtil::getInstance] jget EMPTY_STRING] [::Command::staticGet_SCREEN] 2]
        }
        return $DISPLAYValue
    }
    proc staticSet_DISPLAY {value} {
        variable DISPLAYValue
        variable DISPLAYSet
        set DISPLAYSet 1
        set DISPLAYValue $value
    }
    variable DEFAULTValue {}
    variable DEFAULTSet 0
    proc staticGet_DEFAULT {} {
        variable DEFAULTValue
        variable DEFAULTSet
        if {!$DEFAULTSet} {
            set DEFAULTSet 1
            set DEFAULTValue [::Command new "Default" [[::StringUtil::getInstance] jget EMPTY_STRING] [::Command::staticGet_SCREEN] 2]
        }
        return $DEFAULTValue
    }
    proc staticSet_DEFAULT {value} {
        variable DEFAULTValue
        variable DEFAULTSet
        set DEFAULTSet 1
        set DEFAULTValue $value
    }
}


