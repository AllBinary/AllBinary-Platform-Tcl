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

if {[info object isa class ::CpuInfo]} {
    oo::define ::CpuInfo superclass ::JObject
} else {
oo::class create ::CpuInfo {
    superclass ::JObject
}
}

oo::define ::CpuInfo {
    method initDefaults_CpuInfo {} {
        my variable name
        set name {}
    }
    method initFields_CpuInfo {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_CpuInfo
        next
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.linux.CpuInfo} ::CpuInfo

namespace eval ::CpuInfo {
    variable PROCESSORValue {}
    variable PROCESSORSet 0
    proc staticGet_PROCESSOR {} {
        variable PROCESSORValue
        variable PROCESSORSet
        if {!$PROCESSORSet} {
            set PROCESSORSet 1
            set PROCESSORValue [::CpuInfo new "processor"]
        }
        return $PROCESSORValue
    }
    proc staticSet_PROCESSOR {value} {
        variable PROCESSORValue
        variable PROCESSORSet
        set PROCESSORSet 1
        set PROCESSORValue $value
    }
    variable VENDORIDValue {}
    variable VENDORIDSet 0
    proc staticGet_VENDORID {} {
        variable VENDORIDValue
        variable VENDORIDSet
        if {!$VENDORIDSet} {
            set VENDORIDSet 1
            set VENDORIDValue [::CpuInfo new "vendor_id"]
        }
        return $VENDORIDValue
    }
    proc staticSet_VENDORID {value} {
        variable VENDORIDValue
        variable VENDORIDSet
        set VENDORIDSet 1
        set VENDORIDValue $value
    }
    variable CPUFAMILYValue {}
    variable CPUFAMILYSet 0
    proc staticGet_CPUFAMILY {} {
        variable CPUFAMILYValue
        variable CPUFAMILYSet
        if {!$CPUFAMILYSet} {
            set CPUFAMILYSet 1
            set CPUFAMILYValue [::CpuInfo new "cpu family"]
        }
        return $CPUFAMILYValue
    }
    proc staticSet_CPUFAMILY {value} {
        variable CPUFAMILYValue
        variable CPUFAMILYSet
        set CPUFAMILYSet 1
        set CPUFAMILYValue $value
    }
    variable MODELValue {}
    variable MODELSet 0
    proc staticGet_MODEL {} {
        variable MODELValue
        variable MODELSet
        if {!$MODELSet} {
            set MODELSet 1
            set MODELValue [::CpuInfo new "model"]
        }
        return $MODELValue
    }
    proc staticSet_MODEL {value} {
        variable MODELValue
        variable MODELSet
        set MODELSet 1
        set MODELValue $value
    }
    variable MODELNAMEValue {}
    variable MODELNAMESet 0
    proc staticGet_MODELNAME {} {
        variable MODELNAMEValue
        variable MODELNAMESet
        if {!$MODELNAMESet} {
            set MODELNAMESet 1
            set MODELNAMEValue [::CpuInfo new "model name"]
        }
        return $MODELNAMEValue
    }
    proc staticSet_MODELNAME {value} {
        variable MODELNAMEValue
        variable MODELNAMESet
        set MODELNAMESet 1
        set MODELNAMEValue $value
    }
    variable STEPPINGValue {}
    variable STEPPINGSet 0
    proc staticGet_STEPPING {} {
        variable STEPPINGValue
        variable STEPPINGSet
        if {!$STEPPINGSet} {
            set STEPPINGSet 1
            set STEPPINGValue [::CpuInfo new "stepping"]
        }
        return $STEPPINGValue
    }
    proc staticSet_STEPPING {value} {
        variable STEPPINGValue
        variable STEPPINGSet
        set STEPPINGSet 1
        set STEPPINGValue $value
    }
    variable CPUMHZValue {}
    variable CPUMHZSet 0
    proc staticGet_CPUMHZ {} {
        variable CPUMHZValue
        variable CPUMHZSet
        if {!$CPUMHZSet} {
            set CPUMHZSet 1
            set CPUMHZValue [::CpuInfo new "cpu MHz"]
        }
        return $CPUMHZValue
    }
    proc staticSet_CPUMHZ {value} {
        variable CPUMHZValue
        variable CPUMHZSet
        set CPUMHZSet 1
        set CPUMHZValue $value
    }
    variable CACHESIZEValue {}
    variable CACHESIZESet 0
    proc staticGet_CACHESIZE {} {
        variable CACHESIZEValue
        variable CACHESIZESet
        if {!$CACHESIZESet} {
            set CACHESIZESet 1
            set CACHESIZEValue [::CpuInfo new "cache size"]
        }
        return $CACHESIZEValue
    }
    proc staticSet_CACHESIZE {value} {
        variable CACHESIZEValue
        variable CACHESIZESet
        set CACHESIZESet 1
        set CACHESIZEValue $value
    }
    variable FDIVBUGValue {}
    variable FDIVBUGSet 0
    proc staticGet_FDIVBUG {} {
        variable FDIVBUGValue
        variable FDIVBUGSet
        if {!$FDIVBUGSet} {
            set FDIVBUGSet 1
            set FDIVBUGValue [::CpuInfo new "fdiv_bug"]
        }
        return $FDIVBUGValue
    }
    proc staticSet_FDIVBUG {value} {
        variable FDIVBUGValue
        variable FDIVBUGSet
        set FDIVBUGSet 1
        set FDIVBUGValue $value
    }
    variable HLTBUGValue {}
    variable HLTBUGSet 0
    proc staticGet_HLTBUG {} {
        variable HLTBUGValue
        variable HLTBUGSet
        if {!$HLTBUGSet} {
            set HLTBUGSet 1
            set HLTBUGValue [::CpuInfo new "hlt_bug"]
        }
        return $HLTBUGValue
    }
    proc staticSet_HLTBUG {value} {
        variable HLTBUGValue
        variable HLTBUGSet
        set HLTBUGSet 1
        set HLTBUGValue $value
    }
    variable F00FBUGValue {}
    variable F00FBUGSet 0
    proc staticGet_F00FBUG {} {
        variable F00FBUGValue
        variable F00FBUGSet
        if {!$F00FBUGSet} {
            set F00FBUGSet 1
            set F00FBUGValue [::CpuInfo new "f00f_bug"]
        }
        return $F00FBUGValue
    }
    proc staticSet_F00FBUG {value} {
        variable F00FBUGValue
        variable F00FBUGSet
        set F00FBUGSet 1
        set F00FBUGValue $value
    }
    variable COMABUGValue {}
    variable COMABUGSet 0
    proc staticGet_COMABUG {} {
        variable COMABUGValue
        variable COMABUGSet
        if {!$COMABUGSet} {
            set COMABUGSet 1
            set COMABUGValue [::CpuInfo new "coma_bug"]
        }
        return $COMABUGValue
    }
    proc staticSet_COMABUG {value} {
        variable COMABUGValue
        variable COMABUGSet
        set COMABUGSet 1
        set COMABUGValue $value
    }
    variable FPUValue {}
    variable FPUSet 0
    proc staticGet_FPU {} {
        variable FPUValue
        variable FPUSet
        if {!$FPUSet} {
            set FPUSet 1
            set FPUValue [::CpuInfo new "fpu"]
        }
        return $FPUValue
    }
    proc staticSet_FPU {value} {
        variable FPUValue
        variable FPUSet
        set FPUSet 1
        set FPUValue $value
    }
    variable FPUEXCEPTIONValue {}
    variable FPUEXCEPTIONSet 0
    proc staticGet_FPUEXCEPTION {} {
        variable FPUEXCEPTIONValue
        variable FPUEXCEPTIONSet
        if {!$FPUEXCEPTIONSet} {
            set FPUEXCEPTIONSet 1
            set FPUEXCEPTIONValue [::CpuInfo new "fpu_exception"]
        }
        return $FPUEXCEPTIONValue
    }
    proc staticSet_FPUEXCEPTION {value} {
        variable FPUEXCEPTIONValue
        variable FPUEXCEPTIONSet
        set FPUEXCEPTIONSet 1
        set FPUEXCEPTIONValue $value
    }
    variable CPUIDLEVELValue {}
    variable CPUIDLEVELSet 0
    proc staticGet_CPUIDLEVEL {} {
        variable CPUIDLEVELValue
        variable CPUIDLEVELSet
        if {!$CPUIDLEVELSet} {
            set CPUIDLEVELSet 1
            set CPUIDLEVELValue [::CpuInfo new "cache size"]
        }
        return $CPUIDLEVELValue
    }
    proc staticSet_CPUIDLEVEL {value} {
        variable CPUIDLEVELValue
        variable CPUIDLEVELSet
        set CPUIDLEVELSet 1
        set CPUIDLEVELValue $value
    }
    variable WPValue {}
    variable WPSet 0
    proc staticGet_WP {} {
        variable WPValue
        variable WPSet
        if {!$WPSet} {
            set WPSet 1
            set WPValue [::CpuInfo new "yes"]
        }
        return $WPValue
    }
    proc staticSet_WP {value} {
        variable WPValue
        variable WPSet
        set WPSet 1
        set WPValue $value
    }
    variable FLAGSValue {}
    variable FLAGSSet 0
    proc staticGet_FLAGS {} {
        variable FLAGSValue
        variable FLAGSSet
        if {!$FLAGSSet} {
            set FLAGSSet 1
            set FLAGSValue [::CpuInfo new "flags"]
        }
        return $FLAGSValue
    }
    proc staticSet_FLAGS {value} {
        variable FLAGSValue
        variable FLAGSSet
        set FLAGSSet 1
        set FLAGSValue $value
    }
    variable BOGOMIPSValue {}
    variable BOGOMIPSSet 0
    proc staticGet_BOGOMIPS {} {
        variable BOGOMIPSValue
        variable BOGOMIPSSet
        if {!$BOGOMIPSSet} {
            set BOGOMIPSSet 1
            set BOGOMIPSValue [::CpuInfo new "bogomips"]
        }
        return $BOGOMIPSValue
    }
    proc staticSet_BOGOMIPS {value} {
        variable BOGOMIPSValue
        variable BOGOMIPSSet
        set BOGOMIPSSet 1
        set BOGOMIPSValue $value
    }
}


