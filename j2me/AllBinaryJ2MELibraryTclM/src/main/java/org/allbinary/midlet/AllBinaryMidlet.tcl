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
# package org.allbinary.midlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MIDlet}

if {[info object isa class ::AllBinaryMidlet]} {
    oo::define ::AllBinaryMidlet superclass ::MIDlet
} else {
oo::class create ::AllBinaryMidlet {
    superclass ::MIDlet
}
}

oo::define ::AllBinaryMidlet {
    method initDefaults_AllBinaryMidlet {} {
        my variable logUtil commonStrings SET_DISPLAY SETTING_ _DISPLAY_ SETTING_NO_TITLE hashtable midletDestroyed
        set logUtil {}
        set commonStrings {}
        set SET_DISPLAY {}
        set SETTING_ {}
        set _DISPLAY_ {}
        set SETTING_NO_TITLE {}
        set hashtable {}
        set midletDestroyed false
    }
    method initFields_AllBinaryMidlet {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset SET_DISPLAY "setDisplay"
        my jset SETTING_ "Setting: "
        my jset _DISPLAY_ " Display: "
        my jset SETTING_NO_TITLE "Setting: No Title, Display: "
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_AllBinaryMidlet
        next
        my initFields_AllBinaryMidlet
        [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] "AllBinaryMidlet::AllBinaryMidlet"
    }
    

    method setDisplay {newDisplay} {
        set title [[::StringUtil::getInstance] jget EMPTY_STRING]
        if {[expr {$newDisplay ne [::NullCanvas::staticGet_NULL_CANVAS]}]} {
            set title [$newDisplay getTitle]
            [my jget logUtil] putF [jstr [[[[[::StringMaker new] append [my jget SETTING_]] append $title] append [my jget _DISPLAY_]] append [[::StringUtil::getInstance] toString1 $newDisplay]]] [self] [my jget SET_DISPLAY]
        }
        set display [my getDisplay]
        $display setCurrent $newDisplay
    }
    

    method getDisplay {} {
        return [::Display::getDisplay [self]]
    }
    

    method getCurrentDisplayable {} {
        return [[::Display::getDisplay [self]] getCurrent]
    }
    

    method setDestroyed {destroyed} {
        my jset midletDestroyed $destroyed
    }
    

    method isDestroyed {} {
        return [my jget midletDestroyed]
    }
    

    method startApp {} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method pauseApp {} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method destroyAppInRunnable {unconditional isProgress} {
    }
    

    method destroyApp {unconditional} {
        my variable logUtil commonStrings
        set METHOD_NAME "AllBinaryMidlet::destroyApp"
        try {
            $logUtil putF [$commonStrings jget START] [self] $METHOD_NAME
            ::PreLogUtil::put [::Memory::getInfo] [self] $METHOD_NAME
            my setDestroyed true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] $METHOD_NAME $e
        }
    }
    

    method setStartStateHashtable {hashtable} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] append [[::StringUtil::getInstance] toString1 $hashtable]]] [self] "setStartStateHashtable"
        my jset hashtable $hashtable
    }
    

    method getStartStateHashtable {} {
        my variable hashtable
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] append [[::StringUtil::getInstance] toString1 $hashtable]]] [self] "getStartStateHashtable"
        return $hashtable
    }
    

    method getCurrentStateHashtable {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getStateHashtable"
        return [[::StdUtil::getInstance] jget NULL_TABLE]
    }
    
    method commandAction {args} {
        if {[llength $args] == 2} {
            lassign $args command displayable
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.midlet.AllBinaryMidlet} ::AllBinaryMidlet {::CommandListener}

namespace eval ::AllBinaryMidlet {
    variable NULL_ALLBINARY_MIDLETValue {}
    variable NULL_ALLBINARY_MIDLETSet 0
    proc staticGet_NULL_ALLBINARY_MIDLET {} {
        variable NULL_ALLBINARY_MIDLETValue
        variable NULL_ALLBINARY_MIDLETSet
        if {!$NULL_ALLBINARY_MIDLETSet} {
            set NULL_ALLBINARY_MIDLETSet 1
            set NULL_ALLBINARY_MIDLETValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $NULL_ALLBINARY_MIDLETValue
    }
    proc staticSet_NULL_ALLBINARY_MIDLET {value} {
        variable NULL_ALLBINARY_MIDLETValue
        variable NULL_ALLBINARY_MIDLETSet
        set NULL_ALLBINARY_MIDLETSet 1
        set NULL_ALLBINARY_MIDLETValue $value
    }
    proc getNullInstance {} {
        if {[expr {[::AllBinaryMidlet::staticGet_NULL_ALLBINARY_MIDLET] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::AllBinaryMidlet::staticSet_NULL_ALLBINARY_MIDLET [::AllBinaryMidlet new]
        }
        return [::AllBinaryMidlet::staticGet_NULL_ALLBINARY_MIDLET]
    }
}


