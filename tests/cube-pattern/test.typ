#import "/src/lib.typ": cube-pattern, cea-blue

#set page(width: auto, height: auto, margin: 10pt)

#assert(cube-pattern(("...",)) == none)
#stack(
  dir: ltr,
  spacing: 12pt,
  cube-pattern(("#",)),
  cube-pattern(("###..", ".####", "..###"), color: cea-blue.dark, size: 12pt),
  cube-pattern((".#", "", "#."), size: 8pt),
)
