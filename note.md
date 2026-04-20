# Bases :
- Float et double (type primitifs) = utilise binaire pour stocker 
- BigDecimal = pour calcul aveec precision car il ne stocke pas en format binaire, permet de faire des calculs précis (addition, multiplication…)
- int (type prmimitif) = ne peut pas etre nul
- integer = peut etre nnul

# Type :
- Long = convention, id retourne bigint pour eviter les mismatch
- Integer → limité
- Long → scalable
- JPA + DB → préfère Long

# JSON :
| Annotation              | Rôle                  |
| ----------------------- | --------------------- |
| `@JsonManagedReference` | côté parent (affiché) |
| `@JsonBackReference`    | côté enfant (caché)   |

