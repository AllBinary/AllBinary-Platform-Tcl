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

if {[info object isa class ::ItemFactoryUnused]} {
    oo::define ::ItemFactoryUnused superclass ::JObject
} else {
oo::class create ::ItemFactoryUnused {
    superclass ::JObject
}
}

oo::define ::ItemFactoryUnused {
    method initDefaults_ItemFactoryUnused {} {
    }
    method initFields_ItemFactoryUnused {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.ItemFactoryUnused} ::ItemFactoryUnused

namespace eval ::ItemFactoryUnused {
    proc getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {HashMap}]} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {HttpServletRequest}]} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {1 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {hashMap} {
        return [::Item new $hashMap]
    }
    proc getInstance_overload1 {request} {
        return [::Item new [[::RequestParams new $request] toHashMap]]
    }
}


