Environment.envProp('languageCodex', 'ene')
const te: SubscribedAbstractProperty<string> = AppStorage.prop('languageCodex')

// todo 不toString的话，打印出来是空白。
// todo LayoutDirection中枚举的顺序并不代表值的顺序。rtl放在第一个，但值是0。
Environment.envProp('layoutDirection', 'xxx')
const tee: SubscribedAbstractProperty<LayoutDirection> = AppStorage.prop('layoutDirection')


@Entry
@Component
struct T002_environment {
  @State text: string = '小白'
  @State text2: LayoutDirection = LayoutDirection.Auto
  aboutToAppear(): void {
    this.text = te.get()
    this.text2 = tee.get()

    console.log('rtl', LayoutDirection.RTL.toString())
    if(this.text2 == LayoutDirection.LTR) {
      console.log('ltr')
    } else if(this.text2 == LayoutDirection.RTL){
      console.log('rtl')
    }
  }

  build() {
    Column(){
      Text(this.text)
      Text(this.text2.toString())
    }
  }
}