// 公共小组件：带标签的彩色方块，用于演示对齐效果
@Component
export struct ColorBox {
  boxColor: ResourceColor = '#5470C6';
  label: string = 'A';
  sizeValue: number = 44;

  build() {//第五次
    Text(this.label)
      .fontSize(14)
      .fontWeight(FontWeight.Medium)
      .fontColor(Color.White)
      .textAlign(TextAlign.Center)
      .width(this.sizeValue)
      .height(this.sizeValue)
      .backgroundColor(this.boxColor)
      .borderRadius(8)
  }
}
