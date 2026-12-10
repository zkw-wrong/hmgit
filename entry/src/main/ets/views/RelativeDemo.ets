import { ColorBox } from './Common';

// 相对布局 RelativeContainer 的 alignRules 对齐示例
// 注意：键名 middle 是水平居中，center 是垂直居中（与直觉相反）
@Component
export struct RelativeDemo {
  build() {
    Tabs({ barPosition: BarPosition.Start }) {
      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('middle：水平居中')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#333333')
              Text('.alignRules({ middle: { anchor: \'__container__\', align: HorizontalAlign.Center } })')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#5470C6' })
                  .id('boxA')
                  .alignRules({
                    middle: { anchor: '__container__', align: HorizontalAlign.Center }
                  })
              }
              .width('100%')
              .height(120)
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

            Column() {
              Text('center：垂直居中')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#333333')
              Text('.alignRules({ center: { anchor: \'__container__\', align: VerticalAlign.Center } })')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#5470C6' })
                  .id('boxA')
                  .alignRules({
                    center: { anchor: '__container__', align: VerticalAlign.Center }
                  })
              }
              .width('100%')
              .height(120)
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
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('居中规则')

      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('完全居中：middle + center 组合')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#333333')
              Text('水平与垂直同时以容器为锚点')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#5470C6' })
                  .id('boxA')
                  .alignRules({
                    middle: { anchor: '__container__', align: HorizontalAlign.Center },
                    center: { anchor: '__container__', align: VerticalAlign.Center }
                  })
              }
              .width('100%')
              .height(140)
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

            Column() {
              Text('组件间对齐：以另一个子组件为锚点')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#333333')
              Text('B 排在 A 的右边，并与 A 垂直居中对齐')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#5470C6' })
                  .id('boxA')
                  .alignRules({
                    left: { anchor: '__container__', align: HorizontalAlign.Start },
                    center: { anchor: '__container__', align: VerticalAlign.Center }
                  })
                  .margin({ left: 12 })
                ColorBox({ label: 'B', boxColor: '#91CC75' })
                  .id('boxB')
                  .alignRules({
                    left: { anchor: 'boxA', align: HorizontalAlign.End },
                    center: { anchor: 'boxA', align: VerticalAlign.Center }
                  })
                  .margin({ left: 12 })
              }
              .width('100%')
              .height(120)
              .backgroundColor('#F5F7FA')
              .borderRadius(8)
              .border({ width: 1, color: '#E0E0E0' })
              .margin({ top: 8 })
              Text('规则键：left/right/middle 是水平，top/bottom/center 是垂直；anchor 可以是 \'__container__\' 或其他子组件的 id')
                .fontSize(12)
                .fontColor('#666666')
                .margin({ top: 8 })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor(Color.White)
            .borderRadius(12)
            .margin({ bottom: 12 })
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('组件间对齐')

      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('旧写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#C0392B')
              Text('position + markAnchor 手动定位到容器中心')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#EE6666' })
                  .id('boxA')
                  .position({ x: '50%', y: '50%' })
                  .markAnchor({ x: 22, y: 22 })
              }
              .width('100%')
              .height(140)
              .backgroundColor('#FDF3F3')
              .borderRadius(8)
              .border({ width: 1, color: '#F0C8C8' })
              .margin({ top: 8 })
              Text('缺点：脱离相对布局体系，尺寸变化需手动补偿')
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
              Text('alignRules 声明锚点关系，组件间也能互相对齐')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              RelativeContainer() {
                ColorBox({ label: 'A', boxColor: '#2E7D32' })
                  .id('boxA')
                  .alignRules({
                    middle: { anchor: '__container__', align: HorizontalAlign.Center },
                    center: { anchor: '__container__', align: VerticalAlign.Center }
                  })
              }
              .width('100%')
              .height(140)
              .backgroundColor('#F0F7F0')
              .borderRadius(8)
              .border({ width: 1, color: '#BFDFBF' })
              .margin({ top: 8 })
              Text('优点：声明式锚点，自适应任意容器尺寸')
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
