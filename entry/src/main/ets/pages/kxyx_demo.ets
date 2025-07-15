import { http } from '@kit.NetworkKit'

/**
 * 1. 默认加载 √
 * 2. 下拉刷新
 * 3. 触底加载更多
 * 4. 点击返回顶部
 * */
interface JokeResponse {
  msg: string
  code: number
  data: string[]
}

@Entry
@Component
struct Day01_07_Jokes {
  @State jokes: string [] = []
  jokeNum: number = 5
  @State refreshing: boolean = false
  listScroller: Scroller = new Scroller()

  aboutToAppear(): void {
    console.log('aboutToAppear')
    const req = http.createHttp()
    let host: string = `api-vue-base.itheima.net`
    req.request(`https://${host}/api/joke/list?num=${this.jokeNum}`).then((res: http.HttpResponse)=>{
      // 1 检查
      console.log('笑话获得响应')
      console.log('code:', res.responseCode.toString())
      // 2 解析
      const r = JSON.parse(res.result.toString()) as JokeResponse
      console.log(r.code.toString(), r.msg, r.data)
      // 3 更新ui
      this.jokes = r.data
    }, (r: object)=>{
      console.log('笑话请求错误:', JSON.stringify(r))
    })
  }

  build() {
    Refresh({ refreshing: $$this.refreshing }) {
      Column() {
        // 顶部
        this.HeaderBuilder()
        // 笑话列表
        List({ space: 10, scroller: this.listScroller }) {
          ForEach(this.jokes, (joke: string) => {
            ListItem() {
              Column({ space: 10 }) {
                // todo 注意按逗号划分有风险
                Text(joke.split('，')[0]).fontSize(20).fontWeight(600)
                Row({ space: 15 }) {
                  titleIcon({ icon: $r('app.media.ic_public_time'), info: '2024-1-1' })
                  titleIcon({ icon: $r('app.media.ic_public_read'), info: '阅读(6666)' })
                  titleIcon({ icon: $r('app.media.ic_public_comments'), info: '评论(123)' })
                }

                Text(joke).fontSize(15).fontColor(Color.Gray)
              }
              .width('100%')
              .alignItems(HorizontalAlign.Start).padding(20)

            }.borderRadius(10).backgroundColor(Color.White)
            .shadow({ radius: 2, color: Color.Gray })
          })

        }.padding(10).layoutWeight(1)

      }.width('100%').height('100%').backgroundColor('#f6f6f6')
    }
  }

  @Builder
  HeaderBuilder() {
    Row() {
      Image($r('app.media.ic_public_drawer_filled')).width(25);
      Image($r('app.media.ic_public_joke_logo')).width(30)
      Image($r('app.media.ic_public_search')).width(30);
    }
    .width('100%').height(60).padding(10)
    .justifyContent(FlexAlign.SpaceBetween)
    .border({ width: { bottom: 2 }, color: '#f0f0f0' }).backgroundColor(Color.White)
  }
}

@Component
struct titleIcon {
  icon: ResourceStr = ''
  info: string = ''

  build() {
    Row() {
      Image(this.icon).width(15).fillColor(Color.Gray)
      Text(this.info).fontSize(14).fontColor(Color.Gray)
    }
  }
}
