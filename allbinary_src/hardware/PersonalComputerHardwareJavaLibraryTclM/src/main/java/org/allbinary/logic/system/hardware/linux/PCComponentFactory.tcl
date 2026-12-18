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

if {[info object isa class ::PCComponentFactory]} {
    oo::define ::PCComponentFactory superclass ::JObject
} else {
oo::class create ::PCComponentFactory {
    superclass ::JObject
}
}

oo::define ::PCComponentFactory {
    method initDefaults_PCComponentFactory {} {
        my variable logUtil componentFactory
        set logUtil {}
        set componentFactory {}
    }
    method initFields_PCComponentFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset componentFactory [::ComponentFactory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_PCComponentFactory
        next
        my initFields_PCComponentFactory
    }
    

    method getInstance {component componentData} {
        my variable componentFactory
        try {
            if {[expr {$component ne {}}]} {
                if {[expr {[jcompareto $component [jstr [$componentFactory jget ETHERNET]]] == 0}]} {
                    return [::Ethernet new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget BRIDGE]]] == 0}]} {
                    return [::Bridge new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget IDE]]] == 0}]} {
                    return [::HardDriveController new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget MULTIMEDIA]]] == 0}]} {
                    return [::Media new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget SCSI]]] == 0}]} {
                    return [::HardDriveController new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget USB]]] == 0}]} {
                    return [::Usb new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget VGA]]] == 0}]} {
                    return [::Video new $componentData]
                } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget PCI]]] == 0}]} {
                    return [::PCI new $componentData]
                }
            }
            return [::Unknown new $componentData]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return [::Unknown new [$commonStrings jget EXCEPTION]]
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
        } elseif {[expr {[jcompareto $component [jstr [$componentFactory jget PCI]]] == 0}]} {
            return [jstr [$componentFactory jget PCI]]
        }
        return [jstr [$componentFactory jget UNKNOWN]]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.linux.PCComponentFactory} ::PCComponentFactory

namespace eval ::PCComponentFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PCComponentFactory new]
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
        return [::PCComponentFactory::staticGet_instance]
    }
}


