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
# package org.allbinary.game.score.displayable
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTextBox}

if {[info object isa class ::HighScoreTextBox]} {
    oo::define ::HighScoreTextBox superclass ::CustomTextBox
} else {
oo::class create ::HighScoreTextBox {
    superclass ::CustomTextBox
}
}

oo::define ::HighScoreTextBox {
    method initDefaults_HighScoreTextBox {} {
        my variable virtualKeyboardEventHandler highScoreUtil pleaseWait paintable submitted
        set virtualKeyboardEventHandler {}
        set highScoreUtil {}
        set pleaseWait {}
        set paintable {}
        set submitted false
    }
    method initFields_HighScoreTextBox {} {
        my jset virtualKeyboardEventHandler [::VirtualKeyboardEventHandler::getInstance]
        
        my jset pleaseWait [::SimpleTextPaintable new [[my jget commonStrings] jget PLEASE_WAIT] [[::BasicColorFactory::getInstance] jget WHITE]]
        my jset paintable [::NullPaintable::getInstance]
        my jset submitted false
        return
    }
    
    constructor {highScoresFactoryInterface highScoresHelper abeClientInformation gameInfo cmdListener name highScore backgrounBasicColor foregroundBasicColor} {
        my initDefaults_HighScoreTextBox
        next $cmdListener "New High Score Enter Name:" $name 12 [::TextField::staticGet_ANY] [::Font::getDefaultFont] $backgrounBasicColor $foregroundBasicColor
        my initFields_HighScoreTextBox
        my jset highScoreUtil [::HighScoreUtil new $highScoresFactoryInterface $highScoresHelper $abeClientInformation $gameInfo $cmdListener $name $highScore]
        set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
        if {[$operatingSystemInterface isOverScan]} {
            set username [[::InApplicationPurchaseFactory::getInstance] getUserName]
            [my getTextFieldItem] setString $username
        }
    }
    

    method initCommands {cmdListener} {
        my removeAllCommands
        [::PostGameCommandFactory::getInstance] addCommands [self]
        my addCommand [::HighScoreUtil::staticGet_SUBMIT_TEXTBOX_COMMAND]
        my setCommandListener $cmdListener
    }
    

    method open {} {
        [my jget virtualKeyboardEventHandler] open
        my jset paintable [::NullPaintable::getInstance]
        my [jsupermethod [self class] open]
    }
    

    method close {} {
        my variable paintable
        [my jget virtualKeyboardEventHandler] close
        my jset paintable [my jget pleaseWait]
        [my jget repaintBehavior] onChangeRepaint [self]
        my [jsupermethod [self class] close]
        my removeCommand [::HighScoreUtil::staticGet_SUBMIT_TEXTBOX_COMMAND]
        my update
        if {[my jget submitted]} {
            [my jget highScoreUtil] saveHighScore
        } else {
        }
        my jset paintable [::NullPaintable::getInstance]
        [my jget repaintBehavior] onChangeRepaint [self]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        set name [[my getTextFieldItem] getString]
        [my jget highScoreUtil] update $name
        my [jsupermethod [self class] update]
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my [jsupermethod [self class] paint] $graphics
        [my jget paintable] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method saveHighScore {} {
        [my jget highScoreUtil] saveHighScore
    }
    
    method submit {args} {
        if {[llength $args] == 0} {
        [my jget highScoreUtil] submit [self]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.score.displayable.HighScoreTextBox} ::HighScoreTextBox

namespace eval ::HighScoreTextBox {
}


