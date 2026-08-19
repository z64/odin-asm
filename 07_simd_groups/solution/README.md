# Lesson 07 Solution

Each tied result starts as the input vector. `mulps` handles four `f32` lanes;
`mulpd` handles two `f64` lanes. The `scale` group selects by type.
