var _hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord("S")) - keyboard_check(ord("W"));

move_and_collide(_hor * move_speed, _ver * move_speed, tilemap, undefined, undefined, undefined, move_speed, move_speed);

if (_hor != 0 or _ver != 0) 
{
	if (_ver > 0 && (_hor == 0) )sprite_index = player_down; 
    else if (_ver < 0 && _hor < 0) sprite_index = player_upL;    
    else if (_ver < 0 && _hor > 0) sprite_index = player_upR;
    else if (_ver > 0 && _hor < 0) sprite_index = player_downL;
    else if (_ver > 0 && _hor > 0) sprite_index = player_downR;            
    else if (_ver < 0) sprite_index = player_up;
    else if (_hor > 0) sprite_index = player_right;
    else if (_hor < 0) sprite_index = player_left;
    
    facing = point_direction(0,0, _hor, _ver);   
} 
else 
{
	if (sprite_index == player_right) sprite_index = player_front;
    else if (sprite_index == player_left) sprite_index = player_front;     
    else if (sprite_index == player_up) sprite_index = player_front;
    else if (sprite_index == player_down) sprite_index = player_front;
}

/*if (keyboard_check_pressed(ord("")))
{
    var _inst = instance_create_depth(x,y,depth, obj_attack);
    _inst.image_angle = facing;
    _inst.damage *= damage;
}    
 */
