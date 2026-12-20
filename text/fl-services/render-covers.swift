import AppKit
let specs = [
 ("01-react-nextjs-bug-fix","Исправление","ошибки","React / Next.js","01","ДОРАБОТКА ИНТЕРФЕЙСА",0x244739,0xD4E7CA),
 ("02-figma-to-nextjs","Вёрстка","по Figma","React / Next.js","02","АДАПТИВНАЯ ВЁРСТКА",0x353870,0xDDDFFD),
 ("03-wordpress-landing-page","Лендинг","на WordPress","Редактируемые блоки","03","РАЗРАБОТКА САЙТА",0x753E2A,0xF4D4BA),
 ("04-rest-api-integration","Подключение","REST API","React / Next.js","04","ИНТЕГРАЦИЯ ДАННЫХ",0x224F63,0xCDE7EE)
]
func color(_ n: Int) -> NSColor {
  return NSColor(srgbRed:CGFloat(n >> 16 & 255)/255,green:CGFloat(n >> 8 & 255)/255,blue:CGFloat(n & 255)/255,alpha:1)
}
func rr(_ x:CGFloat,_ y:CGFloat,_ w:CGFloat,_ h:CGFloat,_ r:CGFloat,_ n:Int) {
  color(n).setFill(); NSBezierPath(roundedRect:NSRect(x:x,y:y,width:w,height:h),xRadius:r,yRadius:r).fill()
}
func tx(_ s:String,_ x:CGFloat,_ y:CGFloat,_ z:CGFloat,_ weight:NSFont.Weight,_ n:Int) {
  (s as NSString).draw(at:NSPoint(x:x,y:y),withAttributes:[.font:NSFont.systemFont(ofSize:z,weight:weight),.foregroundColor:color(n)])
}
for (idx,v) in specs.enumerated() {
 let bitmap=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:1200,pixelsHigh:800,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
 let ctx=NSGraphicsContext(bitmapImageRep:bitmap)!
 NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current=ctx
 rr(0,0,1200,800,0,0xF7F3EA)
 rr(72,672,52,37,18,v.6); tx(v.4,85,679,19,.bold,0xFFFFFF); tx(v.5,140,676,22,.semibold,v.6)
 tx(v.1,70,440,74,.bold,0x202A29); tx(v.2,70,352,74,.bold,0x202A29)
 tx(v.3,74,276,28,.medium,v.6)
 rr(74,166,475,2,1,0xD8D2C6)
 rr(642,154,486,482,40,v.7); rr(681,245,408,298,29,v.6); rr(697,263,376,246,18,0xFCFAF4)
 for x in [714,730,746] { rr(CGFloat(x),520,8,8,4,v.7) }
 if idx == 0 {
  for (y,w) in [(454,252),(415,193),(376,226)] { rr(726,CGFloat(y),CGFloat(w),12,6,v.7) }
  rr(724,305,322,44,12,v.7); tx("✓  Ошибка исправлена",741,314,22,.semibold,v.6)
 } else if idx == 1 {
  rr(726,356,191,119,14,v.7); rr(933,356,111,119,14,v.7)
  rr(726,314,153,14,7,v.6); rr(890,314,154,14,7,v.7)
 } else if idx == 2 {
  rr(726,423,318,51,12,v.7)
  rr(726,332,150,71,13,v.7); rr(893,332,151,71,13,v.7)
  rr(726,298,91,17,8,v.6)
 } else {
  rr(726,420,135,49,12,v.7); tx("Запрос",746,432,22,.semibold,v.6)
  rr(909,420,135,49,12,v.7); tx("Данные",928,432,22,.semibold,v.6)
  tx("→",871,434,24,.bold,v.6)
  for (y,w) in [(374,205),(342,280),(310,165)] { rr(726,CGFloat(y),CGFloat(w),10,5,v.6) }
 }
 NSGraphicsContext.restoreGraphicsState()
 try bitmap.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:"catalog/\(v.0)/cover.ru.png"))
}
