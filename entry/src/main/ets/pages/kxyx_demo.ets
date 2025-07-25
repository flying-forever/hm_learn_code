import { http } from '@kit.NetworkKit'

/**
 * 1. 默认加载 √
 * 2. 下拉刷新 √
 * 3. 触底加载更多 √
 * 4. 点击返回顶部 √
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
  @State refreshing: boolean = false
  @State showRetureTop: boolean = false
  jokeNum: number = 15  // 下拉刷新
  addJokeNum: number = 15  // 上拉刷新
  listScroller: Scroller = new Scroller()
  readonly host: string = `api-vue-base.itheima.net`
  timeid: number = 0

  aboutToAppear(): void {
    console.log('aboutToAppear')
    this.updateJokes()
  }

  build() {
    Refresh({ refreshing: $$this.refreshing }) {
      Column() {
        // 按钮：回到顶部
        if(this.showRetureTop) {
          Image($r('app.media.up_s')).width(40).height(40).onClick(()=>{
            console.log('回到顶部')
            this.listScroller.scrollToIndex(0, true)
          }).position({right: 20, bottom: 50}).zIndex(100).backgroundColor(Color.White)
        }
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
        // todo 触底加载
        .onScrollIndex((start, end, center)=>{
          // if(end == this.jokes.length - 2) {  // todo `-1`就是触底加载更多。
          if(this.jokes.length - end == 10) {  // 数据量改大一点就不会滑到底了
            this.addSomeJokes()
          }
          // 控制回到顶部按钮显示
          if(start > 3) {
            this.showRetureTop = true
          } else {
            this.showRetureTop = false
          }
        })

      }.width('100%').height('100%').backgroundColor('#f6f6f6')
    }
    // todo 下拉刷新
    .onRefreshing(()=>{
      this.updateJokes().then(()=>{
        this.refreshing = false
      })
    })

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

  async addSomeJokes() {
    return this.getJokes(this.addJokeNum).then((r)=>{
      if (r == null) {
        console.log('添加笑话失败')
      } else {
        this.jokes.push(...r)
      }
    })
  }

  // 调用封装的数据请求方法并且修改组件状态。
  async updateJokes() {
    return this.getJokes(this.jokeNum).then((r)=>{
      if (r == null) {
        console.log('笑话请求失败')
      } else {
        console.log('笑话请求成功')
        this.jokes = r
      }
    })
  }

  // 仅请求数据，不修改状态
  async getJokes(jokeNum: number): Promise<string[] | null> {
    const req = http.createHttp()
    const p = new Promise<http.HttpResponse>((resolve)=>{
      let x = req.request(`https://${this.host}/api/joke/list?num=${jokeNum}`)
      resolve(x)
    })
    const q = p.then((res)=>{
      console.log('笑话获得响应,', 'code:', res.responseCode.toString())
      const r = JSON.parse(res.result.toString()) as JokeResponse
      return r.data
    })
    return q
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
