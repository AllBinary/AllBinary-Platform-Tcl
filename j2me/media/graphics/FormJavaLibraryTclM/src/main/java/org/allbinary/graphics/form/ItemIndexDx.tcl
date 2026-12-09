# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.form

if {[info object isa class ::ItemIndexDx]} {
    oo::define ::ItemIndexDx superclass ::JObject
} else {
oo::class create ::ItemIndexDx {
    superclass ::JObject
}
}

oo::define ::ItemIndexDx {
    method initDefaults_ItemIndexDx {} {
    }
    method initFields_ItemIndexDx {} {
        return
    }

    constructor {} {
        my initDefaults_ItemIndexDx
        next
        my initFields_ItemIndexDx
    }
    
    

    method getDx {index item dx dy} {
        return 0
    }
}
jregisterclass {org.allbinary.graphics.form.ItemIndexDx} ::ItemIndexDx

namespace eval ::ItemIndexDx {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ItemIndexDx new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ItemIndexDx::staticGet_instance]
    }
}


