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

if {[info object isa class ::JvmStatistics]} {
    oo::define ::JvmStatistics superclass ::JObject
} else {
oo::class create ::JvmStatistics {
    superclass ::JObject
}
}

oo::define ::JvmStatistics {
    method initDefaults_JvmStatistics {} {
        my variable runtime
        set runtime {}
    }
    method initFields_JvmStatistics {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_JvmStatistics
        next
        my jset runtime [::Runtime::getRuntime]
    }
    

    method getFreeMemoryBytes {} {
        return [[my jget runtime] freeMemory]
    }
    

    method getFreeMemoryKilobytes {} {
        return [jdiv [my getFreeMemoryBytes] 1024]
    }
    

    method getFreeMemoryMegabytes {} {
        return [jdiv [my getFreeMemoryKilobytes] 1024]
    }
    

    method getMaxMemoryBytes {} {
        return [[my jget runtime] maxMemory]
    }
    

    method getMaxMemoryKilobytes {} {
        return [jdiv [my getMaxMemoryBytes] 1024]
    }
    

    method getMaxMemoryMegabytes {} {
        return [jdiv [my getMaxMemoryKilobytes] 1024]
    }
    

    method getTotalMemoryBytes {} {
        return [[my jget runtime] totalMemory]
    }
    

    method getTotalMemoryKilobytes {} {
        return [jdiv [my getTotalMemoryBytes] 1024]
    }
    

    method getTotalMemoryMegabytes {} {
        return [jdiv [my getTotalMemoryKilobytes] 1024]
    }
    

    method getFreeMemoryBytesLong {} {
        return [my getFreeMemoryBytes]
    }
    

    method getFreeMemoryKilobytesLong {} {
        return [my getFreeMemoryKilobytes]
    }
    

    method getFreeMemoryMegabytesLong {} {
        return [my getFreeMemoryMegabytes]
    }
    

    method getMaxMemoryBytesLong {} {
        return [my getMaxMemoryBytes]
    }
    

    method getMaxMemoryKilobytesLong {} {
        return [my getMaxMemoryKilobytes]
    }
    

    method getMaxMemoryMegabytesLong {} {
        return [my getMaxMemoryMegabytes]
    }
    

    method getTotalMemoryBytesLong {} {
        return [my getTotalMemoryBytes]
    }
    

    method getTotalMemoryKilobytesLong {} {
        return [my getTotalMemoryKilobytes]
    }
    

    method getTotalMemoryMegabytesLong {} {
        return [my getTotalMemoryMegabytes]
    }
    

    method getFreeMemoryBytesString {} {
        return [jstr [my getFreeMemoryBytesLong]]
    }
    

    method getFreeMemoryKilobytesString {} {
        return [jstr [my getFreeMemoryKilobytesLong]]
    }
    

    method getFreeMemoryMegabytesString {} {
        return [jstr [my getFreeMemoryMegabytesLong]]
    }
    

    method getMaxMemoryBytesString {} {
        return [jstr [my getMaxMemoryBytesLong]]
    }
    

    method getMaxMemoryKilobytesString {} {
        return [jstr [my getMaxMemoryKilobytesLong]]
    }
    

    method getMaxMemoryMegabytesString {} {
        return [jstr [my getMaxMemoryMegabytesLong]]
    }
    

    method getTotalMemoryBytesString {} {
        return [jstr [my getTotalMemoryBytesLong]]
    }
    

    method getTotalMemoryKilobytesString {} {
        return [jstr [my getTotalMemoryKilobytesLong]]
    }
    

    method getTotalMemoryMegabytesString {} {
        return [jstr [my getTotalMemoryMegabytesLong]]
    }
    

    method getNumberOfThreads {} {
        return [::Thread::activeCount]
    }
    

    method getNumberOfThreadsLong {} {
        return [my getNumberOfThreads]
    }
    

    method getNumberOfThreadsString {} {
        return [jstr [my getNumberOfThreadsLong]]
    }
    

    method collectGarbage {} {
        [my jget runtime] gc
    }
}
jregisterclass {org.allbinary.logic.communication.java.vm.stats.JvmStatistics} ::JvmStatistics

namespace eval ::JvmStatistics {
}


