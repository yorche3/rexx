/* efficient_sort — suite de prueba (esqueleto)
 *
 * Especificación: 08_Efficient_Sort
 *
 * Este archivo es andamiaje del paso scaffold (paso 4a).
 * Los casos de prueba se añaden en el encargo suite (paso 4c).
 */

aResult = .TestSuite~new(.EfficientSortTest)~execute
aResult~print

::requires "OOREXXUNIT.CLS"
::requires "src/efficient_sort.rexx"

::class EfficientSortTest subclass TestCase

/* Los casos de prueba se añaden en el paso 4c */
