_memoryValues = ["Graduation from school", "First love", "First job", "Reaching your end goal", "Moving from Home", "Last day of summer", "A painfull goodbye", "First concert", "Overcoming a personal fear", "Getting your first pet", "Reuniting with someone", "Realising you have come far", "Making your family proud", "First heartbreak", "Late night conversations"];
var _valueCount = array_length(_memoryValues);
var _ballCount = instance_number(MemoryBall);

if (_ballCount != _valueCount)
{
    show_debug_message("ERROR: " + string(_ballCount) + " MemoryBalls but " + string(_valueCount) + " values. Counts must match.");
    exit;
}

var _shuffledValues = array_create(_valueCount);

for (var _copyIndex = 0; _copyIndex < _valueCount; _copyIndex++)
{
    _shuffledValues[_copyIndex] = _memoryValues[_copyIndex];
}

for (var _shuffleIndex = _valueCount - 1; _shuffleIndex > 0; _shuffleIndex--)
{
    var _swapIndex = irandom(_shuffleIndex);
    var _temp = _shuffledValues[_shuffleIndex];
    _shuffledValues[_shuffleIndex] = _shuffledValues[_swapIndex];
    _shuffledValues[_swapIndex] = _temp;
}

for (var _ballIndex = 0; _ballIndex < _ballCount; _ballIndex++)
{
    var _ball = instance_find(MemoryBall, _ballIndex);
    _ball.memoryText = _shuffledValues[_ballIndex];
    show_debug_message("Value set: " + _ball.memoryText);
}

show_debug_message("All unique memory values assigned.");