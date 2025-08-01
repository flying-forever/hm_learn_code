import { ComponentContent, Offset } from '@ohos.arkui.node'
// import { promptAction } from '@kit.ArkUI'
import promptAction, {LevelOrder} from '@ohos.promptAction'

export interface BParam {
  text: string
  okTap?: ()=>void
  cancelTap?: ()=>void
  thirdTap?: ()=>void
  text1?: string
  text2?: string
  text3?: string
  backColor?: Color
}

@Builder function tc_builder(param: BParam){
  Column(){
    Text(param.text)
    Text(param.text1 ?? '关闭').onClick(()=>{
      param.cancelTap?.()
    })
    Text(param.text2 ?? '开新弹窗').onClick(()=>{
      param.okTap?.()
    })
    Text(param.text3 ?? '').onClick(()=>{
      param.thirdTap?.()
    })
  }.backgroundColor(param.backColor ?? Color.Grey)
}


// todo 实例化版本
export class GTC2 {
  ui_context: UIContext
  component: ComponentContent<BParam> | undefined

  constructor(ui_context: UIContext) {
    this.ui_context = ui_context
  }

  // todo 可以为弹窗的属性也封装一个param接口
  show(context: UIContext, param: BParam, order?: number, dx?: number, dy?: number){
    console.log(`gtc2.show`)
    this.component = new ComponentContent(this.ui_context, wrapBuilder(tc_builder), param)
    let promptA = context.getPromptAction()
    promptA.openCustomDialog(this.component, {
      // levelMode: 0,
      autoCancel: false,
      isModal: false,  // 是否启用遮罩层
      levelOrder: LevelOrder.clamp(order),
      offset: {dx: dx ?? 50, dy: dy ?? 50},
    })
  }

  close(context: UIContext){
    console.log(`gtc2.close`)
    let promptA = context.getPromptAction()
    promptA.closeCustomDialog(this.component)
  }

  // 更新弹窗的属性
  updateCustomerDiaLogConfig(context: UIContext){
    const promptAction = context.getPromptAction()
    promptAction.updateCustomDialog(this.component, {alignment: DialogAlignment.BottomStart})
  }

  // 更新弹窗ui内容
  updateContent(param: BParam){
    this.component?.update(param)
  }
}


// todo 全局自定义弹窗：单例版本（关闭弹窗的目标会错误）
export class GTC {
  static component: ComponentContent<BParam>  // todo 为什么静态属性不需要初始化

  static show(context: UIContext, param: BParam, order?: number, dx?: number, dy?: number){
    console.log(`gtc.show`)
    GTC.component = new ComponentContent(context, wrapBuilder(tc_builder), param)  // todo 这里不同warpBuilder来代理参数列表里吗？
    let promptA = context.getPromptAction()
    promptA.openCustomDialog(GTC.component, {
      isModal: true,
      levelOrder: LevelOrder.clamp(order),
      offset: {dx: dx ?? 50, dy: dy ?? 50}
      // levelMode: 1,  // todo 是否跟随页面，注意：更新弹框属性全都嗝屁
    })
  }

  static close(context: UIContext){
    console.log(`gtc.close`)
    let promptA = context.getPromptAction()
    promptA.closeCustomDialog(GTC.component)
  }

  static updateCustomerDiaLogConfig(context: UIContext){
    const promptAction = context.getPromptAction()
    // todo 关闭操作参数中的GTC.component是单例，关闭操作会冲突。
    promptAction.updateCustomDialog(GTC.component, {alignment: DialogAlignment.BottomStart})
  }
}
