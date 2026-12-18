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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JvmStatisticsMapping}

if {[info object isa class ::JvmStatisticsView]} {
    oo::define ::JvmStatisticsView superclass ::JvmStatisticsMapping
} else {
oo::class create ::JvmStatisticsView {
    superclass ::JvmStatisticsMapping
}
}

oo::define ::JvmStatisticsView {
    method initDefaults_JvmStatisticsView {} {
    }
    method initFields_JvmStatisticsView {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [::JvmStatisticsData::staticGet_NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView} ::JvmStatisticsView {::DomNodeInterface}

namespace eval ::JvmStatisticsView {
}


