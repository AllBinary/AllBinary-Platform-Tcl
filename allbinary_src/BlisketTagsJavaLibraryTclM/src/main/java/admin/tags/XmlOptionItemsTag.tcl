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

if {[info object isa class ::XmlOptionItemsTag]} {
    oo::define ::XmlOptionItemsTag superclass ::TableTag
} else {
oo::class create ::XmlOptionItemsTag {
    superclass ::TableTag
}
}

oo::define ::XmlOptionItemsTag {
    method initDefaults_XmlOptionItemsTag {} {
    }
    method initFields_XmlOptionItemsTag {} {
        return
    }
    
    constructor {} {
        next
        my setTagHelperFactory [::XmlOptionItemsHelperFactory new]
        my setTagRequestHelperFactory [::XmlOptionItemsRequestHelperFactory new]
    }
}
jregisterclass {admin.tags.XmlOptionItemsTag} ::XmlOptionItemsTag

namespace eval ::XmlOptionItemsTag {
}


