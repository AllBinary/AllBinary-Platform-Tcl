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
# package org.allbinary.image.gui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageIcon}

if {[info object isa class ::ImageIconUnique]} {
    oo::define ::ImageIconUnique superclass ::ImageIcon
} else {
oo::class create ::ImageIconUnique {
    superclass ::ImageIcon
}
}

oo::define ::ImageIconUnique {
    method initDefaults_ImageIconUnique {} {
        my variable id
        set id 0
    }
    method initFields_ImageIconUnique {} {
        
        return
    }
    
    constructor {bufferedImage index} {
        my initDefaults_ImageIconUnique
        next $bufferedImage
        my setId $index
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method setId {id} {
        my jset id $id
    }
}
jregisterclass {org.allbinary.image.gui.ImageIconUnique} ::ImageIconUnique

namespace eval ::ImageIconUnique {
}


