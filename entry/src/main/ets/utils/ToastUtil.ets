import { UIContext } from '@kit.ArkUI';

export interface ToastOptions {
  message: string;
  duration?: number;
}

<<<<<<< HEAD
class ToastUtil {
  private uiContext: UIContext | undefined;
=======
class ToastUtil {//第五次
  private uiContext: UIContext | undefined;//第六次
>>>>>>> 4ec4392 (第六次)

  init(uiContext: UIContext): void {
    this.uiContext = uiContext;
  }

  show(options: string | ToastOptions): void {
    if (!this.uiContext) {
      console.warn('ToastUtil not initialized: call toast.init(this.getUIContext()) in aboutToAppear first');
      return;
    }
    const opts: ToastOptions = typeof options === 'string' ? { message: options } : options;
    this.uiContext.getPromptAction().openToast({
      message: opts.message,
      duration: opts.duration
    }).catch(() => {
      console.log('openToast failed')
    })
  }
}

export const toast: ToastUtil = new ToastUtil();
