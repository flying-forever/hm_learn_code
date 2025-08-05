@ObservedV2
export class TitleVM {
  @Trace text: string
  constructor(text: string) {
    this.text = text
  }
  changeText(text: string){
    if (text.length < 8) {
      this.text += text
    }
  }
}

export let titleVM = new TitleVM('hello')
