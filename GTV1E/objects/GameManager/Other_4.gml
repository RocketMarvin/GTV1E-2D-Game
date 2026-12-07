_memoryValues = ["Graduation from school", "First love", "First job", "Reaching your end goal", "Moving from Home", "Last day of summer", "A painfull goodbye", "First concert", "Overcoming a personal fear", "Getting your first pet", "Reuniting with someone special", "Realising you have come far", "Falling asleep in the car as a kid", "First heartbreak", "Late night conversations"];

_memoryObjects = [];
var _count = instance_number(MemoryBall);

for (var i = 0; i < _count; i++)
{
	_memoryObjects[i] = instance_find(MemoryBall, i);
	
    var _randomIndex = irandom(array_length(_memoryValues) - 1);

    _memoryObjects[i].memoryText = _memoryValues[_randomIndex];
}

var _memory = _memoryObjects[0];