import { HMInterceptor, HMInterceptorAction, HMInterceptorInfo, IHMInterceptor } from '@hadss/hmrouter';
import { JSON } from '@kit.ArkTS';

@HMInterceptor({
  interceptorName: 'itc1',
  priority: 10,

})
export class ITC1 implements IHMInterceptor {
  handle(info: HMInterceptorInfo): HMInterceptorAction {
    // todo pop时src / target方都可以这样拿到同一个参数。
    console.log('我是拦截器 itc1', JSON.stringify(info))
    console.log(`拦截器拿参数：${info.routerPathInfo.param}`)
    return HMInterceptorAction.DO_NEXT
  }
}
