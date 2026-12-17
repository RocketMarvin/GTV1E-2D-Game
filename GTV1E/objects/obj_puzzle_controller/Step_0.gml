if (!puzzle_solved)
{
    if (obj_cube.shadow_sprites[obj_cube.rotation] == shadowdiamond &&
        obj_cylinder.shadow_sprites[obj_cylinder.rotation] == rectangle_shadowEW &&
        obj_prism.shadow_sprites[obj_prism.rotation] == shadowcube)
    {
        puzzle_solved = true;
        show_message("The ancient key has been formed!");
    }
}