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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapDirectionUtil]} {
    oo::define ::GeographicMapDirectionUtil superclass ::JObject
} else {
oo::class create ::GeographicMapDirectionUtil {
    superclass ::JObject
}
}

oo::define ::GeographicMapDirectionUtil {
    method initDefaults_GeographicMapDirectionUtil {} {
        my variable MESSAGE ERROR EQUAL
        set MESSAGE {}
        set ERROR {}
        set EQUAL {}
    }
    method initFields_GeographicMapDirectionUtil {} {
        my jset MESSAGE "Cell Position should have been cached!!!"
        my jset ERROR "Error: "
        my jset EQUAL " == "
        return
    }
    
    
    constructor {} {
        my initDefaults_GeographicMapDirectionUtil
        next
        my initFields_GeographicMapDirectionUtil
    }
    

    method getDirectionFromCellPositionToAdjacentCellPosition {fromGeographicMapCellPosition toGeographicMapCellPosition} {
        set fromColumn [$fromGeographicMapCellPosition getColumn]
        set fromRow [$fromGeographicMapCellPosition getRow]
        set goColumn [$toGeographicMapCellPosition getColumn]
        set goRow [$toGeographicMapCellPosition getRow]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {[jint [expr {$fromColumn - 1}]] == $goColumn}]} {
            return [$directionFactory jget LEFT]
        } elseif {[expr {[jint [expr {$fromColumn + 1}]] == $goColumn}]} {
            return [$directionFactory jget RIGHT]
        } elseif {[expr {[jint [expr {$fromRow - 1}]] == $goRow}]} {
            return [$directionFactory jget UP]
        } elseif {[expr {[jint [expr {$fromRow + 1}]] == $goRow}]} {
            return [$directionFactory jget DOWN]
        } elseif {[expr {$fromGeographicMapCellPosition eq $toGeographicMapCellPosition}]} {
            return [$directionFactory jget NO_DIRECTION]
        } elseif {[expr {[expr {$fromRow == $goRow}] && [expr {$fromColumn == $goColumn}]}]} {
            ::error [jexception Exception [my jget MESSAGE]]
        }
        return [$directionFactory jget NOT_BORDERED_WITH]
    }
    

    method getEightDirectionFromCellPositionToAdjacentCellPosition {fromGeographicMapCellPosition toGeographicMapCellPosition} {
        set fromColumn [$fromGeographicMapCellPosition getColumn]
        set fromRow [$fromGeographicMapCellPosition getRow]
        set goColumn [$toGeographicMapCellPosition getColumn]
        set goRow [$toGeographicMapCellPosition getRow]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {$fromRow == $goRow}]} {
            if {[expr {[jint [expr {$fromColumn - 1}]] == $goColumn}]} {
                return [$directionFactory jget LEFT]
            } elseif {[expr {[jint [expr {$fromColumn + 1}]] == $goColumn}]} {
                return [$directionFactory jget RIGHT]
            }
        } elseif {[expr {[jint [expr {$fromRow - 1}]] == $goRow}]} {
            if {[expr {$fromColumn == $goColumn}]} {
                return [$directionFactory jget UP]
            }
            if {[expr {[jint [expr {$fromColumn - 1}]] == $goColumn}]} {
                return [$directionFactory jget UP_LEFT]
            } elseif {[expr {[jint [expr {$fromColumn + 1}]] == $goColumn}]} {
                return [$directionFactory jget UP_RIGHT]
            }
        } elseif {[expr {[jint [expr {$fromRow + 1}]] == $goRow}]} {
            if {[expr {$fromColumn == $goColumn}]} {
                return [$directionFactory jget DOWN]
            }
            if {[expr {[jint [expr {$fromColumn - 1}]] == $goColumn}]} {
                return [$directionFactory jget DOWN_LEFT]
            } elseif {[expr {[jint [expr {$fromColumn + 1}]] == $goColumn}]} {
                return [$directionFactory jget DOWN_RIGHT]
            }
        } elseif {[expr {$fromGeographicMapCellPosition eq $toGeographicMapCellPosition}]} {
            return [$directionFactory jget NO_DIRECTION]
        } elseif {[expr {[expr {$fromRow == $goRow}] && [expr {$fromColumn == $goColumn}]}]} {
            ::error [jexception Exception [my jget MESSAGE]]
        }
        return [$directionFactory jget NOT_BORDERED_WITH]
    }
    

    method getDirectionFromCellPositionToCellPosition {fromGeographicMapCellPosition toGeographicMapCellPosition} {
        set fromColumn [$fromGeographicMapCellPosition getColumn]
        set fromRow [$fromGeographicMapCellPosition getRow]
        set goColumn [$toGeographicMapCellPosition getColumn]
        set goRow [$toGeographicMapCellPosition getRow]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {$fromColumn > $goColumn}]} {
            return [$directionFactory jget LEFT]
        } elseif {[expr {$fromColumn < $goColumn}]} {
            return [$directionFactory jget RIGHT]
        } elseif {[expr {$fromRow > $goRow}]} {
            return [$directionFactory jget UP]
        } elseif {[expr {$fromRow < $goRow}]} {
            return [$directionFactory jget DOWN]
        }
        set stringMaker [::StringMaker new]
        set string [jstr [[[$stringMaker append [::CellPosition::toStringCellPosition $fromGeographicMapCellPosition]] append " == "] append [::CellPosition::toStringCellPosition $toGeographicMapCellPosition]]]
        $stringMaker delete 0 [$stringMaker length]
        ::error [jexception Exception [jstr [[$stringMaker append "Error: "] append $string]]]
    }
    

    method getEightDirectionFromCellPositionToCellPosition {fromGeographicMapCellPosition toGeographicMapCellPosition} {
        set fromColumn [$fromGeographicMapCellPosition getColumn]
        set fromRow [$fromGeographicMapCellPosition getRow]
        set goColumn [$toGeographicMapCellPosition getColumn]
        set goRow [$toGeographicMapCellPosition getRow]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {$fromGeographicMapCellPosition eq $toGeographicMapCellPosition}]} {
            return [$directionFactory jget NO_DIRECTION]
        } elseif {[expr {$fromRow == $goRow}]} {
            if {[expr {$fromColumn > $goColumn}]} {
                return [$directionFactory jget LEFT]
            } elseif {[expr {$fromColumn < $goColumn}]} {
                return [$directionFactory jget RIGHT]
            }
        } elseif {[expr {$fromRow > $goRow}]} {
            if {[expr {$fromColumn > $goColumn}]} {
                return [$directionFactory jget UP_LEFT]
            } elseif {[expr {$fromColumn < $goColumn}]} {
                return [$directionFactory jget UP_RIGHT]
            } elseif {[expr {$fromColumn == $goColumn}]} {
                return [$directionFactory jget UP]
            }
        } elseif {[expr {$fromRow < $goRow}]} {
            if {[expr {$fromColumn > $goColumn}]} {
                return [$directionFactory jget DOWN_LEFT]
            } elseif {[expr {$fromColumn < $goColumn}]} {
                return [$directionFactory jget DOWN_RIGHT]
            } elseif {[expr {$fromColumn == $goColumn}]} {
                return [$directionFactory jget DOWN]
            }
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget ERROR]
        $stringBuffer append [::CellPosition::toStringCellPosition $fromGeographicMapCellPosition]
        $stringBuffer append [my jget EQUAL]
        $stringBuffer append [::CellPosition::toStringCellPosition $toGeographicMapCellPosition]
        ::error [jexception Exception [jstr $stringBuffer]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil} ::GeographicMapDirectionUtil

namespace eval ::GeographicMapDirectionUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeographicMapDirectionUtil new]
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
        return [::GeographicMapDirectionUtil::staticGet_instance]
    }
}


