import { preferences } from '@kit.ArkData';

@Entry
@Component
struct A_preferences_demo {
  @State message: string = '用户首选项';
  @State n: number = 123
  p: preferences.Preferences | undefined = undefined

  aboutToAppear(): void {
    this.p = APD.getIns().getPins()
    console.log(`获取preferences实例: ${this.p}`)
    this.n = this.p.getSync('n', -1) as number
  }

  build() {
    Column(){
      Text(this.message).fontSize(32)
      Text(this.n.toString())
      Text('修改').onClick(()=>{
        this.p?.putSync('n', (this.p?.getSync('n', -1) as number) + 1)
        this.n = this.p?.getSync('n', -1) as number
        this.p?.flushSync()
      })
      Text('修改一点点').onClick(()=>{
        this.p?.putSync('n', (this.p?.getSync('n', -1) as number) + 0.000_001)
        this.n = this.p?.getSync('n', -1) as number
        this.p?.flushSync()
      })
      Text('修改很小一点点').onClick(()=>{
        this.p?.putSync('n', (this.p?.getSync('n', -1) as number) + 0.000_000_001)
        this.n = this.p?.getSync('n', -1) as number
        this.p?.flushSync()
      })
    }
  }
}


class APD {
  private static ins: APD
  private constructor() {}
  static getIns(){
    if(! APD.ins){
      APD.ins = new APD()  // 懒汉加载
    }
    return APD.ins
  }

  private name: string = 'p_demo'
  private p_ins: preferences.Preferences | undefined = undefined
  getPins(): preferences.Preferences {
    if(! this.p_ins) {
      this.p_ins = preferences.getPreferencesSync(getContext(), {name: this.name})
    }
    return this.p_ins !
  }
}
