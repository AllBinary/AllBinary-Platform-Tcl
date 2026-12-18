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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::CustomItemsTag]} {
    oo::define ::CustomItemsTag superclass ::TableTag
} else {
oo::class create ::CustomItemsTag {
    superclass ::TableTag
}
}

oo::define ::CustomItemsTag {
    method initDefaults_CustomItemsTag {} {
    }
    method initFields_CustomItemsTag {} {
        return
    }
    
    constructor {} {
        next
        my setTagHelperFactory [::CustomItemsHelperFactory new]
        my setTagRequestHelperFactory [::CustomItemsRequestHelperFactory new]
    }
}
jregisterclass {admin.tags.CustomItemsTag} ::CustomItemsTag

namespace eval ::CustomItemsTag {
}


