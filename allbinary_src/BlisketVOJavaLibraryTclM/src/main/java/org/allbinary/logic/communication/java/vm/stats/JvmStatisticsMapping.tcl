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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JvmStatistics}

if {[info object isa class ::JvmStatisticsMapping]} {
    oo::define ::JvmStatisticsMapping superclass ::JvmStatistics
} else {
oo::class create ::JvmStatisticsMapping {
    superclass ::JvmStatistics
}
}

oo::define ::JvmStatisticsMapping {
    method initDefaults_JvmStatisticsMapping {} {
    }
    method initFields_JvmStatisticsMapping {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::JvmStatisticsData::staticGet_FREE_MEMORY_BYTES] [my getFreeMemoryBytesString]
        $hashMap put [::JvmStatisticsData::staticGet_FREE_MEMORY_KILOBYTES] [my getFreeMemoryKilobytesString]
        $hashMap put [::JvmStatisticsData::staticGet_FREE_MEMORY_MEGABYTES] [my getFreeMemoryMegabytesString]
        $hashMap put [::JvmStatisticsData::staticGet_MAX_MEMORY_BYTES] [my getMaxMemoryBytesString]
        $hashMap put [::JvmStatisticsData::staticGet_MAX_MEMORY_KILOBYTES] [my getMaxMemoryKilobytesString]
        $hashMap put [::JvmStatisticsData::staticGet_MAX_MEMORY_MEGABYTES] [my getMaxMemoryMegabytesString]
        $hashMap put [::JvmStatisticsData::staticGet_NUMBER_OF_THREADS] [my getNumberOfThreadsString]
        $hashMap put [::JvmStatisticsData::staticGet_TOTAL_MEMORY_BYTES] [my getTotalMemoryBytesString]
        $hashMap put [::JvmStatisticsData::staticGet_TOTAL_MEMORY_KILOBYTES] [my getTotalMemoryKilobytesString]
        $hashMap put [::JvmStatisticsData::staticGet_TOTAL_MEMORY_MEGABYTES] [my getTotalMemoryMegabytesString]
        return $hashMap
    }
    

    method getKey {} {
        return [::JvmStatisticsData::staticGet_NAME]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [my getFreeMemoryBytesString]
        $vector add [my getFreeMemoryKilobytesString]
        $vector add [my getFreeMemoryMegabytesString]
        $vector add [my getMaxMemoryBytesString]
        $vector add [my getMaxMemoryKilobytesString]
        $vector add [my getMaxMemoryMegabytesString]
        $vector add [my getNumberOfThreadsString]
        $vector add [my getTotalMemoryBytesString]
        $vector add [my getTotalMemoryKilobytesString]
        $vector add [my getTotalMemoryMegabytesString]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping} ::JvmStatisticsMapping {::TableMappingInterface}

namespace eval ::JvmStatisticsMapping {
}


