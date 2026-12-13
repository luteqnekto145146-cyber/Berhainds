if (!variable_instance_exists(id, "revolver_hit_list") || !is_array(revolver_hit_list)) 
{
    revolver_is_piercing = (random(100) < 45);
    revolver_hit_list = [];
    revolver_max_targets = 3;
}

if (instance_exists(other)) 
{
    if (!array_contains(revolver_hit_list, other.id)) 
    {
        global.deal_damage_to_enemy(other, 35);
        array_push(revolver_hit_list, other.id);

        if (!revolver_is_piercing || array_length(revolver_hit_list) >= revolver_max_targets) 
        {
            instance_destroy();
        }
    }
}
