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
# package org.allbinary.media.image

if {[info object isa class ::ImageUnifierProperties]} {
    oo::define ::ImageUnifierProperties superclass ::JObject
} else {
oo::class create ::ImageUnifierProperties {
    superclass ::JObject
}
}

oo::define ::ImageUnifierProperties {
    method initDefaults_ImageUnifierProperties {} {
        my variable rows columns imageUnifierCell
        set rows {}
        set columns {}
        set imageUnifierCell {}
    }
    method initFields_ImageUnifierProperties {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ImageUnifierProperties
        next
    }
    

    method getWidth {} {
        return [jint [expr {[junbox [my getColumns] intValue] * [junbox [[my getImageUnifierCell] getWidth] intValue]}]]
    }
    

    method getHeight {} {
        return [jint [expr {[junbox [my getRows] intValue] * [junbox [[my getImageUnifierCell] getHeight] intValue]}]]
    }
    

    method getRows {} {
        return [my jget rows]
    }
    

    method setRows {rows} {
        my jset rows $rows
    }
    

    method getColumns {} {
        return [my jget columns]
    }
    

    method setColumns {columns} {
        my jset columns $columns
    }
    

    method getImageUnifierCell {} {
        return [my jget imageUnifierCell]
    }
    

    method setImageUnifierCell {imageUnifierCell} {
        my jset imageUnifierCell $imageUnifierCell
    }
}
jregisterclass {org.allbinary.media.image.ImageUnifierProperties} ::ImageUnifierProperties

namespace eval ::ImageUnifierProperties {
}


