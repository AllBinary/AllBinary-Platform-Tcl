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
# package org.allbinary.input.automation.robot

if {[info object isa class ::InputRobotFactory]} {
    oo::define ::InputRobotFactory superclass ::JObject
} else {
oo::class create ::InputRobotFactory {
    superclass ::JObject
}
}

oo::define ::InputRobotFactory {
    method initDefaults_InputRobotFactory {} {
        my variable logUtil commonStrings hashtable helpSetListenerInterface
        set logUtil {}
        set commonStrings {}
        set hashtable {}
        set helpSetListenerInterface {}
    }
    method initFields_InputRobotFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_InputRobotFactory
        next
        my initFields_InputRobotFactory
        try {
            set graphenv [::GraphicsEnvironment::getLocalGraphicsEnvironment]
            set screens [$graphenv getScreenDevices]
            set inputRobotInterface {}
            for {set i 0} {[expr {$i < [$screens length]}]} {jpostincr i 1} {
                set inputRobotInterface [::InputRobot new [$screens get $i]]
                [my jget logUtil] putF [string cat "Adding Robot: " [$inputRobotInterface getName]] [self] "getRobots"
                [my get] put [$inputRobotInterface getName] $inputRobotInterface
            }
            [my jget logUtil] putF [string cat "Number Of Robots: " [jstr [[my jget hashtable] size]]] [self] "getRobots"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method addListener {helpSetListenerInterface} {
        my jset helpSetListenerInterface $helpSetListenerInterface
    }
    

    method add {inputRobotInterface} {
        my variable logUtil helpSetListenerInterface
        $logUtil putF [string cat "Adding InputRobotInterface: " [$inputRobotInterface getName]] [self] "add"
        [my get] put [$inputRobotInterface getName] $inputRobotInterface
        set helpSet [$inputRobotInterface getHelpSet]
        if {[expr {$helpSetListenerInterface ne {}}]} {
            if {[expr {$helpSet ne {}}]} {
                if {[expr {![::JavaHelpSetNotifier::isNotified $helpSet]}]} {
                    set helpSetEvent [::HelpSetEvent new [self] $helpSet [::HelpSetEvent::staticGet_HELPSET_ADDED]]
                    $helpSetListenerInterface helpSetAdded $helpSetEvent
                }
            } else {
                $logUtil putF [string cat "Null HelpSet For: " [$inputRobotInterface getName]] [self] "add"
            }
        } else {
            $logUtil putF "No HelpSet Listener" [self] "add"
        }
    }
    

    method loadLibraries {} {
        set set [[my get] keySet]
        [my jget logUtil] putF "Loading Libraries" [self] "loadLibraries"
        set nameArray [$set toArray]
        set size [$nameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set inputRobotInterface [[::InputRobotFactory::getInstance] get [$nameArray get $index]]
            ::InputRobotFactory::loadLibrary $inputRobotInterface
        }
    }
    
    
    

    method unloadLibraries {} {
        my variable logUtil
        $logUtil putF "Unloading Libraries" [self] "unloadLibraries"
        set set [[my get] keySet]
        set inputRobotInterface {}
        set inputRobotArray [$set toArray]
        set size [$inputRobotArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set inputRobotInterface [my get [$inputRobotArray get $index]]
            if {[::InterfaceUtil::isImplemented {::SecuredNativeLibraryInterface} $inputRobotInterface]} {
                $logUtil putF [string cat "Unloading Library: " [$inputRobotInterface getName]] [self] "unloadLibraries"
                set securedNativeLibraryInterface $inputRobotInterface
                $securedNativeLibraryInterface unload
            }
        }
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        return [my jget hashtable]
            return
        }
        if {[llength $args] == 1} {
            lassign $args name
        [my jget logUtil] putF [string cat "Getting Robot: " $name] [self] "getRobots"
        return [[my jget hashtable] get $name]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.automation.robot.InputRobotFactory} ::InputRobotFactory

namespace eval ::InputRobotFactory {
    variable inputRobotFactoryValue {}
    variable inputRobotFactorySet 0
    proc staticGet_inputRobotFactory {} {
        variable inputRobotFactoryValue
        variable inputRobotFactorySet
        if {!$inputRobotFactorySet} {
            set inputRobotFactorySet 1
            set inputRobotFactoryValue [::InputRobotFactory new]
        }
        return $inputRobotFactoryValue
    }
    proc staticSet_inputRobotFactory {value} {
        variable inputRobotFactoryValue
        variable inputRobotFactorySet
        set inputRobotFactorySet 1
        set inputRobotFactoryValue $value
    }
    proc getInstance {} {
        return [::InputRobotFactory::staticGet_inputRobotFactory]
    }
    proc loadLibraries {collection} {
        set logUtil [::LogUtil::getInstance]
        $logUtil putF "Loading Libraries" "InputRobotFactory" "loadLibraries"
        set iterator [$collection iterator]
        while {[$iterator hasNext]} {
            ::InputRobotFactory::loadLibrary [$iterator next]
        }
    }
    proc loadLibrary {inputRobotInterface} {
        set logUtil [::LogUtil::getInstance]
        if {[::InterfaceUtil::isImplemented {::SecuredNativeLibraryInterface} $inputRobotInterface]} {
            $logUtil putF [string cat "Loading Library: " [$inputRobotInterface getName]] "InputRobotFactory" "loadLibraries"
            set securedNativeLibraryInterface $inputRobotInterface
            $securedNativeLibraryInterface load
        }
    }
}


