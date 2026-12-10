import { ColorBox } from './Common';

// 层叠布局 Stack 的 alignContent 九宫格对齐示例
@Component
export struct StackDemo {
  @Builder
  stackBox(align: Alignment, title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Stack({ alignContent: align }) {
        Column()
          .width(120)
          .height(120)
          .backgroundColor('#EE6666')
          .borderRadius(8)
        Column()
          .width(82)
          .height(82)
          .backgroundColor('#5470C6')
          .borderRadius(8)
        ColorBox({ label: 'C', boxColor: '#91CC75' })
      }
      .width('100%')
      .height(170)
      .backgroundColor('#F5F7FA')
      .borderRadius(8)
      .border({ width: 1, color: '#E0E0E0' })
      .margin({ top: 8 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding(12)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ bottom: 12 })
  }

  build() {
    Tabs({ barPosition: BarPosition.Start }) {
      TabContent() {
        Scroll() {
          Column() {
            this.stackBox(Alignment.TopStart, 'Alignment.TopStart', '九宫格左上')
            this.stackBox(Alignment.Top, 'Alignment.Top', '九宫格顶部居中')
            this.stackBox(Alignment.TopEnd, 'Alignment.TopEnd', '九宫格右上')
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('上排')

      TabContent() {
        Scroll() {
          Column() {
            this.stackBox(Alignment.Start, 'Alignment.Start', '九宫格左侧居中')
            this.stackBox(Alignment.Center, 'Alignment.Center', '九宫格正中心（最常用）')
            this.stackBox(Alignment.End, 'Alignment.End', '九宫格右侧居中')
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('中排')

      TabContent() {
        Scroll() {
          Column() {
            this.stackBox(Alignment.BottomStart, 'Alignment.BottomStart', '九宫格左下')
            this.stackBox(Alignment.Bottom, 'Alignment.Bottom', '九宫格底部居中')
            this.stackBox(Alignment.BottomEnd, 'Alignment.BottomEnd', '九宫格右下')
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('下排')

      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('旧写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#C0392B')
              Text('每个子项靠 offset 手动摆位置')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Stack() {
                Column()
                  .width(88)
                  .height(88)
                  .backgroundColor('#EE6666')
                  .borderRadius(8)
                  .offset({ x: 14, y: 16 })
                Column()
                  .width(44)
                  .height(44)
                  .backgroundColor('#5470C6')
                  .borderRadius(8)
                  .offset({ x: 40, y: 34 })
              }
              .width('100%')
              .height(160)
              .backgroundColor('#FDF3F3')
              .borderRadius(8)
              .border({ width: 1, color: '#F0C8C8' })
              .margin({ top: 8 })
              Text('缺点：坐标写死，父容器尺寸一变全部错位')
                .fontSize(12)
                .fontColor('#C0392B')
                .margin({ top: 8 })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor(Color.White)
            .borderRadius(12)
            .margin({ bottom: 12 })

            Column() {
              Text('新写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#2E7D32')
              Text('Stack({ alignContent }) 一次声明所有子项对齐方式')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Stack({ alignContent: Alignment.Center }) {
                Column()
                  .width(88)
                  .height(88)
                  .backgroundColor('#EE6666')
                  .borderRadius(8)
                Column()
                  .width(44)
                  .height(44)
                  .backgroundColor('#5470C6')
                  .borderRadius(8)
              }
              .width('100%')
              .height(160)
              .backgroundColor('#F0F7F0')
              .borderRadius(8)
              .border({ width: 1, color: '#BFDFBF' })
              .margin({ top: 8 })
              Text('优点：所有子项统一居中，天然自适应')
                .fontSize(12)
                .fontColor('#2E7D32')
                .margin({ top: 8 })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor(Color.White)
            .borderRadius(12)
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('新旧对比')
    }
    .width('100%')
    .height('100%')
  }
}
