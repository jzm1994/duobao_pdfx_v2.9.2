import { image } from '@kit.ImageKit';
import { fileIo } from '@kit.CoreFileKit';
import { CompressFormats } from './CompressFormats';

export class FileUtils {
  /**
   * 将PixelMap保存到文件
   */
  static async pixelMapToFile(
    pixelMap: image.PixelMap,
    filePath: string,
    format: number = 0,
    quality: number = 90
  ): Promise<void> {
    try {
      const imagePackerApi = image.createImagePacker();
      const packOpts: image.PackingOption = {
        format: CompressFormats.getImageFormat(format),
        quality: CompressFormats.getQuality(format, quality)
      };

      // 使用正确的API方法名
      const arrayBuffer: ArrayBuffer = await imagePackerApi.packing(pixelMap, packOpts);
      const file = fileIo.openSync(filePath, fileIo.OpenMode.WRITE_ONLY | fileIo.OpenMode.CREATE);
      fileIo.writeSync(file.fd, arrayBuffer);
      fileIo.closeSync(file.fd);
    } catch (error) {
      console.error('Failed to save PixelMap to file:', error.message);
      // 抛出Error类型而不是any类型
      throw new Error(`Failed to save PixelMap to file: ${error.message}`);
    }
  }

  /**
   * 将PixelMap转换为字节数组
   */
  static async pixelMapToByteArray(
    pixelMap: image.PixelMap,
    format: number = 0,
    quality: number = 90
  ): Promise<ArrayBuffer> {
    try {
      const imagePackerApi = image.createImagePacker();
      const packOpts: image.PackingOption = {
        format: CompressFormats.getImageFormat(format),
        quality: CompressFormats.getQuality(format, quality)
      };

      // 使用正确的API方法名
      return await imagePackerApi.packing(pixelMap, packOpts);
    } catch (error) {
      console.error('Failed to convert PixelMap to byte array:', error.message);
      // 抛出Error类型而不是any类型
      throw new Error(`Failed to convert PixelMap to byte array: ${error.message}`);
    }
  }

  /**
   * 创建临时文件路径
   */
  static createTempFilePath(extension: string = 'tmp'): string {
    const timestamp = Date.now();
    const random = Math.floor(Math.random() * 10000);
    return `${globalThis.getContext().tempDir}/temp_${timestamp}_${random}.${extension}`;
  }

  /**
   * 删除临时文件
   */
  static deleteTempFile(filePath: string): void {
    try {
      fileIo.unlinkSync(filePath);
    } catch (error) {
      console.warn(`Failed to delete temp file: ${filePath}, error: ${error.message}`);
    }
  }

  /**
   * 检查文件是否存在
   */
  static fileExists(filePath: string): boolean {
    try {
      const stat = fileIo.statSync(filePath);
      return stat.isFile();
    } catch (error) {
      return false;
    }
  }
}
