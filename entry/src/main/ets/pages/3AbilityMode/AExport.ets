
export class AExport {
  private static instance: AExport
  key: string
  private constructor(key: string) {
    this.key = key
  }
  public static getInstance(key: string): AExport {
    if(!AExport.instance) {
      console.log('AStage单例：新实例')
      AExport.instance = new AExport(key)
    } else {
      console.log('AStage单例：旧实例')
    }
    return AExport.instance
  }
}

export let gKey: string = 'Key'
export function changeGKey(add: string){
  gKey += add
}
