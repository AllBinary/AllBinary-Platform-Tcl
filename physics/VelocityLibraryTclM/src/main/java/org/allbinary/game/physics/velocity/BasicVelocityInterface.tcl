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
# package org.allbinary.game.physics.velocity

if {[info object isa class ::BasicVelocityInterface]} {
    oo::define ::BasicVelocityInterface superclass ::JObject
} else {
oo::class create ::BasicVelocityInterface {
    superclass ::JObject
}
}

oo::define ::BasicVelocityInterface {
    method initDefaults_BasicVelocityInterface {} {
    }
    method initFields_BasicVelocityInterface {} {
        return
    }
    

    method getVelocityXBasicDecimalP {} {
        ::error [jexception AbstractMethodError getVelocityXBasicDecimalP]
    }
    

    method getVelocityYBasicDecimalP {} {
        ::error [jexception AbstractMethodError getVelocityYBasicDecimalP]
    }
    

    method zero {} {
        ::error [jexception AbstractMethodError zero]
    }
    

    method setVelocityWithBigDecimalAndDirection {magnitudeBasicDecimal direction otherDirection} {
        ::error [jexception AbstractMethodError setVelocityWithBigDecimalAndDirection]
    }
    

    method addVelocityWithBigDecimalAndDirection {magnitudeBasicDecimal direction otherDirection} {
        ::error [jexception AbstractMethodError addVelocityWithBigDecimalAndDirection]
    }
    

    method setVelocityWithDirection {magnitude direction otherDirection} {
        ::error [jexception AbstractMethodError setVelocityWithDirection]
    }
    

    method addVelocityWithDirection {magnitude direction otherDirection} {
        ::error [jexception AbstractMethodError addVelocityWithDirection]
    }
    

    method setVelocityWithBigDecimal {magnitudeBasicDecimal angle otherAngle} {
        ::error [jexception AbstractMethodError setVelocityWithBigDecimal]
    }
    

    method addVelocityWithBigDecimal {magnitudeBasicDecimal angle otherAngle} {
        ::error [jexception AbstractMethodError addVelocityWithBigDecimal]
    }
    

    method setVelocity {magnitude angle otherAngle} {
        ::error [jexception AbstractMethodError setVelocity]
    }
    

    method addVelocity {magnitude angle otherAngle} {
        ::error [jexception AbstractMethodError addVelocity]
    }
    

    method addVelocityi {magnitude angle otherAngle} {
        ::error [jexception AbstractMethodError addVelocityi]
    }
}
jregisterclass {org.allbinary.game.physics.velocity.BasicVelocityInterface} ::BasicVelocityInterface

namespace eval ::BasicVelocityInterface {
}


