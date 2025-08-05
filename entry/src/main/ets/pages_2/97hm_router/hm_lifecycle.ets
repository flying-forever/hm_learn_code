import { HMLifecycle, HMLifecycleContext, IHMLifecycle } from '@hadss/hmrouter';

@HMLifecycle({
  lifecycleName: 'lc1'
})
export class LC1 implements IHMLifecycle {
  onPrepare(ctx: HMLifecycleContext): void {
    console.log('lc1 onPrepare')
  }
  onReady(ctx: HMLifecycleContext): void {
    console.log('lc1 onReady')
  }
  onAppear(ctx: HMLifecycleContext): void {
    console.log('lc1 onAppear')
  }
  onShown(ctx: HMLifecycleContext): void {
    console.log('lc1 onShown')
    console.log(`onShown生命周期拿参数：${ctx.navContext?.pathInfo.param}`)  // todo 只能拿push参数，拿不到pop的
  }
  onBackPressed(ctx: HMLifecycleContext): boolean {
    return false  // true是不允许返回键返回
  }
  onDisAppear(ctx: HMLifecycleContext): void {
    console.log('lc1 onDisAppear')
  }
}