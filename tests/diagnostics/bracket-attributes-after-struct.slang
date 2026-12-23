//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// A struct declaration does not take bracketed attributes after the
// 'struct' keyword; they belong in the modifier list before it.

struct [raypayload] MisplacedRayPayload
/*CHECK:
       ^ bracketed attributes after 'struct'
       ^ bracketed attributes are not allowed after the 'struct' keyword; they must be placed before it
*/
{
    float4 color : read(caller, anyhit) : write(caller);
};

[raypayload] struct ValidRayPayload
{
    float4 color : read(caller, anyhit) : write(caller);
};

[shader("raygeneration")]
void main()
{
    ValidRayPayload payload;
}
