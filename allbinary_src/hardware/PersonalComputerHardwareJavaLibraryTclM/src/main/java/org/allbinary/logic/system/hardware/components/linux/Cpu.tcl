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
# package org.allbinary.logic.system.hardware.components.linux

if {[info object isa class ::Cpu]} {
    oo::define ::Cpu superclass ::JObject
} else {
oo::class create ::Cpu {
    superclass ::JObject
}
}

oo::define ::Cpu {
    method initDefaults_Cpu {} {
        my variable logUtil commonStrings CPUFILE cpuHashMap
        set logUtil {}
        set commonStrings {}
        set CPUFILE {}
        set cpuHashMap {}
    }
    method initFields_Cpu {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset CPUFILE "/proc/cpuinfo"
        
        return
    }
    
    constructor {args} {
        my initDefaults_Cpu
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs filePath
                lappend jctorCalls [list jctor_Cpu_1 {*}$jctorArgs]
                next 
                my initFields_Cpu
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_Cpu_2 {*}$jctorArgs]
                next 
                my initFields_Cpu
                break
            }
            ::error "No matching Cpu constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Cpu_1 {filePath} {
        my init $filePath
    }
    
    method jctor_Cpu_2 {} {
        my init [my jget CPUFILE]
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
                [my jget logUtil] put [jstr [[[::StringMaker new] append "Cpu Data: "] append [jstr [self]]]] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args lineNumberReader filePath
        my variable cpuHashMap
        try {
            set fileReader [::FileReader new $filePath]
            set lineNumberReader [::LineNumberReader new $fileReader]
            my jset cpuHashMap [[::StdUtil::getInstance] createHashMap]
            if {[expr {$lineNumberReader eq {}}]} {
                set fileVector [[::SubDirectory::getInstance] search $filePath [::AbFile::createAbFile [[::FilePathData::getInstance] jget PATH_START]]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OS]]} {
                    [my jget logUtil] putF [jstr [[[::StringMaker new] append "Cpu File BasicArrayList Size: "] appendint [$fileVector size]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
                }
                if {[expr {![$fileVector isEmpty]}]} {
                    set file [$fileVector get 0]
                    set lineNumberReader [::LineNumberReader new [::FileReader new [$file getPath]]]
                }
            }
            if {[expr {$lineNumberReader ne {}}]} {
                set nextLine [$lineNumberReader readLine]
                while {[expr {$nextLine ne {}}]} {
                    set index [jstringfind $nextLine [jchar [scan ":" %c]] first]
                    if {[expr {$index >= 0}]} {
                        set key [jsubstring $nextLine 0 $index]
                        set valueIndex [jint [expr {$index + 1}]]
                        set value [jsubstring $nextLine $valueIndex [string length $nextLine]]
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_PROCESSOR]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_PROCESSOR] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_VENDORID]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_VENDORID] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_CPUFAMILY]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_CPUFAMILY] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_MODEL]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_MODEL] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_MODELNAME]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_MODELNAME] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_STEPPING]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_STEPPING] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_CPUMHZ]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_CPUMHZ] $value
                        }
                        if {[expr {[jstringfind $key [jstr [::CpuInfo::staticGet_CACHESIZE]] first] >= 0}]} {
                            $cpuHashMap put [::CpuInfo::staticGet_CACHESIZE] $value
                        }
                    }
                    set nextLine [$lineNumberReader readLine]
                }
            }
        } finally {
            if {[expr {$lineNumberReader ne {}}]} {
                $lineNumberReader close
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getProcessor {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_PROCESSOR]]
    }
    

    method getVendorId {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_VENDORID]]
    }
    

    method getCpuFamily {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_CPUFAMILY]]
    }
    

    method getModel {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_MODEL]]
    }
    

    method getModelName {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_MODELNAME]]
    }
    

    method getStepping {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_STEPPING]]
    }
    

    method getCpuSpeed {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_CPUMHZ]]
    }
    

    method getCacheSize {} {
        return [[my jget cpuHashMap] get [::CpuInfo::staticGet_CACHESIZE]]
    }
    
    method compareTo {args} {
        if {[llength $args] == 1 && [joverload $args {CpuInterface}]} {
            lassign $args cpuInterface
        return true
            return
        }
        if {[llength $args] == 1 && [joverload $args {HardwareComponentInterface}]} {
            lassign $args componentInterface
        return true
            return
        }
        return [next {*}$args]
    }
    
    

    method toString {} {
        set commonLabels [::CommonLabels::getInstance]
        set commonSeps [::CommonSeps::getInstance]
        set stringMaker [::StringMaker new]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_PROCESSOR]]] append [$commonLabels jget COLON_SEP]] append [my getProcessor]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_VENDORID]]] append [$commonLabels jget COLON_SEP]] append [my getVendorId]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_CPUFAMILY]]] append [$commonLabels jget COLON_SEP]] append [my getCpuFamily]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_MODEL]]] append [$commonLabels jget COLON_SEP]] append [my getModel]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_MODELNAME]]] append [$commonLabels jget COLON_SEP]] append [my getModelName]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_STEPPING]]] append [$commonLabels jget COLON_SEP]] append [my getStepping]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_CPUMHZ]]] append [$commonLabels jget COLON_SEP]] append [my getCpuSpeed]
        $stringMaker append [$commonSeps jget NEW_LINE]
        [[$stringMaker append [jstr [::CpuInfo::staticGet_CACHESIZE]]] append [$commonLabels jget COLON_SEP]] append [my getCacheSize]
        return [jstr $stringMaker]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.linux.Cpu} ::Cpu {::CpuInterface ::HardwareComponentInterface}

namespace eval ::Cpu {
}


