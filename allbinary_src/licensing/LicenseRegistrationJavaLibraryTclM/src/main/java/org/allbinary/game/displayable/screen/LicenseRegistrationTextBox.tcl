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
# package org.allbinary.game.displayable.screen
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTextBox}

if {[info object isa class ::LicenseRegistrationTextBox]} {
    oo::define ::LicenseRegistrationTextBox superclass ::CustomTextBox
} else {
oo::class create ::LicenseRegistrationTextBox {
    superclass ::CustomTextBox
}
}

oo::define ::LicenseRegistrationTextBox {
    method initDefaults_LicenseRegistrationTextBox {} {
        my variable logUtil pleaseWaitPaintable paintable
        set logUtil {}
        set pleaseWaitPaintable {}
        set paintable {}
    }
    method initFields_LicenseRegistrationTextBox {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset pleaseWaitPaintable [::SimpleTextPaintable new [[my jget commonStrings] jget PLEASE_WAIT] [[::BasicColorFactory::getInstance] jget WHITE]]
        my jset paintable [::NullPaintable::getInstance]
        return
    }
    
    constructor {cmdListener backgrounBasicColor foregroundBasicColor} {
        my initDefaults_LicenseRegistrationTextBox
        next $cmdListener "Enter Registration Code:" [[::StringUtil::getInstance] jget EMPTY_STRING] 60 [::TextField::staticGet_ANY] [::Font::getDefaultFont] $backgrounBasicColor $foregroundBasicColor
        my initFields_LicenseRegistrationTextBox
    }
    

    method initCommands {cmdListener} {
        my removeAllCommands
        my addCommand [[::GameCommandsFactory::getInstance] jget CLOSE_AND_SHOW_GAME_CANVAS]
        my addCommand [[::GameCommandsFactory::getInstance] jget TOGGLE_KEYBOARD]
        my addCommand [::LicenseRegistrationTextBox::staticGet_SUBMIT_COMMAND]
        my setCommandListener $cmdListener
    }
    

    method open {} {
        try {
            set virtualKeyboardEventHandler [::VirtualKeyboardEventHandler::getInstance]
            $virtualKeyboardEventHandler fireEvent [$virtualKeyboardEventHandler jget SHOW_EVENT]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "open" $e
        }
        my [jsupermethod [self class] open]
        my jset paintable [::NullPaintable::getInstance]
        my repaint
    }
    

    method close {} {
        try {
            set virtualKeyboardEventHandler [::VirtualKeyboardEventHandler::getInstance]
            $virtualKeyboardEventHandler fireEvent [$virtualKeyboardEventHandler jget HIDE_EVENT]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "open" $e
        }
        my jset paintable [my jget pleaseWaitPaintable]
        my repaint
        my [jsupermethod [self class] close]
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
    

    method submit {} {
        set commandListener [my getCustomCommandListener]
        $commandListener commandAction [::LicenseRegistrationTextBox::staticGet_SUBMIT_COMMAND] [self]
    }
}
jregisterclass {org.allbinary.game.displayable.screen.LicenseRegistrationTextBox} ::LicenseRegistrationTextBox

namespace eval ::LicenseRegistrationTextBox {
    variable DISPLAY_COMMANDValue {}
    variable DISPLAY_COMMANDSet 0
    proc staticGet_DISPLAY_COMMAND {} {
        variable DISPLAY_COMMANDValue
        variable DISPLAY_COMMANDSet
        if {!$DISPLAY_COMMANDSet} {
            set DISPLAY_COMMANDSet 1
            set DISPLAY_COMMANDValue [::Command new "Register" [[::StringUtil::getInstance] jget EMPTY_STRING] [::Command::staticGet_SCREEN] 3]
        }
        return $DISPLAY_COMMANDValue
    }
    proc staticSet_DISPLAY_COMMAND {value} {
        variable DISPLAY_COMMANDValue
        variable DISPLAY_COMMANDSet
        set DISPLAY_COMMANDSet 1
        set DISPLAY_COMMANDValue $value
    }
    variable SUBMIT_COMMANDValue {}
    variable SUBMIT_COMMANDSet 0
    proc staticGet_SUBMIT_COMMAND {} {
        variable SUBMIT_COMMANDValue
        variable SUBMIT_COMMANDSet
        if {!$SUBMIT_COMMANDSet} {
            set SUBMIT_COMMANDSet 1
            set SUBMIT_COMMANDValue [::Command new "Submit" [[::StringUtil::getInstance] jget EMPTY_STRING] [::Command::staticGet_SCREEN] 3]
        }
        return $SUBMIT_COMMANDValue
    }
    proc staticSet_SUBMIT_COMMAND {value} {
        variable SUBMIT_COMMANDValue
        variable SUBMIT_COMMANDSet
        set SUBMIT_COMMANDSet 1
        set SUBMIT_COMMANDValue $value
    }
}


