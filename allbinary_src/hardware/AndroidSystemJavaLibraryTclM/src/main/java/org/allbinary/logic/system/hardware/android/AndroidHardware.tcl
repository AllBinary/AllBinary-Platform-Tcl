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
# package org.allbinary.logic.system.hardware.android

if {[info object isa class ::AndroidHardware]} {
    oo::define ::AndroidHardware superclass ::JObject
} else {
oo::class create ::AndroidHardware {
    superclass ::JObject
}
}

oo::define ::AndroidHardware {
    method initDefaults_AndroidHardware {} {
        my variable logUtil commonStrings componentInterfaceVector PROC_BUS_INPUT_DIRECTORY DEVICES MINHARDWARE
        set logUtil {}
        set commonStrings {}
        set componentInterfaceVector {}
        set PROC_BUS_INPUT_DIRECTORY {}
        set DEVICES {}
        set MINHARDWARE 0
    }
    method initFields_AndroidHardware {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset componentInterfaceVector [::BasicArrayListD new]
        my jset PROC_BUS_INPUT_DIRECTORY "/proc/bus/input/"
        my jset DEVICES [string cat [my jget PROC_BUS_INPUT_DIRECTORY] "devices/"]
        my jset MINHARDWARE 3
        return
    }
    
    constructor {} {
        my initDefaults_AndroidHardware
        next
        my initFields_AndroidHardware
        my init [my jget DEVICES]
        set size [[my jget componentInterfaceVector] size]
        if {[expr {$size < [my jget MINHARDWARE]}]} {
            ::error [jexception Exception "Not Enough Data For A Valid License On Linux"]
        }
    }
    

    method init {filePath} {
        set lineNumberReader [::NullCloseable::staticGet_NULL_CLOSEABLE]
        try {
            set lineNumberReader [my get $filePath]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [string cat "Hardware Data: " [jstr [self]]] [self] [[my jget commonStrings] jget INIT] $e
            ::error $e
        } finally {
            if {[expr {$lineNumberReader ne {}}]} {
                $lineNumberReader close
            }
        }
    }
    

    method get {filePath} {
        my variable componentInterfaceVector
        my jset componentInterfaceVector [::BasicArrayListD new]
        set pciFile [::FileReader new $filePath]
        set lineNumberReader [::LineNumberReader new $pciFile]
        [my jget logUtil] putF "File Found" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set nextLine [$lineNumberReader readLine]
        while {[expr {$nextLine ne {}}]} {
            set nextLine [$lineNumberReader readLine]
            $componentInterfaceVector add [::UnknownHardware new $nextLine]
        }
        return $lineNumberReader
    }
    

    method getComponent {index} {
        return [[my jget componentInterfaceVector] get $index]
    }
    

    method toString {} {
        my variable componentInterfaceVector
        set stringBuilder [::StringMaker new]
        set size [$componentInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set componentInterface [$componentInterfaceVector get $index]
            $stringBuilder append [jstr $componentInterface]
            $stringBuilder append [[::CommonSeps::getInstance] jget NEW_LINE]
        }
        return [jstr $stringBuilder]
    }
    

    method compareTo {hardwareInterface} {
        return true
    }
    

    method difference {hardwareInterface} {
        return [[::StdUtil::getInstance] jget NULL_TABLE]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.android.AndroidHardware} ::AndroidHardware {::HardwareInterface}

namespace eval ::AndroidHardware {
}


