# eu-2016-679

Use this package when code states a lawful basis for processing personal data, or the role a party has in that processing, under Regulation (EU) 2016/679, the General Data Protection Regulation. `` EU.`2016/679`.Basis `` is a basis of Article 6(1) and `` EU.`2016/679`.Role `` a role of Article 4; each gives the provision that states it as an `` EU.`2016/679`.Citation ``. The package names these values and nothing more: whether a basis applies to a processing operation is a legal assessment, and it is not made here.

## Laws

- `EU` is the European Union as the publisher of its acts. The regulation is `` EU.`2016/679` ``, its number as the Official Journal writes it. Since 2015 the Union numbers its acts in one series a year whatever their type, so the number alone names the act.
- There are six bases, in the order of Article 6(1): `consent` (a), `contract` (b), `` `legal obligation` `` (c), `` `vital interests` `` (d), `` `public task` `` (e) and `` `legitimate interests` `` (f). `citation` gives each its point, as in `Article 6(1)(a)`.
- There are two roles: `controller`, Article 4(7), and `processor`, Article 4(8). A joint controller (Article 26) is a controller, and a representative, recipient or third party is no role here.
- A basis's or role's stable spelling is its `rawValue`: lower-case words joined by hyphens, as in `legal-obligation`. `init(rawValue:)` reads exactly that spelling back to the same value and refuses any other, letter case included.
- A citation is an article, an optional paragraph and an optional point, numbered or lettered. Article 4's definitions are points of the article itself, so Article 4(7) has no paragraph. `description` writes the short form, `Article 6(1)(a)`, which does not show whether a number in parentheses is a paragraph or a point; compare citations by value, not by text.
- Only this package makes citations: a basis's or role's `citation`. So every citation names a provision the regulation has. Code that needs to cite other provisions asks for them here.
- Swift file names cannot hold a `/`, so files spell `` `2016/679` `` as `2016-679`.
- `EU` is declared here only until swift-eu, which owns it, is published. This package then depends on swift-eu and declares only `` EU.`2016/679` ``.
