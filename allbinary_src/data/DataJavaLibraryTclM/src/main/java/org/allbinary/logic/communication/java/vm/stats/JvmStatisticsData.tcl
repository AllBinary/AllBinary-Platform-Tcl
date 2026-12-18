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
# package org.allbinary.logic.communication.java.vm.stats

if {[info object isa class ::JvmStatisticsData]} {
    oo::define ::JvmStatisticsData superclass ::JObject
} else {
oo::class create ::JvmStatisticsData {
    superclass ::JObject
}
}

oo::define ::JvmStatisticsData {
    method initDefaults_JvmStatisticsData {} {
    }
    method initFields_JvmStatisticsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData} ::JvmStatisticsData

namespace eval ::JvmStatisticsData {
    variable JVM_STATISTICSValue {}
    variable JVM_STATISTICSSet 0
    proc staticGet_JVM_STATISTICS {} {
        variable JVM_STATISTICSValue
        variable JVM_STATISTICSSet
        if {!$JVM_STATISTICSSet} {
            set JVM_STATISTICSSet 1
            set JVM_STATISTICSValue "JVM_STATISTICS_"
        }
        return $JVM_STATISTICSValue
    }
    proc staticSet_JVM_STATISTICS {value} {
        variable JVM_STATISTICSValue
        variable JVM_STATISTICSSet
        set JVM_STATISTICSSet 1
        set JVM_STATISTICSValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "NAME"]
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable TOTAL_MEMORY_BYTESValue {}
    variable TOTAL_MEMORY_BYTESSet 0
    proc staticGet_TOTAL_MEMORY_BYTES {} {
        variable TOTAL_MEMORY_BYTESValue
        variable TOTAL_MEMORY_BYTESSet
        if {!$TOTAL_MEMORY_BYTESSet} {
            set TOTAL_MEMORY_BYTESSet 1
            set TOTAL_MEMORY_BYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "TOTAL_MEMORY_BYTES"]
        }
        return $TOTAL_MEMORY_BYTESValue
    }
    proc staticSet_TOTAL_MEMORY_BYTES {value} {
        variable TOTAL_MEMORY_BYTESValue
        variable TOTAL_MEMORY_BYTESSet
        set TOTAL_MEMORY_BYTESSet 1
        set TOTAL_MEMORY_BYTESValue $value
    }
    variable TOTAL_MEMORY_KILOBYTESValue {}
    variable TOTAL_MEMORY_KILOBYTESSet 0
    proc staticGet_TOTAL_MEMORY_KILOBYTES {} {
        variable TOTAL_MEMORY_KILOBYTESValue
        variable TOTAL_MEMORY_KILOBYTESSet
        if {!$TOTAL_MEMORY_KILOBYTESSet} {
            set TOTAL_MEMORY_KILOBYTESSet 1
            set TOTAL_MEMORY_KILOBYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "TOTAL_MEMORY_KILOBYTES"]
        }
        return $TOTAL_MEMORY_KILOBYTESValue
    }
    proc staticSet_TOTAL_MEMORY_KILOBYTES {value} {
        variable TOTAL_MEMORY_KILOBYTESValue
        variable TOTAL_MEMORY_KILOBYTESSet
        set TOTAL_MEMORY_KILOBYTESSet 1
        set TOTAL_MEMORY_KILOBYTESValue $value
    }
    variable TOTAL_MEMORY_MEGABYTESValue {}
    variable TOTAL_MEMORY_MEGABYTESSet 0
    proc staticGet_TOTAL_MEMORY_MEGABYTES {} {
        variable TOTAL_MEMORY_MEGABYTESValue
        variable TOTAL_MEMORY_MEGABYTESSet
        if {!$TOTAL_MEMORY_MEGABYTESSet} {
            set TOTAL_MEMORY_MEGABYTESSet 1
            set TOTAL_MEMORY_MEGABYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "TOTAL_MEMORY_MEGABYTES"]
        }
        return $TOTAL_MEMORY_MEGABYTESValue
    }
    proc staticSet_TOTAL_MEMORY_MEGABYTES {value} {
        variable TOTAL_MEMORY_MEGABYTESValue
        variable TOTAL_MEMORY_MEGABYTESSet
        set TOTAL_MEMORY_MEGABYTESSet 1
        set TOTAL_MEMORY_MEGABYTESValue $value
    }
    variable FREE_MEMORY_BYTESValue {}
    variable FREE_MEMORY_BYTESSet 0
    proc staticGet_FREE_MEMORY_BYTES {} {
        variable FREE_MEMORY_BYTESValue
        variable FREE_MEMORY_BYTESSet
        if {!$FREE_MEMORY_BYTESSet} {
            set FREE_MEMORY_BYTESSet 1
            set FREE_MEMORY_BYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "FREE_MEMORY_BYTES"]
        }
        return $FREE_MEMORY_BYTESValue
    }
    proc staticSet_FREE_MEMORY_BYTES {value} {
        variable FREE_MEMORY_BYTESValue
        variable FREE_MEMORY_BYTESSet
        set FREE_MEMORY_BYTESSet 1
        set FREE_MEMORY_BYTESValue $value
    }
    variable FREE_MEMORY_KILOBYTESValue {}
    variable FREE_MEMORY_KILOBYTESSet 0
    proc staticGet_FREE_MEMORY_KILOBYTES {} {
        variable FREE_MEMORY_KILOBYTESValue
        variable FREE_MEMORY_KILOBYTESSet
        if {!$FREE_MEMORY_KILOBYTESSet} {
            set FREE_MEMORY_KILOBYTESSet 1
            set FREE_MEMORY_KILOBYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "FREE_MEMORY_KILOBYTES"]
        }
        return $FREE_MEMORY_KILOBYTESValue
    }
    proc staticSet_FREE_MEMORY_KILOBYTES {value} {
        variable FREE_MEMORY_KILOBYTESValue
        variable FREE_MEMORY_KILOBYTESSet
        set FREE_MEMORY_KILOBYTESSet 1
        set FREE_MEMORY_KILOBYTESValue $value
    }
    variable FREE_MEMORY_MEGABYTESValue {}
    variable FREE_MEMORY_MEGABYTESSet 0
    proc staticGet_FREE_MEMORY_MEGABYTES {} {
        variable FREE_MEMORY_MEGABYTESValue
        variable FREE_MEMORY_MEGABYTESSet
        if {!$FREE_MEMORY_MEGABYTESSet} {
            set FREE_MEMORY_MEGABYTESSet 1
            set FREE_MEMORY_MEGABYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "FREE_MEMORY_MEGABYTES"]
        }
        return $FREE_MEMORY_MEGABYTESValue
    }
    proc staticSet_FREE_MEMORY_MEGABYTES {value} {
        variable FREE_MEMORY_MEGABYTESValue
        variable FREE_MEMORY_MEGABYTESSet
        set FREE_MEMORY_MEGABYTESSet 1
        set FREE_MEMORY_MEGABYTESValue $value
    }
    variable MAX_MEMORY_BYTESValue {}
    variable MAX_MEMORY_BYTESSet 0
    proc staticGet_MAX_MEMORY_BYTES {} {
        variable MAX_MEMORY_BYTESValue
        variable MAX_MEMORY_BYTESSet
        if {!$MAX_MEMORY_BYTESSet} {
            set MAX_MEMORY_BYTESSet 1
            set MAX_MEMORY_BYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "MAX_MEMORY_BYTES"]
        }
        return $MAX_MEMORY_BYTESValue
    }
    proc staticSet_MAX_MEMORY_BYTES {value} {
        variable MAX_MEMORY_BYTESValue
        variable MAX_MEMORY_BYTESSet
        set MAX_MEMORY_BYTESSet 1
        set MAX_MEMORY_BYTESValue $value
    }
    variable MAX_MEMORY_KILOBYTESValue {}
    variable MAX_MEMORY_KILOBYTESSet 0
    proc staticGet_MAX_MEMORY_KILOBYTES {} {
        variable MAX_MEMORY_KILOBYTESValue
        variable MAX_MEMORY_KILOBYTESSet
        if {!$MAX_MEMORY_KILOBYTESSet} {
            set MAX_MEMORY_KILOBYTESSet 1
            set MAX_MEMORY_KILOBYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "MAX_MEMORY_KILOBYTES"]
        }
        return $MAX_MEMORY_KILOBYTESValue
    }
    proc staticSet_MAX_MEMORY_KILOBYTES {value} {
        variable MAX_MEMORY_KILOBYTESValue
        variable MAX_MEMORY_KILOBYTESSet
        set MAX_MEMORY_KILOBYTESSet 1
        set MAX_MEMORY_KILOBYTESValue $value
    }
    variable MAX_MEMORY_MEGABYTESValue {}
    variable MAX_MEMORY_MEGABYTESSet 0
    proc staticGet_MAX_MEMORY_MEGABYTES {} {
        variable MAX_MEMORY_MEGABYTESValue
        variable MAX_MEMORY_MEGABYTESSet
        if {!$MAX_MEMORY_MEGABYTESSet} {
            set MAX_MEMORY_MEGABYTESSet 1
            set MAX_MEMORY_MEGABYTESValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "MAX_MEMORY_MEGABYTES"]
        }
        return $MAX_MEMORY_MEGABYTESValue
    }
    proc staticSet_MAX_MEMORY_MEGABYTES {value} {
        variable MAX_MEMORY_MEGABYTESValue
        variable MAX_MEMORY_MEGABYTESSet
        set MAX_MEMORY_MEGABYTESSet 1
        set MAX_MEMORY_MEGABYTESValue $value
    }
    variable NUMBER_OF_THREADSValue {}
    variable NUMBER_OF_THREADSSet 0
    proc staticGet_NUMBER_OF_THREADS {} {
        variable NUMBER_OF_THREADSValue
        variable NUMBER_OF_THREADSSet
        if {!$NUMBER_OF_THREADSSet} {
            set NUMBER_OF_THREADSSet 1
            set NUMBER_OF_THREADSValue [string cat [::JvmStatisticsData::staticGet_JVM_STATISTICS] "NUMBER_OF_THREADS"]
        }
        return $NUMBER_OF_THREADSValue
    }
    proc staticSet_NUMBER_OF_THREADS {value} {
        variable NUMBER_OF_THREADSValue
        variable NUMBER_OF_THREADSSet
        set NUMBER_OF_THREADSSet 1
        set NUMBER_OF_THREADSValue $value
    }
}


