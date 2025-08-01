/*
* todo 长短token的逻辑示例代码
 */

import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios'
import { router } from '@kit.ArkUI';
// import { BookHttpUrl } from '../../common/CommonConstant';


// todo 创建axios实例包括基础配置信息
export  let axiosInstance = axios.create({
  baseURL: 'BookHttpUrl.getInstance().getBookBaseUrl()',
  timeout: 5000,
  readTimeout: 5000,
  headers:{
    // todo 自定义短token换资源，Authorization自定义的
    Authorization:"getToken()"

  }
})

// todo 添加请求拦截器
axiosInstance.interceptors.request.use((config:InternalAxiosRequestConfig) => {
  // todo 针对请求传过来的配置信息可以进行拦截
  console.log("请求拦截器拦截",JSON.stringify( config))
  return config;
}, (error:AxiosError) => {
  // 对请求错误做些什么
  return Promise.reject(error);
});


// todo 添加响应拦截器
axiosInstance.interceptors.response.use((response:AxiosResponse)=> {
  // 对响应数据做点什么
  // todo 获取短token
  if (response.config?.headers.Authorization) {
    axiosInstance.defaults.headers.Authorization = "获取最新的短token"
    "setToken(response.config?.headers.Authorization)"
    AppStorage.setOrCreate("shortToken",response.config?.headers.Authorization)
  }
  // todo 获取长token
  if (response.config?.headers.RefershToken) {
    "setRefershToken(response.config?.headers.RefershToken)"
    AppStorage.setOrCreate("RefershToken",response.config?.headers.RefershToken)
  }
  return response;
}, async (error:AxiosError)=> {
  // todo 一般来说短token过期401，进行重新获取短token
  if (error.code ==="401" && error.config && "判断当前是否为刷新token的请求") {

    error.config.headers.Authorization  = "基于长token来发起网络请求用于获取短token"
    if ("当短token获取成功之后再发起请求") {
      axiosInstance.request(error.config)
    }
    return
  }else {
    "长token失效去登录页面"
  }
  // todo 双token模式下进行刷新token(长token:刷新短token的，短token:换资源的)
  return Promise.reject(error);
});
