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
# package org.allbinary.business.user.commerce.inventory.item

if {[info object isa class ::ItemInfo]} {
    oo::define ::ItemInfo superclass ::JObject
} else {
oo::class create ::ItemInfo {
    superclass ::JObject
}
}

oo::define ::ItemInfo {
    method initDefaults_ItemInfo {} {
        my variable type view data creationDate lastModified
        set type {}
        set view {}
        set data {}
        set creationDate {}
        set lastModified {}
    }
    method initFields_ItemInfo {} {
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ItemInfo
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.ItemInfo} ::ItemInfo

namespace eval ::ItemInfo {
}


