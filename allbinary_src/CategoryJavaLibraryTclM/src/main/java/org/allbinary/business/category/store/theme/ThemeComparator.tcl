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
# package org.allbinary.business.category.store.theme

if {[info object isa class ::ThemeComparator]} {
    oo::define ::ThemeComparator superclass ::JObject
} else {
oo::class create ::ThemeComparator {
    superclass ::JObject
}
}

oo::define ::ThemeComparator {
    method initDefaults_ThemeComparator {} {
    }
    method initFields_ThemeComparator {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method compare {anyType object2} {
        set string $anyType
        set string2 $object2
        return [jcompareto $string $string2]
    }
}
jregisterclass {org.allbinary.business.category.store.theme.ThemeComparator} ::ThemeComparator {::Comparator}

namespace eval ::ThemeComparator {
}


