if (instance_exists(owner))
{
    x = (owner.bbox_left + owner.bbox_right) / 2;
    y = owner.bbox_top - gap - 28;
    popupText = owner.memoryText;
}