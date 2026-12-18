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

if {[info object isa class ::NotificationBuilder]} {
    oo::define ::NotificationBuilder superclass ::JObject
} else {
oo::class create ::NotificationBuilder {
    superclass ::JObject
}
}

oo::define ::NotificationBuilder {
    method initDefaults_NotificationBuilder {} {
    }
    method initFields_NotificationBuilder {} {
        return
    }

    constructor {} {
        next
    }
    

    method build {context command message integer pendingIntent} {
        return [::NullParcelable::staticGet_NULL_PARCELABLE]
    }
}
jregisterclass {org.allbinary.content.NotificationBuilder} ::NotificationBuilder

namespace eval ::NotificationBuilder {
    variable NULL_NOTIFICATION_BUILDERValue {}
    variable NULL_NOTIFICATION_BUILDERSet 0
    proc staticGet_NULL_NOTIFICATION_BUILDER {} {
        variable NULL_NOTIFICATION_BUILDERValue
        variable NULL_NOTIFICATION_BUILDERSet
        if {!$NULL_NOTIFICATION_BUILDERSet} {
            set NULL_NOTIFICATION_BUILDERSet 1
            set NULL_NOTIFICATION_BUILDERValue [::NotificationBuilder new]
        }
        return $NULL_NOTIFICATION_BUILDERValue
    }
    proc staticSet_NULL_NOTIFICATION_BUILDER {value} {
        variable NULL_NOTIFICATION_BUILDERValue
        variable NULL_NOTIFICATION_BUILDERSet
        set NULL_NOTIFICATION_BUILDERSet 1
        set NULL_NOTIFICATION_BUILDERValue $value
    }
}


