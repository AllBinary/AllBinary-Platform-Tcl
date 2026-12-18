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
# package org.allbinary.logic.system.hardware.linux

if {[info object isa class ::LinuxHardware]} {
    oo::define ::LinuxHardware superclass ::JObject
} else {
oo::class create ::LinuxHardware {
    superclass ::JObject
}
}

oo::define ::LinuxHardware {
    method initDefaults_LinuxHardware {} {
        my variable logUtil commonStrings componentInterfaceVector videoInterfaceVector hardDriveControllerInterfaceVector cpuInterfaceVector usbInterfaceVector ethernetInterfaceVector multimediaInterfaceVector fireWireInterfaceVector bridgeInterfaceVector hardDriveInterfaceVector macInterfaceVector monitorInterfaceVector NAME MINHARDWARE
        set logUtil {}
        set commonStrings {}
        set componentInterfaceVector {}
        set videoInterfaceVector {}
        set hardDriveControllerInterfaceVector {}
        set cpuInterfaceVector {}
        set usbInterfaceVector {}
        set ethernetInterfaceVector {}
        set multimediaInterfaceVector {}
        set fireWireInterfaceVector {}
        set bridgeInterfaceVector {}
        set hardDriveInterfaceVector {}
        set macInterfaceVector {}
        set monitorInterfaceVector {}
        set NAME {}
        set MINHARDWARE 0
    }
    method initFields_LinuxHardware {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        my jset NAME "Linux Hardware Profile"
        my jset MINHARDWARE 5
        return
    }
    
    constructor {args} {
        my initDefaults_LinuxHardware
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs path
                lappend jctorCalls [list jctor_LinuxHardware_1 {*}$jctorArgs]
                next 
                my initFields_LinuxHardware
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_LinuxHardware_2 {*}$jctorArgs]
                next 
                my initFields_LinuxHardware
                break
            }
            ::error "No matching LinuxHardware constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_LinuxHardware_1 {path} {
        my init $path
    }
    
    method jctor_LinuxHardware_2 {} {
        my init [::LinuxHardware::staticGet_PCIFILE]
        if {[expr {[[my jget componentInterfaceVector] size] < [my jget MINHARDWARE]}]} {
            ::error [jexception Exception "Not Enough Data For A Valid License On Linux"]
        }
        set cpu [::Cpu new]
        if {[expr {$cpu ne {}}]} {
            [my jget cpuInterfaceVector] add $cpu
            [my jget componentInterfaceVector] add $cpu
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
            [my jget logUtil] putF [string cat "Hardware Data: " [jstr [self]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args filePath
        set lineNumberReader {}
        try {
            my init $lineNumberReader $filePath
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
                [my jget logUtil] put [string cat "Hardware Data: " [jstr [self]]] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args lineNumberReader filePath
        my variable logUtil commonStrings componentInterfaceVector
        try {
            my jset componentInterfaceVector [::BasicArrayListD new]
            my jset videoInterfaceVector [::BasicArrayListD new]
            my jset hardDriveControllerInterfaceVector [::BasicArrayListD new]
            my jset cpuInterfaceVector [::BasicArrayListD new]
            my jset usbInterfaceVector [::BasicArrayListD new]
            my jset ethernetInterfaceVector [::BasicArrayListD new]
            my jset multimediaInterfaceVector [::BasicArrayListD new]
            my jset fireWireInterfaceVector [::BasicArrayListD new]
            my jset bridgeInterfaceVector [::BasicArrayListD new]
            my jset hardDriveInterfaceVector [::BasicArrayListD new]
            my jset macInterfaceVector [::BasicArrayListD new]
            my jset monitorInterfaceVector [::BasicArrayListD new]
            set pciFile [::FileReader new $filePath]
            set lineNumberReader [::LineNumberReader new $pciFile]
            if {[expr {$lineNumberReader eq {}}]} {
                set fileVector [[::SubDirectory::getInstance] search $filePath [::AbFile::createAbFile [[::FilePathData::getInstance] jget PATH_START]]]
                if {[expr {![$fileVector isEmpty]}]} {
                    set file [$fileVector get 0]
                    set lineNumberReader [::LineNumberReader new [::FileReader new [$file getPath]]]
                }
                if {[expr {$lineNumberReader eq {}}]} {
                    ::error [jexception Exception "No Linux File Data"]
                }
            }
            if {[expr {$lineNumberReader ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
                    $logUtil putF "PCI File Found" [self] [$commonStrings jget CONSTRUCTOR]
                }
                set nextLine [$lineNumberReader readLine]
                while {[expr {$nextLine ne {}}]} {
                    if {[my isNextHardware $nextLine]} {
                        break
                    }
                    set nextLine [$lineNumberReader readLine]
                }
                while {[my isNextHardware $nextLine]} {
                    set componentData [::StringMaker new]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
                        $logUtil putF [string cat "Found Hardware Device: " [jstr [$componentInterfaceVector size]]] [self] [$commonStrings jget CONSTRUCTOR]
                    }
                    $componentData append $nextLine
                    $componentData append [[::CommonSeps::getInstance] jget NEW_LINE]
                    set nextLine [$lineNumberReader readLine]
                    set componentType [[::PCComponentFactory::getInstance] getComponentType $nextLine]
                    while {true} {
                        $componentData append $nextLine
                        $componentData append [[::CommonSeps::getInstance] jget NEW_LINE]
                        set nextLine [$lineNumberReader readLine]
                        if {[expr {[expr {$nextLine eq {}}] || [my isNextHardware $nextLine]}]} {
                            break
                        }
                    }
                    set componentInterface [[::PCComponentFactory::getInstance] getInstance $componentType [jstr $componentData]]
                    if {[expr {$componentInterface ne {}}]} {
                        $componentInterfaceVector add $componentInterface
                    }
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
                    $logUtil putF "Could not load PCI File" [self] [$commonStrings jget CONSTRUCTOR]
                }
            }
            $lineNumberReader close
        } finally {
            if {[expr {$lineNumberReader ne {}}]} {
                $lineNumberReader close
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getMultimedia {index} {
        return [[my jget multimediaInterfaceVector] get $index]
    }
    

    method getBridge {index} {
        return [[my jget bridgeInterfaceVector] get $index]
    }
    

    method getCpu {index} {
        return [[my jget cpuInterfaceVector] get $index]
    }
    

    method getEthernet {index} {
        return [[my jget ethernetInterfaceVector] get $index]
    }
    

    method getFireWire {index} {
        return [[my jget fireWireInterfaceVector] get $index]
    }
    

    method getHardDriveController {index} {
        return [[my jget hardDriveControllerInterfaceVector] get $index]
    }
    

    method getHardDrive {index} {
        return [[my jget hardDriveInterfaceVector] get $index]
    }
    

    method getMachineAccessControlAddress {index} {
        return [[my jget macInterfaceVector] get $index]
    }
    

    method getMonitor {index} {
        return [[my jget monitorInterfaceVector] get $index]
    }
    

    method getUsb {index} {
        return [[my jget usbInterfaceVector] get $index]
    }
    

    method getVideo {index} {
        return [[my jget videoInterfaceVector] get $index]
    }
    

    method getComponent {index} {
        return [[my jget componentInterfaceVector] get $index]
    }
    

    method toString {} {
        my variable componentInterfaceVector
        set hardwareBuffer [::StringMaker new]
        set size [$componentInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set componentInterface [$componentInterfaceVector get $index]
            $hardwareBuffer append "Component "
            $hardwareBuffer appendint $index
            $hardwareBuffer append ": \n"
            $hardwareBuffer append [jstr $componentInterface]
            $hardwareBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        }
        return [jstr $hardwareBuffer]
    }
    

    method compareTo {hardwareInterface} {
        return true
    }
    

    method difference {hardwareInterface} {
        return [[::StdUtil::getInstance] jget NULL_TABLE]
    }
    

    method isNextHardware {nextLine} {
        if {[expr {$nextLine ne {}}]} {
            set index [jstringfind $nextLine "Bus" first]
            if {[expr {[expr {$index >= 0}] && [expr {$index < 4}]}]} {
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.logic.system.hardware.linux.LinuxHardware} ::LinuxHardware {::HardwareInterface}

namespace eval ::LinuxHardware {
    variable PCIFILEValue {}
    variable PCIFILESet 0
    proc staticGet_PCIFILE {} {
        variable PCIFILEValue
        variable PCIFILESet
        if {!$PCIFILESet} {
            set PCIFILESet 1
            set PCIFILEValue "/proc/pci"
        }
        return $PCIFILEValue
    }
    proc staticSet_PCIFILE {value} {
        variable PCIFILEValue
        variable PCIFILESet
        set PCIFILESet 1
        set PCIFILEValue $value
    }
}


