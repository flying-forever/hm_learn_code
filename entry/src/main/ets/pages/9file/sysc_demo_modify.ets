

import { promptAction, router } from '@kit.ArkUI';
import { SyscAxios } from './sysc_demo_axios_core';
import { SyscImg, SyscRequest, Userinfo } from './sysc_demo_core';


// 上传的响应体
interface UploadResponse {
  body: string
}


@Entry
@Component
struct Page02_UserEdit {
  genders: string[] = ['男', '女']
  @State info: Userinfo = new Userinfo()

  onPageShow(): void {
    this.info = router.getParams() as Userinfo
  }

  build() {
    Column({ space: 20 }) {
      // 自定义导航栏
      this.navigationBuilder()
      // 头像
      this.avatarBuilder()
      // 信息
      Column({ space: 10 }) {
        Text('基本资料')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        // 用户昵称
        Row() {
          TextLabel({ title: '昵称:' })
          TextInput({ text: $$this.info.nickname })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }

        Divider()
        // 有限
        Row() {
          TextLabel({ title: '邮箱:' })
          TextInput({ text: $$this.info.email })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }

        Divider()
        //  性别
        Row() {
          TextLabel({ title: '性别:' })
          Text(this.info.gender == 0 ? '男' : '女')
            .fontSize(14)
            .layoutWeight(1)
            // .onClick(() => {
            //
            // })
          Image($r('app.media.ic_public_arrow_right'))
            .width(20)
            .fillColor(Color.Gray)
        }
        .width('100%')
        .onClick(()=>{
          // 性别选择
          this.getUIContext().showTextPickerDialog({
            range: ['男', '女'],
            selected: this.info.gender,
            canLoop: false,
            onAccept: (value: TextPickerResult) => {
              this.info.gender = value.index as (0 | 1)
            }
          })
        })

        Divider()

        // 用户简介
        Column({ space: 10 }) {
          TextLabel({ title: '一句话介绍:' })
          TextInput({ text: $$this.info.desc })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }
        .alignItems(HorizontalAlign.Start)

        Divider()


      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
    }
    .padding(10)
  }

  @Builder
  avatarBuilder() {
    // 头像
    Stack() {
      Image(this.info.avatar ?? $r('app.media.ic_public_joke_logo'))
        .width(70);
      Text()
        .size({ width: '100%', height: '100%' })
        .backgroundColor('rgba(0,0,0,0.4)');
      Image($r('app.media.ic_public_camera_filled'))
        .width(30)
        .fillColor(Color.White);
    }
    .width(70)
    .height(70)
    .borderRadius(35)
    .clip(true)
    .alignSelf(ItemAlign.Start)
    .onClick(async () => {
      // TODO 上传图片
      try {
        let uri: string = await SyscImg.drag_pick()
        let cache_uri: string = await SyscImg.img_save_cache(uri)
        // let result_uri: string = await SyscImg.upload(cache_uri)
        let result_uri: string = await SyscAxios.upload(cache_uri)  // axios版本
        this.info.avatar = result_uri
      } catch (e) {
        console.log(`上传err: ${e}`)
      }
    })

  }

  @Builder
  navigationBuilder() {
    Row() {
      Image($r('app.media.ic_public_arrow_left'))
        .width(30)
        .onClick(() => {
          router.back()
        })
      Text('编辑资料')
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .fontWeight(FontWeight.Bold)
        .fontSize(14)
      Text('保存')
        .fontColor('#448ef7')
        .fontWeight(FontWeight.Bold)
        .onClick(async () => {
          // 提交用户数据
          // await SyscRequest.post_self_info(this.info)
          try{
            await SyscAxios.post_self_info(this.info)
          } catch (e) {
            console.log(`post err: ${e}`)
          }
          promptAction.openToast({message: '保存成功'})
          router.back()
        })
    }
    .width('100%')
  }
}

@Component
struct TextLabel {
  title: string = ''

  build() {
    Text(this.title)
      .fontColor(Color.Gray)
      .fontSize(14)
      .width(75)
  }
}