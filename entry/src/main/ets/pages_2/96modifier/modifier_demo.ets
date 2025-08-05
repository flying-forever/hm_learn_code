import { AttributeUpdater } from '@kit.ArkUI'

@Entry
@Component
struct Modifier_demo {
  // modifier: AttributeUpdater<TextAttribute, TextInterface> = new AttributeUpdater()
  modifier: TextU = new TextU()

  build() {
    Column(){
      Text('hello')
        .attributeModifier(this.modifier)
        .onClick(()=>{
          this.modifier.updateConstructorParams(`world${Math.random().toFixed(4)}`)
          this.modifier.attribute?.fontSize(32)
        })
    }
  }
}

export class TextU extends AttributeUpdater<TextAttribute, TextInterface>
implements AttributeModifier<TextAttribute> {
  initializeModifier(instance: TextAttribute): void {
    instance.fontSize(50).fontColor(Color.Blue)
  }
  applyNormalAttribute(instance: TextAttribute): void {
    instance.fontColor(Color.Red)
  }
}
