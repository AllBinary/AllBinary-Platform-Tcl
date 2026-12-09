# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game

if {[info object isa class ::ChallengerInterface]} {
    oo::define ::ChallengerInterface superclass ::JObject
} else {
oo::class create ::ChallengerInterface {
    superclass ::JObject
}
}

oo::define ::ChallengerInterface {
    method initDefaults_ChallengerInterface {} {
    }
    method initFields_ChallengerInterface {} {
        return
    }
    

    method setWinner {isWinner} {
        ::error [jexception AbstractMethodError setWinner]
    }
}
jregisterclass {org.allbinary.game.ChallengerInterface} ::ChallengerInterface

namespace eval ::ChallengerInterface {
}


