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
# package org.allbinary.content
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::NotificationBuilder}

if {[info object isa class ::NotificationBuilderAPI23]} {
    oo::define ::NotificationBuilderAPI23 superclass ::NotificationBuilder
} else {
oo::class create ::NotificationBuilderAPI23 {
    superclass ::NotificationBuilder
}
}

oo::define ::NotificationBuilderAPI23 {
    method initDefaults_NotificationBuilderAPI23 {} {
    }
    method initFields_NotificationBuilderAPI23 {} {
        return
    }

    constructor {} {
        next
    }
    
    method build {args} {
        if {[llength $args] == 5} {
            lassign $args context command message integer pendingIntent
        set notification [[[[[[[[::Builder new $context] setSmallIcon [junbox $integer intValue]] setTicker $message] setWhen [clock milliseconds]] setContentTitle [$command getLabel]] setContentText $message] setContentIntent $pendingIntent] build]
        return $notification
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.content.NotificationBuilderAPI23} ::NotificationBuilderAPI23

namespace eval ::NotificationBuilderAPI23 {
}


