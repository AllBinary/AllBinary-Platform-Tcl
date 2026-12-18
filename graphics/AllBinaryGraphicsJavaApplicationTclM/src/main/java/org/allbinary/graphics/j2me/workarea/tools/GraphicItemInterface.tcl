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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::GraphicItemInterface]} {
    oo::define ::GraphicItemInterface superclass ::JObject
} else {
oo::class create ::GraphicItemInterface {
    superclass ::JObject
}
}

oo::define ::GraphicItemInterface {
    method initDefaults_GraphicItemInterface {} {
    }
    method initFields_GraphicItemInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method setColor {color} {
        ::error [jexception AbstractMethodError setColor]
    }
    

    method getTreeNode {} {
        ::error [jexception AbstractMethodError getTreeNode]
    }
    

    method getPointsInterface {} {
        ::error [jexception AbstractMethodError getPointsInterface]
    }
    

    method setPointsInterface {points} {
        ::error [jexception AbstractMethodError setPointsInterface]
    }
    

    method isValid {} {
        ::error [jexception AbstractMethodError isValid]
    }
    

    method isActive {} {
        ::error [jexception AbstractMethodError isActive]
    }
    

    method deactivate {} {
        ::error [jexception AbstractMethodError deactivate]
    }
    

    method activate {} {
        ::error [jexception AbstractMethodError activate]
    }
    

    method setFulcrumPoint {point} {
        ::error [jexception AbstractMethodError setFulcrumPoint]
    }
    

    method translate {x y} {
        ::error [jexception AbstractMethodError translate]
    }
    

    method setRotate {theta} {
        ::error [jexception AbstractMethodError setRotate]
    }
    

    method addRotate {theta} {
        ::error [jexception AbstractMethodError addRotate]
    }
    

    method setAngle {angle} {
        ::error [jexception AbstractMethodError setAngle]
    }
    

    method addAngle {angle} {
        ::error [jexception AbstractMethodError addAngle]
    }
    

    method getAngle {} {
        ::error [jexception AbstractMethodError getAngle]
    }
    

    method paint {g canvasAngle dimension x y} {
        ::error [jexception AbstractMethodError paint]
    }
    

    method toDom {canvasDom} {
        ::error [jexception AbstractMethodError toDom]
    }
    

    method removePoint {} {
        ::error [jexception AbstractMethodError removePoint]
    }
    

    method addPoint {point} {
        ::error [jexception AbstractMethodError addPoint]
    }
    

    method mouseClicked {mouseEvent xPixelsPerCell yPixelsPerCell} {
        ::error [jexception AbstractMethodError mouseClicked]
    }
    

    method mouseEntered {mouseEvent} {
        ::error [jexception AbstractMethodError mouseEntered]
    }
    

    method mouseExited {mouseEvent} {
        ::error [jexception AbstractMethodError mouseExited]
    }
    

    method mousePressed {mouseEvent xPixelsPerCell yPixelsPerCell} {
        ::error [jexception AbstractMethodError mousePressed]
    }
    

    method mouseReleased {mouseEvent xPixelsPerCell yPixelsPerCell} {
        ::error [jexception AbstractMethodError mouseReleased]
    }
    

    method mouseDragged {mouseEvent xPixelsPerCell yPixelsPerCell} {
        ::error [jexception AbstractMethodError mouseDragged]
    }
    

    method mouseMoved {mouseEvent xPixelsPerCell yPixelsPerCell} {
        ::error [jexception AbstractMethodError mouseMoved]
    }
    

    method keyPressed {keyEvent} {
        ::error [jexception AbstractMethodError keyPressed]
    }
    

    method keyReleased {keyEvent} {
        ::error [jexception AbstractMethodError keyReleased]
    }
    

    method keyTyped {keyEvent} {
        ::error [jexception AbstractMethodError keyTyped]
    }
    

    method duplicate {} {
        ::error [jexception AbstractMethodError duplicate]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface} ::GraphicItemInterface

namespace eval ::GraphicItemInterface {
}


