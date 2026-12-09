# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package min3d.core

if {[info object isa class ::Renderer]} {
    oo::define ::Renderer superclass ::JObject
} else {
oo::class create ::Renderer {
    superclass ::JObject
}
}

oo::define ::Renderer {
    method initDefaults_Renderer {} {
    }
    method initFields_Renderer {} {
        return
    }
    

    method onSurfaceCreated {gl config} {
        ::error [jexception AbstractMethodError onSurfaceCreated]
    }
    

    method onSurfaceChanged {gl width height} {
        ::error [jexception AbstractMethodError onSurfaceChanged]
    }
    

    method onDrawFrame {gl} {
        ::error [jexception AbstractMethodError onDrawFrame]
    }
}
jregisterclass {min3d.core.Renderer} ::Renderer

namespace eval ::Renderer {
}


