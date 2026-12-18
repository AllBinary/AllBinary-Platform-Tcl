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
# package org.allbinary.logic.io.file.filter

if {[info object isa class ::BasicFileFilterUtil]} {
    oo::define ::BasicFileFilterUtil superclass ::JObject
} else {
oo::class create ::BasicFileFilterUtil {
    superclass ::JObject
}
}

oo::define ::BasicFileFilterUtil {
    method initDefaults_BasicFileFilterUtil {} {
    }
    method initFields_BasicFileFilterUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.io.file.filter.BasicFileFilterUtil} ::BasicFileFilterUtil

namespace eval ::BasicFileFilterUtil {
    proc getInstance {extension} {
        set vector [::BasicArrayListD new]
        $vector add $extension
        set includeFileExtensionsBooleanFileVisitor [::IncludeFileExtensionsBooleanFileVisitor new $vector]
        return [::VisitorFileFilter new $includeFileExtensionsBooleanFileVisitor]
    }
}


