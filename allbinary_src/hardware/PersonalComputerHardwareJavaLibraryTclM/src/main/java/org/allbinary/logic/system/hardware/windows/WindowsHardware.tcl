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
# package org.allbinary.logic.system.hardware.windows

if {[info object isa class ::WindowsHardware]} {
    oo::define ::WindowsHardware superclass ::JObject
} else {
oo::class create ::WindowsHardware {
    superclass ::JObject
}
}

oo::define ::WindowsHardware {
    method initDefaults_WindowsHardware {} {
        my variable componentInterfaceVector videoInterfaceVector hardDriveControllerInterfaceVector cpuInterfaceVector usbInterfaceVector ethernetInterfaceVector multimediaInterfaceVector fireWireInterfaceVector bridgeInterfaceVector hardDriveInterfaceVector macInterfaceVector monitorInterfaceVector NAME MINHARDWARE componentFactory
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
        set componentFactory {}
    }
    method initFields_WindowsHardware {} {
        
        
        
        
        
        
        
        
        
        
        
        
        my jset NAME "Windows Hardware Profile"
        my jset MINHARDWARE 0
        my jset componentFactory [::ComponentFactory::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_WindowsHardware
        next
        my initFields_WindowsHardware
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
            if {[expr {[[my jget componentInterfaceVector] size] < [my jget MINHARDWARE]}]} {
                ::error [jexception Exception "Not Enough Data For A Valid License On Windows"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method getComponentType {component} {
        my variable componentFactory
        if {[expr {[jstringfind $component [jstr [$componentFactory jget ETHERNET]] first] >= 0}]} {
            return [jstr [$componentFactory jget ETHERNET]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget BRIDGE]] first] >= 0}]} {
            return [jstr [$componentFactory jget BRIDGE]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget IDE]] first] >= 0}]} {
            return [jstr [$componentFactory jget IDE]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget MULTIMEDIA]] first] >= 0}]} {
            return [jstr [$componentFactory jget MULTIMEDIA]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget SCSI]] first] >= 0}]} {
            return [jstr [$componentFactory jget SCSI]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget USB]] first] >= 0}]} {
            return [jstr [$componentFactory jget USB]]
        } elseif {[expr {[jstringfind $component [jstr [$componentFactory jget VGA]] first] >= 0}]} {
            return [jstr [$componentFactory jget VGA]]
        } else {
            return {}
        }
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
}
jregisterclass {org.allbinary.logic.system.hardware.windows.WindowsHardware} ::WindowsHardware {::HardwareInterface}

namespace eval ::WindowsHardware {
}


