import { image } from '@kit.ImageKit';

export class CompressFormats {
  static getImageFormat(format: number): string {
    switch (format) {
      case 0: return 'image/jpeg';
      case 1: return 'image/png';
      case 2: return 'image/webp';
      default: return 'image/jpeg';
    }
  }
  
  static getQuality(format: number, quality: number): number {
    // JPEG和WEBP支持质量设置，PNG不支持
    if (format === 0 || format === 2) {
      return Math.max(0, Math.min(100, quality));
    }
    return 100; // PNG默认无损
  }
}