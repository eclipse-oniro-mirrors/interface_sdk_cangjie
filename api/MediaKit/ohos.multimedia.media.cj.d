/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// The Cangjie API is in Beta. For details on its capabilities and limitations, please refer to the README file.

package ohos.multimedia.media

import ohos.array_buffer.ArrayBuffer
import ohos.business_exception.*
import ohos.callback_invoke.*
import ohos.labels.APILevel
import ohos.multimedia.audio.AudioCapturerChangeInfo
import ohos.multimedia.audio.AudioRendererInfo
import ohos.multimedia.audio.AudioStreamDeviceChangeInfo
import ohos.multimedia.audio.InterruptEvent
import ohos.multimedia.audio.InterruptMode
import ohos.multimedia.audio.AudioRendererRate
import ohos.multimedia.image.PixelMap
import std.collection.HashMap

/**
 * Creates an AVImageGenerator instance.
 * @returns { AVImageGenerator } Returns the AVImageGenerator instance.
 * @throws { BusinessException } 5400101 - No memory.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator",
    throwexception: true,
    workerthread: true
]
public func createAVImageGenerator(): AVImageGenerator

/**
 * Provides APIs to obtain a thumbnail from a video. Before calling any API of AVImageGenerator,
 * you must use createAVImageGenerator to create an AVImageGenerator instance.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
]
public class AVImageGenerator {
    /**
     * Media file descriptor, which specifies the data source. 
     * @throws { BusinessException } 5400101 - No memory.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor",
        throwexception: true
    ]
    public mut prop fdSrc: AVFileDescriptor

    /**
     * It will decode the given video resource. Then fetch a picture
     * at @timeUs according the given @options and @param .
     * @param { Int64 } timeUs - The time expected to fetch picture from the video resource.
     * The unit is microsecond(us).
     * @param { AVImageQueryOptions } options - The time options about the relationship
     * between the given timeUs and a key frame, see @AVImageQueryOptions .
     * @param { PixelMapParams } param - The output pixel map format params, see @PixelMapParams .
     * @returns { PixelMap } Returns the PixelMap instance.
     * @throws { BusinessException } 5400101 - No memory.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400106 - Unsupported format.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator",
        throwexception: true,
        workerthread: true
    ]
    public func fetchFrameByTime(timeUs: Int64, options: AVImageQueryOptions, param: PixelMapParams): PixelMap

    /**
     * Releases this AVImageGenerator instance.
     * @throws { BusinessException } 5400101 - No memory.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator",
        throwexception: true,
        workerthread: true
    ]
    public func release(): Unit
}

/**
 * Media file descriptor. The caller needs to ensure that the fd is valid and
 * the offset and length are correct.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public class AVFileDescriptor {
    /**
     * The file descriptor of audio or video source from file system. The caller
     * is responsible to close the file descriptor.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var fd: Int32

    /**
     * The offset into the file where the data to be read, in bytes. By default,
     * the offset is zero.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var offset: Int64

    /**
     * The length in bytes of the data to be read. By default, the length is the
     * rest of bytes in the file from the offset.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public var length: Int64

    /**
     * AVFileDescriptor constructor.
     * @param { Int32 } fd - The file descriptor of audio or video source from file system.
     * @param { Int64 } [offset] - The offset into the file where the data to be read, in bytes. By default,
     * the offset is zero.
     * @param { Int64 } [length] - The length in bytes of the data to be read. By default, the length is the
     * rest of bytes in the file from the offset.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public init(
        fd: Int32,
        offset!: Int64 = 0,
        length!: Int64 = -1
    )
}

/**
 * Defines the descriptor of an audio and video file, which is used in DataSource playback mode.
 * Use scenario: An application can create a playback instance and start playback before it finishes
 * downloading the audio and video resources.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVPlayer"
]
public class AVDataSrcDescriptor {
    /**
     * Size of the file, in bytes. The value **-1** means the file size is unknown. In this case,
     * seek and setSpeed cannot be executed, loop cannot be set, and replay is not supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public mut prop fileSize: Int64

    /**
     * Callback function implemented by users, which is used to fill data: **buffer** specifies the
     * buffer to fill, **length** specifies the stream length that the player wants to obtain, and
     * **pos** specifies the start position of the stream that the player wants to obtain. **pos**
     * is an optional parameter and is not used when **fileSize** is set to **-1**. The return value
     * is the length of the data to be filled: **-1** indicates that the end of the stream is
     * reached, and **-2** indicates that an unrecoverable error has been encountered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public mut prop callback: Callback3ArgumentWithReturn<ArrayBuffer, UInt32, Int64, Int32>

    /**
     * AVDataSrcDescriptor constructor.
     *
     * @param { Int64 } fileSize - Size of the file, in bytes. The value **-1** means the file size is unknown.
     * @param { Callback3ArgumentWithReturn<ArrayBuffer, UInt32, Int64, Int32> } callback - Callback function
     *     implemented by users, which is used to fill data.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public init(
        fileSize: Int64,
        callback: Callback3ArgumentWithReturn<ArrayBuffer, UInt32, Int64, Int32>
    )
}

/**
 * Defines the format parameters of the video thumbnail to be obtained.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
]
public class PixelMapParams {
    /**
     * Width of the thumbnail. The value must be greater than 0 and less than or equal to the width of the original
     * video. Otherwise, the returned thumbnail will not be scaled.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public var width: Int32

    /**
     * Height of the thumbnail. The value must be greater than 0 and less than or equal to the height of the original
     * video. Otherwise, the returned thumbnail will not be scaled.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public var height: Int32

    /**
     * PixelMapParams constructor.
     * @param { Int32 } [width] - Width of the thumbnail.The default value is -1.
     * @param { Int32 } [height] - Height of the thumbnail.The default value is -1.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public init(width!: Int32 = -1, height!: Int32 = -1)
}

/**
 * Enumerates the relationship between the video frame and the time at which the video thumbnail is obtained.
 *
 * The time passed in for obtaining the thumbnail may be different from the time of the video frame for which
 * the thumbnail is actually obtained. Therefore, you need to specify their relationship.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
]
public enum AVImageQueryOptions {
    /**
     * The key frame at or next to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryNextSync
    |

    /**
     * The key frame at or prior to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryPreviousSync
    |

    /**
     * The key frame closest to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryClosestSync
    |

    /**
     * The frame (not necessarily a key frame) closest to the specified time is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    AvImageQueryClosest
    | ...
}

extend AVImageQueryOptions <: ToString {
    /**
     * Converts the AVImageQueryOptions to its string representation.
     * @returns { String } A string representation of the AVImageQueryOptions.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public func toString(): String
}

extend AVImageQueryOptions <: Equatable<AVImageQueryOptions> {
    /**
     * Compares this AVImageQueryOptions with another for equality.
     * @param { AVImageQueryOptions } other - The AVImageQueryOptions to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public operator func ==(other: AVImageQueryOptions): Bool

    /**
     * Compares this AVImageQueryOptions with another for inequality.
     * @param { AVImageQueryOptions } other - The AVImageQueryOptions to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Multimedia.Media.AVImageGenerator"
    ]
    public operator func !=(other: AVImageQueryOptions): Bool
}

/**
 * Creates an AVPlayer instance. This API uses an asynchronous callback to return the result.
 *
 * > **NOTE**
 * >
 * > - You are advised to create a maximum of 16 AVPlayer instances for an application in both audio and video
 * > playback scenarios.
 * >
 * > - Applications must properly manage AVPlayer instances according to their specific needs, creating and freeing
 * > them when necessary. Holding too many AVPlayer instances can lead to high memory usage, and in some cases, the
 * > system might terminate applications to free up resources.
 *
 * @param { AsyncCallback<AVPlayer> } callback - Callback used to return the result. If the operation
 * is successful,
 *     an AVPlayer instance is returned; otherwise, **null** is returned. The instance can be used to play audio and
 *     video.
 * @throws { BusinessException } 5400101 - No memory. Return by callback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVPlayer",
    throwexception: true
]
public func createAVPlayer(callback: AsyncCallback<AVPlayer>): Unit

/**
 * Creates an AVRecorder instance. This API uses an asynchronous callback to return the result.
 *
 * > **NOTE**
 * >
 * > An application can create multiple AVRecorder instances. However, because the device shares a common audio
 * > channel, only one instance can record audio at a time. Any attempt to create the second instance for audio
 * > recording fails due to audio channel conflicts.
 *
 * @param { AsyncCallback<AVRecorder> } callback - Callback function, which returns an **AVRecorder**
 * instance for
 *     recording audio and video. Otherwise, **null** is returned.
 * @throws { BusinessException } 5400101 - No memory. Return by callback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder",
    throwexception: true
]
public func createAVRecorder(callback: AsyncCallback<AVRecorder>): Unit

/**
 * Creates an AVTranscoder instance. This API uses an asynchronous callback to return the result.
 *
 * > **NOTE**
 * >
 * > A maximum of 2 AVTranscoder instances can be created.
 *
 * @param { AsyncCallback<AVTranscoder> } callback - Callback used to return the result. If the
 *     operation is successful, an AVTranscoder instance is returned; otherwise, **null** is returned. The
 *     instance can be used for video transcoding.
 * @throws { BusinessException } 5400101 - No memory. Return by callback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
    throwexception: true
]
public func createAVTranscoder(callback: AsyncCallback<AVTranscoder>): Unit

/**
 * Enumerates the reasons for the state transition of the AVPlayer or AVRecorder instance. The enum value is reported
 * together with **state**.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum StateChangeReason {
    /**
     * State transition triggered by user behavior. It happens when a user or the client calls an API.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    User
    |
    /**
     * State transition caused by background system behavior. For example, if an application does not have the
     * permission of Media Controller, the application is forcibly suspended or stopped by the system when it switches
     * to the background.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    Background
    | ...
}

extend StateChangeReason <: ToString {
    /**
     * Converts the StateChangeReason to its string representation.
     * @returns { String } A string representation of the StateChangeReason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend StateChangeReason <: Equatable<StateChangeReason> {
    /**
     * Compares this StateChangeReason with another for equality.
     * @param { StateChangeReason } other - The StateChangeReason to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: StateChangeReason): Bool

    /**
     * Compares this StateChangeReason with another for inequality.
     * @param { StateChangeReason } other - The StateChangeReason to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: StateChangeReason): Bool
}

/**
 * Creates an AVMetadataExtractor instance. This API uses an asynchronous callback to return the result.
 *
 * @param { AsyncCallback<AVMetadataExtractor> } callback - Callback used to return the result. If the
 * operation is
 *     successful, **err** is **undefined** and **data** is the AVMetadataExtractor instance created; otherwise,
 *     **err** is an error object.
 * @throws { BusinessException } 5400101 - No memory. Returned by callback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor",
    throwexception: true
]
public func createAVMetadataExtractor(callback: AsyncCallback<AVMetadataExtractor>): Unit

/**
 * AVMetadataExtractor is a class for metadata retrieval. It provides APIs to obtain metadata and thumbnails from
 * media assets. Before calling any API of AVMetadataExtractor, you must use
 * media.createAVMetadataExtractor
 * to create an AVMetadataExtractor instance.
 *
 * For details about the demo of obtaining audio or video metadata and video thumbnails, see
 * Using AVMetadataExtractor to Extract Audio and Video Metadata (ArkTS).
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
]
public class AVMetadataExtractor {
    /**
     * Media file descriptor, which specifies the data source. Before obtaining metadata, you must set the data source
     * through **fdSrc**.
     *
     * There is a media file that stores continuous assets, the address offset is 0, and the byte length is 100. Its
     * file descriptor is **AVFileDescriptor { fd = resourceHandle; offset = 0; length = 100; }**.
     *
     * **NOTE**
     *
     * After the resource handle (FD) is transferred to an AVMetadataExtractor instance, do not use the
     * resource handle
     * to perform other read and write operations, including but not limited to transferring this handle to other
     * AVPlayer, AVMetadataExtractor, AVImageGenerator, or AVTranscoder instance. Competition occurs when multiple
     * AVMetadataExtractor use the same resource handle to read and write files at the same time, resulting in
     * errors in
     * obtaining data.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop fdSrc: ?AVFileDescriptor

    /**
     * Obtains the media metadata. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<AVMetadata> } callback - Callback used to return the result, which is
     * an AVMetadata
     *     instance.
     * @throws { BusinessException } 5400102 - Operation not allowed. Returned by callback.
     * @throws { BusinessException } 5400106 - Unsupported format. Returned by callback.
     * @throws { BusinessException } 5411012 - Http cleartext traffic is not permitted.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor",
        throwexception: true
    ]
    public func fetchMetadata(callback: AsyncCallback<AVMetadata>): Unit

    /**
     * Releases this AVMetadataExtractor instance. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Returned by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit

}

/**
 * Defines the audio and video metadata. Parameters that are not declared as read-only in
 * AVRecorderConfig can be used as input parameters for recording of
 * AVRecorder.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
]
public class AVMetadata {
    /**
     * Title of the album. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop album: ?String

    /**
     * Artist of the album. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop albumArtist: ?String

    /**
     * Artist of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop artist: ?String

    /**
     * Author of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop author: ?String

    /**
     * Time when the media asset is created. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop dateTime: ?String

    /**
     * Time when the media asset is created. The value is in the YYYY-MM-DD HH:mm:ss format.
     * This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop dateTimeFormat: ?String

    /**
     * Composer of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop composer: ?String

    /**
     * Duration of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop duration: ?String

    /**
     * Type or genre of the media asset.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop genre: ?String

    /**
     * Whether the media asset contains audio. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop hasAudio: ?String

    /**
     * Whether the media asset contains a video. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop hasVideo: ?String

    /**
     * MIME type of the media asset. This parameter is not supported in AVRecorder settings.
     * Some example mime types include: "video/mp4", "audio/mp4", "audio/amr-wb".
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop mimeType: ?String

    /**
     * Number of tracks of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop trackCount: ?String

    /**
     * Audio sampling rate, in Hz. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop sampleRate: ?String

    /**
     * Title of the media asset. This parameter is not supported in AVRecorder settings.
     * This parameter is read-only in the current version.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop title: ?String

    /**
     * Video height, in px. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop videoHeight: ?String

    /**
     * Video width, in px. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop videoWidth: ?String

    /**
     * Video rotation direction, in degrees.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop videoOrientation: ?String

    /**
     * HDR type of the media asset. This parameter is not supported in AVRecorder settings.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop hdrType: ?HdrType

    /**
     * Geographical location of the media asset.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop location: ?Location

    /**
     * Custom key-value mappings obtained from **moov.meta.list**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVMetadataExtractor"
    ]
    public mut prop customInfo: ?HashMap<String, String>
}

/**
 * Enumerates the HDR types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum HdrType {
    /**
     * No HDR.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AvHdrTypeNone
    |
    /**
     * HDR VIVID.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AvHdrTypeVivid
    | ...
}

extend HdrType <: ToString {
    /**
     * Converts the HdrType to its string representation.
     * @returns { String } A string representation of the HdrType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend HdrType <: Equatable<HdrType> {
    /**
     * Compares this HdrType with another for equality.
     * @param { HdrType } other - The HdrType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: HdrType): Bool

    /**
     * Compares this HdrType with another for inequality.
     * @param { HdrType } other - The HdrType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: HdrType): Bool
}

/**
 * Describes the state of the AVPlayer. Your application can proactively obtain the AVPlayer state through the
 * **state** property or obtain the reported AVPlayer state by subscribing to the **stateChange** event. For details
 * about the rules for state transition, see Audio Playback.
 *
 * This enum is a Cangjie-specific type-safe alternative to the ArkTS union type **AVPlayerState**, which is
 * composed of string literals. Each member maps to the ArkTS string literal of the same semantics.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVPlayer"
]
public enum AVPlayerState {
    /**
     * The AVPlayer enters this state after createAVPlayer(callback: AsyncCallback<AVPlayer>) or reset() is called, corresponding to the ArkTS
     * string literal **idle**.
     * In case createAVPlayer(callback: AsyncCallback<AVPlayer>) is used, all properties are set to their default values.
     * In case reset() is called, the **url**, **fdSrc**, or **dataSrc** property and the **loop** property are
     * reset, and other properties are retained.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Idle
    |
    /**
     * The AVPlayer enters this state after the **url** or **fdSrc** property is set in the idle state,
     * corresponding to the ArkTS string literal **initialized**. In this case, you can configure static
     * properties such as the window and audio.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Initialized
    |
    /**
     * The AVPlayer enters this state when prepare() is called in the initialized state, corresponding to the
     * ArkTS string literal **prepared**. In this case, the playback engine has prepared the resources.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Prepared
    |
    /**
     * The AVPlayer enters this state when play() is called in the prepared, paused, or completed state,
     * corresponding to the ArkTS string literal **playing**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Playing
    |
    /**
     * The AVPlayer enters this state when pause() is called in the playing state, corresponding to the ArkTS
     * string literal **paused**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Paused
    |
    /**
     * The AVPlayer enters this state when a media asset finishes playing and loop playback is not set
     * (no **loop = true**), corresponding to the ArkTS string literal **completed**. In this case, if play() is
     * called, the AVPlayer enters the playing state and replays the media asset; if stop() is called, the AVPlayer
     * enters the stopped state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Completed
    |
    /**
     * The AVPlayer enters this state when stop() is called in the prepared, playing, paused, or completed state,
     * corresponding to the ArkTS string literal **stopped**. In this case, the playback engine retains the
     * properties but releases the memory resources. You can call prepare() to prepare the resources again, call
     * reset() to reset the properties, or call release() to destroy the playback engine.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Stopped
    |
    /**
     * The AVPlayer enters this state when release() is called, corresponding to the ArkTS string literal
     * **released**. The playback engine associated with the AVPlayer instance is destroyed, and the playback
     * process ends. This is the final state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Released
    |
    /**
     * The AVPlayer enters this state when an irreversible error occurs in the playback engine, corresponding to
     * the ArkTS string literal **error**. You can call reset() to reset the properties or call release() to
     * destroy the playback engine. For details about the error codes, see Media Error Codes.
     *
     * **NOTE**
     *
     * Distinguishing the error state from the onError event:
     *
     * 1. When the AVPlayer enters the error state, the onError event is triggered. You can obtain the
     * detailed error information through this event.
     * 2. When the AVPlayer enters the error state, the playback service stops. This requires the client to
     * design a fault tolerance mechanism to call reset() or release().
     * 3. The client receives the onError event but the AVPlayer does not enter the error state. This
     * situation occurs due to either of the following reasons:
     * Cause 1: The client calls an API in an incorrect state or passes in an incorrect parameter, and the
     * AVPlayer intercepts the call. If this is the case, the client must correct its code logic.
     * Cause 2: A stream error is detected during playback. As a result, the container and decoding are abnormal
     * for a short period of time, but continuous playback and playback control operations are not affected. If
     * this is the case, the client does not need to design a fault tolerance mechanism.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    Error
    | ...
}

extend AVPlayerState <: ToString {
    /**
     * Converts the AVPlayerState to its string representation.
     * @returns { String } A string representation of the AVPlayerState.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public func toString(): String
}

extend AVPlayerState <: Equatable<AVPlayerState> {
    /**
     * Compares this AVPlayerState with another for equality.
     * @param { AVPlayerState } other - The AVPlayerState to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public operator func ==(other: AVPlayerState): Bool

    /**
     * Compares this AVPlayerState with another for inequality.
     * @param { AVPlayerState } other - The AVPlayerState to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public operator func !=(other: AVPlayerState): Bool
}

/**
 * Defines the type of the callback invoked to report the video size change.
 */
public type OnVideoSizeChangeHandler = Callback2Argument<Int32, Int32>

/**
 * Defines the type of the callback invoked to report the track selection change.
 */
public type OnTrackChangeHandler = Callback2Argument<Int32, Bool>

/**
 * Defines the type of the callback invoked to report the buffering update.
 */
public type OnBufferingUpdateHandler = Callback2Argument<BufferingInfoType, Int32>

/**
 * Defines the type of the callback invoked to report the AVPlayer state change.
 */
public type OnAVPlayerStateChangeHandle = Callback2Argument<AVPlayerState, StateChangeReason>

/**
 * Defines the type of the callback invoked to report the playback rate change completion.
 */
public type OnPlaybackRateDone = Callback1Argument<Float64>

/**
 * AVPlayer is a playback management class. It provides APIs to manage and play media assets. Before calling any API
 * in AVPlayer, you must use
 * createAVPlayer(callback: AsyncCallback<AVPlayer>) to create
 * an AVPlayer instance.
 *
 * When using the AVPlayer instance, you are advised to register the following callbacks to proactively obtain status
 * changes: onStateChange:
 * listens for AVPlayer state changes. onError:
 * listens for error events.
 *
 * Applications must properly manage AVPlayer instances according to their specific needs, creating and freeing them
 * when necessary. Holding too many AVPlayer instances can lead to high memory usage, and in some cases, the system
 * might terminate applications to free up resources.
 *
 * For details about the audio and video playback demo, see
 * Audio Playback and
 * Video Playback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVPlayer"
]
public class AVPlayer {
    /**
     * Prepares for audio and video playback. This API can be called only when the AVPlayer is in the
     * initialized state.
     * The state changes can be detected by subscribing to the
     * stateChange event. This
     * API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400106 - Unsupported format. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func prepare(callback: AsyncCallback<Unit>): Unit

    /**
     * Starts to play an audio and video asset. This API can be called only when the AVPlayer is in the
     * prepared, paused,
     * or completed state. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func play(callback: AsyncCallback<Unit>): Unit

    /**
     * Pauses audio and video playback. This API can be called only when the AVPlayer is in the playing state.
     * This API
     * uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func pause(callback: AsyncCallback<Unit>): Unit

    /**
     * Stops audio and video playback. This API can be called only when the AVPlayer is in the prepared,
     * playing, paused,
     * or completed state. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func stop(callback: AsyncCallback<Unit>): Unit

    /**
     * Resets audio and video playback. This API can be called only when the AVPlayer is in the initialized, prepared,
     * playing, paused, completed, stopped, or error state. This API uses an asynchronous callback to return
     * the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func reset(callback: AsyncCallback<Unit>): Unit

    /**
     * Releases the playback resources. This API can be called when the AVPlayer is in any state except released. This
     * API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit

    /**
     * Seeks to the specified playback position. This API can be called only when the AVPlayer is in the prepared,
     * playing, paused, or completed state. You can check whether the seek operation takes effect by subscribing
     * to the
     * onSeekDone event.
     *
     * > **NOTE**
     * >
     * > **seek** is supported in live streaming scenarios.
     *
     * @param { Int32 } timeMs - Position to seek to, in ms. The value range is
     *     0, [duration].<br>When the seek
     *     mode is SeekContinuous, you can set this parameter to **-1**
     *     to end the **SeekContinuous** mode.
     * @param { ?SeekMode } [mode] - Seek mode based on the video I frame. The default value is **SeekPrevSync**.
     *     **Set this parameter only for video playback.**
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func seek(timeMs: Int32, mode!: ?SeekMode = None): Unit

    /**
     * Sets the playback volume. This API can be called only when the AVPlayer is in the prepared, playing, paused, or
     * completed state. You can check whether the volume setting takes effect by subscribing to the
     * onVolumeChange event.
     *
     * @param { Float32 } volume - Relative volume. The value ranges from 0.00 to 1.00. The value **1.00** indicates the
     *     maximum volume (100%).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public func setVolume(volume: Float32): Unit

    /**
     * Obtains the indexes of the selected audio or video tracks. This API can be called only when the AVPlayer is in
     * the prepared, playing, or paused state. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Array<Int32>> } callback - Callback used to return the index array.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func getSelectedTracks(callback: AsyncCallback<Array<Int32>>): Unit

    /**
     * Selects a track when the AVPlayer plays multimedia resources with multiple audio or video tracks. This API uses
     *     an asynchronous callback to return the result.
     *
     * @param { Int32 } index - Index of the track. You can call
     *     getTrackDescription to obtain all track information
     *     MediaDescription of the current resource.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @param { ?SwitchMode } [mode] - Video track mode. The default mode is **Smooth**. This parameter takes
     *     effect only
     *     for DASH/HLS network stream video track switching.<br>HLS network stream video is supported.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func selectTrack(index: Int32, callback: AsyncCallback<Unit>, mode!: ?SwitchMode = None): Unit

    /**
     * Deselects the specified track when the AVPlayer plays multimedia resources with multiple audio or video tracks.
     * This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } index - Track index, which is obtained from
     *     MediaDescription by calling
     *     getTrackDescription.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func deselectTrack(index: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Adds an external subtitle to a video based on the URL. Currently, the external subtitle must be set after
     * **fdSrc** of the video resource is set in an AVPlayer instance. This API uses an asynchronous callback to return
     *     the result.
     *
     * @param { String } url - Address of the external subtitle file.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func addSubtitleFromUrl(url: String, callback: AsyncCallback<Unit>): Unit

    /**
     * Obtains the audio and video track information. This API can be called only when the AVPlayer is in the
     * prepared, playing, or paused state. To obtain information about all audio and video tracks, this API must
     * be called after the data loading callback is triggered. This API uses an asynchronous callback to return
     * the result.
     *
     * @param { AsyncCallback<Array<MediaDescription>> } callback - Callback used to return the result. If
     *     the operation is successful, **err** is **undefined** and **data** is the MediaDescription array
     *     obtained; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func getTrackDescription(callback: AsyncCallback<Array<MediaDescription>>): Unit

    /**
     * Obtains the playback information. This API can be called only when the AVPlayer is in the prepared, playing,
     * or paused state. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<PlaybackInfo> } callback - Callback used to return the playback
     *     information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public func getPlaybackInfo(callback: AsyncCallback<PlaybackInfo>): Unit

    /**
     * Sets a playback strategy. This API can be called only when the AVPlayer is in the initialized state. This API
     *     uses an asynchronous callback to return the result.
     *
     * @param { PlaybackStrategy } strategy - Playback strategy.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func setPlaybackStrategy(strategy: PlaybackStrategy, callback: AsyncCallback<Unit>): Unit

    /**
     * Mutes or unmutes the audio. This API also supports whether to display the video
     * image. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only when the AVPlayer is in the prepared, playing, paused, or completed state.
     *
     * @param { MediaType } mediaType - Media type.<br>Only **MediaTypeAud** is supported.
     * **MediaTypeVid** is supported.
     * @param { Bool } muted - Specifies whether to mute or unmute the audio. **true** to mute,
     *     **false** otherwise. Also specifies whether to disable or enable the video image.
     *     **true** to disable, false otherwise.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func setMediaMuted(mediaType: MediaType, muted: Bool, callback: AsyncCallback<Unit>): Unit

    /**
     * URL of the media asset. It can be set only when the AVPlayer is in the idle state.
     *
     * Supported video formats: MP4, MPEG-TS, and MKV.
     *
     * Supported audio formats: M4A, AAC, MP3, OGG, WAV, FLAC, AMR, and APE.
     *
     * **Example of supported URLs**:
     *
     * 1. FD: fd://xx
     *
     * !
     *
     * 2. HTTP: http://xx
     * 3. HTTPS: https://xx
     * 4. HLS: http://xx or https://xx
     *
     * **NOTE**
     *
     * - To set the playback URL, you need to declare the
     * ohos.permission.INTERNET
     * permission. The related error code is
     * 201 Permission Denied.
     * - After the resource handle (FD) is transferred to an AVPlayer instance, do not use the resource handle to
     * perform other read and write operations, including but not limited to transferring this handle to
     * other AVPlayer,
     * AVMetadataExtractor, AVImageGenerator, or AVTranscoder instance. Competition occurs when multiple AVPlayers use
     * the same resource handle to read and write files at the same time, resulting in errors in obtaining data.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop url: ?String

    /**
     * FD of the media asset. It can be set only when the AVPlayer is in the idle state.
     *
     * **Use scenario**: This property is required when media assets of an application are continuously stored in a
     * file.
     *
     * The video formats MP4, MPEG-TS, and MKV are supported.
     *
     * The audio formats M4A, AAC, MP3, OGG, WAV, FLAC, AMR, and APE are supported.
     *
     * Assume that a media file that stores continuous assets consists of the following:
     *
     * Video 1 (address offset: 0, byte length: 100)
     *
     * Video 2 (address offset: 101; byte length: 50)
     *
     * Video 3 (address offset: 151; byte length: 150)
     *
     * 1. To play video 1: AVFileDescriptor { fd = resource handle; offset = 0; length = 100; }
     * 2. To play video 2: AVFileDescriptor { fd = resource handle; offset = 101; length = 50; }
     * 3. To play video 3: AVFileDescriptor { fd = resource handle; offset = 151; length = 150; }
     *
     * To play an independent media file, use **src=fd://xx**.
     *
     * **NOTE**
     *
     * WebM is no longer supported.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop fdSrc: ?AVFileDescriptor

    /**
     * Descriptor of a streaming media asset. It can be set only when the AVPlayer is in the idle state.
     *
     * **Use scenario**: An application plays a file that has been downloaded from a remote source and saved locally.
     * When the application has not yet downloaded the complete audio or video resources, it can start playing the data
     * that has already been retrieved. By writing the retrieved data to a local file and simultaneously reading from
     * that file, the application can achieve the capability of playing while caching.
     *
     * The video formats MP4, MPEG-TS, and MKV are supported.
     *
     * The audio formats M4A, AAC, MP3, OGG, WAV, FLAC, AMR, and APE are supported.
     *
     * A user is obtaining an audio and video file from a remote server and wants to play the downloaded file content.
     * To implement this scenario, do as follows:
     *
     * 1. Obtain the total file size, in bytes. If the total size cannot be obtained, set **fileSize** to **-1**.
     * 2. Implement the **callback** to fill in data. If **fileSize** is **-1**, the format of **callback** is
     *     **callback(buffer, length)**, and the AVPlayer obtains data in sequence; otherwise, the format is
     *     **callback(buffer, length, pos)**, and the AVPlayer seeks and obtains data in the required positions.
     * 3. Set **AVDataSrcDescriptor {fileSize = size, callback = func}**.
     *
     * **NOTE**
     *
     * WebM is no longer supported.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop dataSrc: ?AVDataSrcDescriptor

    /**
     * Whether to loop playback. **true** to loop, **false** otherwise. The default value is **false**. It is
     * a dynamic
     * property
     *
     * and can be set only when the AVPlayer is in the prepared, playing, paused, or completed state.
     *
     * This setting is not supported in live mode.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop loop: Bool

    /**
     * Audio interruption mode. The default value is **ShareMode**. It is a dynamic property
     *
     * and can be set only when the AVPlayer is in the prepared, playing, paused, or completed state.
     *
     * To take effect, this property must be set before play() is called for the first time.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop audioInterruptMode: ?InterruptMode

    /**
     * Audio renderer information. If the media source contains videos, the default value of **usage** is
     * **StreamUsageMovie**. Otherwise, the default value of **usage** is **StreamUsageMusic**. The default value
     * of **rendererFlags** is 0. If the default value of **usage** does not meet the requirements, configure
     * AudioRendererInfo.
     *
     * This parameter can be set only when the AVPlayer is in the initialized state.
     *
     * To take effect, this property must be set before prepare() is called for the first time.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop audioRendererInfo: ?AudioRendererInfo

    /**
     * Current video playback position, in ms. It can be used as a query parameter when the AVPlayer is in
     * the prepared,
     * playing, paused, or completed state.
     *
     * The value **-1** indicates an invalid value.
     *
     * In live mode, **-1** is returned by default.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public prop currentTime: Int32

    /**
     * Video duration, in ms. It can be used as a query parameter when the AVPlayer is in the prepared,
     * playing, paused,
     * or completed state.
     *
     * The value **-1** indicates an invalid value.
     *
     * In live mode, **-1** is returned by default.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public prop duration: Int32

    /**
     * AVPlayer state. It can be used as a query parameter when the AVPlayer is in any state.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public prop state: AVPlayerState

    /**
     * Video window ID. By default, there is no video window.
     *
     * This property can be set for the first time only when the AVPlayer is in the initialized state.
     *
     * It can be updated when the AVPlayer is in the prepared, playing, paused, completed, or stopped state. After the
     * reset, the video is played in the new window.
     *
     * **Use scenario**: It is used to render the window for video playback (not involved in audio-only playback
     * scenarios).
     *
     * Create a surface ID through XComponent.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop surfaceId: ?String

    /**
     * Video width, in px. It can be used as a query parameter when the AVPlayer is in the prepared, playing,
     * paused, or
     * completed state.
     *
     * The value **0** indicates an invalid value.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public prop width: Int32

    /**
     * Video height, in px. It can be used as a query parameter when the AVPlayer is in the prepared, playing, paused,
     * or completed state.
     *
     * The value **0** indicates an invalid value.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public prop height: Int32

    /**
     * Video scale type. The default value is **VideoScaleTypeFit**. It is a dynamic property
     *
     * and can be set only when the AVPlayer is in the prepared, playing, paused, or completed state.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public mut prop videoScaleType: ?VideoScaleType

    /**
     * Sets the bitrate for the streaming media. This API is valid only for HLS/DASH streams. By default, the AVPlayer
     * selects a proper bitrate based on the network connection speed. This API can be called only when the
     * AVPlayer is
     * in the prepared, playing, paused, or completed state. You can check whether the setting takes effect by
     * subscribing to the bitrateDone event.
     *
     * @param { Int32 } bitrate - Bitrate to set. You can obtain the available bitrates of the current HLS/DASH
     * stream by
     *     subscribing to the
     *     availableBitrates
     *     event. If the bitrate to set is not in the list of the available bitrates, the AVPlayer selects from
     * the list
     *     the bitrate that is closed to the bitrate to set. If the length of the available bitrate list obtained
     *     through the event is 0, no bitrate can be set and the **bitrateDone** callback will not be triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer"
    ]
    public func setBitrate(bitrate: Int32): Unit

    /**
     * Subscribes to the event to check whether the volume is successfully set.
     *
     * @param { Callback1Argument<Float32> } callback - Callback invoked when the event is triggered.
     *     It reports the effective volume.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onVolumeChange(callback: Callback1Argument<Float32>): Unit

    /**
     * Subscribes to the event that indicates the end of the stream being played. If #loop = true is set,
     * the AVPlayer seeks to the beginning of the stream and plays the stream again. If loop is not set,
     * the completed state is reported through the #stateChange event.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onEndOfStream(callback: Callback0Argument): Unit

    /**
     * Subscribes to the event to check whether the seek operation takes effect.
     *
     * @param { Callback1Argument<Int32> } callback - Callback invoked when the event is triggered.
     *     It reports the time position requested by the user.
     *     For video playback, #SeekMode may cause the actual position to be different from that
     *     requested by the user.The exact position can be obtained from the currentTime attribute. The time
     *     in this callback only means that the requested seek operation is complete.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onSeekDone(callback: Callback1Argument<Int32>): Unit

    /**
     * Subscribes to the event to check whether the bit rate is successfully set.
     *
     * @param { Callback1Argument<Int32> } callback - Callback invoked when the event is triggered.
     *     It reports the effective bit rate.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onBitrateDone(callback: Callback1Argument<Int32>): Unit

    /**
     * Subscribes to playback position changes. It is used to refresh the current position of the progress bar.
     * By default, this event is reported every 100 ms. However, it is reported immediately upon
     * a successful seek operation.
     *
     * @param { Callback1Argument<Int32> } callback - Callback used to return the current time.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onTimeUpdate(callback: Callback1Argument<Int32>): Unit

    /**
     * Subscribes to media asset duration changes. It is used to refresh the length of the progress bar. By
     * default, this event is reported once in the prepared state. However, it can be repeatedly reported for
     * special streams that trigger duration changes. The **'durationUpdate'** event is not supported in live mode.
     *
     * @param { Callback1Argument<Int32> } callback - Callback used to return the resource duration.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onDurationUpdate(callback: Callback1Argument<Int32>): Unit

    /**
     * Subscribes to the event that indicates rendering starts for the first frame. This subscription is
     * supported only in video playback scenarios. This event only means that the playback service sends
     * the first frame to the display module. The actual rendering effect depends on the rendering performance
     * of the display service.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onStartRenderFrame(callback: Callback0Argument): Unit

    /**
     * Subscribes to the audio interruption event. When multiple audio and video assets are played at the same
     * time, this event is triggered based on the audio interruption mode #InterruptMode. The application needs to
     * perform corresponding processing based on different audio interruption events.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onAudioInterrupt(callback: Callback1Argument<InterruptEvent>): Unit

    /**
     * Register listens for available bitrate list collect completed events for HLS protocol stream playback.
     * This event will be reported after the #prepare called.
     *
     * @param { Callback1Argument<Array<Int32>> } callback - Callback used to listen for the playback event return
     *     available bitrate list. It returns an array that holds the available bit rates.
     *     If the array length is 0, no bit rate can be set.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onAvailableBitrates(callback: Callback1Argument<Array<Int32>>): Unit

    /**
     * Register listens for playback error events.
     *
     * @param { Callback0Argument } callback - Callback used to listen for the playback error event.
     * @throws { BusinessException } 201 - Permission denied.
     * @throws { BusinessException } 801 - Capability not supported.
     * @throws { BusinessException } 5400101 - No memory.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400104 - Time out.
     * @throws { BusinessException } 5400105 - Service died.
     * @throws { BusinessException } 5400106 - Unsupported format.
     * @throws { BusinessException } 5410002 - Seek continuous unsupported.
     * @throws { BusinessException } 5411001 - IO can not find host.
     * @throws { BusinessException } 5411002 - IO connection timeout.
     * @throws { BusinessException } 5411003 - IO network abnormal.
     * @throws { BusinessException } 5411004 - IO network unavailable.
     * @throws { BusinessException } 5411005 - IO no permission.
     * @throws { BusinessException } 5411006 - IO request denied.
     * @throws { BusinessException } 5411007 - IO resource not found.
     * @throws { BusinessException } 5411008 - IO SSL client cert needed.
     * @throws { BusinessException } 5411009 - IO SSL connect fail.
     * @throws { BusinessException } 5411010 - IO SSL server cert untrusted.
     * @throws { BusinessException } 5411011 - IO unsupported request.
     * @throws { BusinessException } 5411012 - Http cleartext traffic is not permitted.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onError(callback: Callback0Argument): Unit

    /**
     * Subscribes to audio stream output device changes and reasons. This API uses an asynchronous callback to
     * return the result.
     *
     * When subscribing to this event, you are advised to implement the player behavior when the device is
     * connected or disconnected by referring to Handling Output Device Changes Gracefully.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } callback - Callback used to return the output device
     *     descriptor of the current audio stream and the change reason.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onAudioOutputDeviceChangeWithInfo(callback: Callback1Argument<AudioStreamDeviceChangeInfo>): Unit

    /**
     * Subscribes to subtitle update events. When external subtitles exist, the system notifies the application
     * through the subscribed-to callback. An application can subscribe to only one subtitle update event. When
     * the application initiates multiple subscriptions to this event, the last subscription is applied.
     * The event is triggered when the external subtitle is updated.
     *
     * @param { Callback1Argument<SubtitleInfo> } callback - Callback invoked when the subtitle is updated.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onSubtitleUpdate(callback: Callback1Argument<SubtitleInfo>): Unit

    /**
     * Subscribes to track information update events. When the track information is updated, the system notifies
     * the application through the subscribed-to callback. An application can subscribe to only one track change
     * event. When the application initiates multiple subscriptions to this event, the last subscription is
     * applied.
     *
     * @param { Callback1Argument<Array<MediaDescription>> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onTrackInfoUpdate(callback: Callback1Argument<Array<MediaDescription>>): Unit

    /**
     * Subscribes to update events of the maximum audio level value, which is periodically reported when audio
     * resources are played.
     * The event is triggered when the amplitude changes.
     *
     * @param { Callback1Argument<Array<Float32>> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onAmplitudeUpdate(callback: Callback1Argument<Array<Float32>>): Unit

    /**
     * Subscribes to the AVPlayer state change event. The event is triggered when the AVPlayer switches from the
     * current state to the target state.
     *
     * @param { OnAVPlayerStateChangeHandle } callback - Callback invoked when the event is triggered. The callback receives the new state and the reason for the state change.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onStateChange(callback: OnAVPlayerStateChangeHandle): Unit

    /**
     * Subscribes to the video size change event. The event is triggered when the video width and height change.
     *
     * @param { OnVideoSizeChangeHandler } callback - Callback invoked when the event is triggered. The callback receives the video width and height.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onVideoSizeChange(callback: OnVideoSizeChangeHandler): Unit

    /**
     * Subscribes to the track selection change event. The event is triggered when a track is selected or deselected.
     *
     * @param { OnTrackChangeHandler } callback - Callback invoked when the event is triggered. The callback receives the track index and whether the track is selected.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onTrackChange(callback: OnTrackChangeHandler): Unit

    /**
     * Subscribes to the buffering update event. The event is triggered when the buffering status of the network stream changes.
     *
     * @param { OnBufferingUpdateHandler } callback - Callback invoked when the event is triggered. The callback receives the buffering info type and the corresponding value.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onBufferingUpdate(callback: OnBufferingUpdateHandler): Unit

    /**
     * Subscribes to the playback rate change completion event. The event is triggered when the playback rate setting is complete.
     *
     * @param { OnPlaybackRateDone } callback - Callback invoked when the event is triggered. The callback receives the playback rate that has been set.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func onPlaybackRateDone(callback: OnPlaybackRateDone): Unit

    /**
     * Unsubscribes from the event that checks whether the volume is successfully set.
     *
     * @param { ?Callback1Argument<Float32> } [callback] - Callback invoked when the event is triggered.
     *     It reports the effective volume.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **volumeChange** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offVolumeChange(callback!: ?Callback1Argument<Float32> = None): Unit

    /**
     * Unregister listens for media playback endOfStream event.
     *
     * @param { ?Callback0Argument } [callback] - Callback used to listen for the playback end of stream.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **endOfStream** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offEndOfStream(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from the event that checks whether the seek operation takes effect.
     *
     * @param { ?Callback1Argument<Int32> } [callback] - Callback invoked when the event is triggered.
     *     It reports the time position requested by the user.
     *     For video playback, SeekMode may cause the actual position to be different from that requested by the user.
     *     The exact position can be obtained from the currentTime attribute. The time in this callback
     *     only means that the requested seek operation is complete.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **seekDone** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offSeekDone(callback!: ?Callback1Argument<Int32> = None): Unit

    /**
     * Unsubscribes from the event that checks whether the bit rate is successfully set.
     *
     * @param { ?Callback1Argument<Int32> } [callback] - Callback invoked when the event is triggered.
     *     It reports the effective bit rate.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **bitrateDone** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offBitrateDone(callback!: ?Callback1Argument<Int32> = None): Unit

    /**
     * Unsubscribes from playback position changes.
     *
     * @param { ?Callback1Argument<Int32> } [callback] - Callback used to return the current time.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **timeUpdate** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offTimeUpdate(callback!: ?Callback1Argument<Int32> = None): Unit

    /**
     * Unsubscribes from media asset duration changes.
     *
     * @param { ?Callback1Argument<Int32> } [callback] - Callback used to return the resource duration.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **durationUpdate** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offDurationUpdate(callback!: ?Callback1Argument<Int32> = None): Unit

    /**
     * Unregister listens for start render video frame events.
     *
     * @param { ?Callback0Argument } [callback] - Callback used to listen for the playback event return .
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **startRenderFrame** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offStartRenderFrame(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from the audio interruption event.
     *
     * @param { ?Callback1Argument<InterruptEvent> } [callback] - Callback invoked when the event is triggered. If this
     *     parameter is specified, only the specified callback is unregistered. Otherwise, all callbacks
     *     associated with the **audioInterrupt** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit

    /**
     * Unregister listens for available bitrate list collect completed events for HLS protocol stream playback.
     * This event will be reported after the #prepare called.
     *
     * @param { ?Callback1Argument<Array<Int32>> } [callback] - Callback used to listen for the playback
     *     event return available bitrate list.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **availableBitrates** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offAvailableBitrates(callback!: ?Callback1Argument<Array<Int32>> = None): Unit

    /**
     * Unsubscribes from AVPlayer errors.
     *
     * @param { ?Callback0Argument } [callback] - Callback used to return the error code ID and
     * error message.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **error** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offError(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from audio stream output device changes and reasons. This API uses an asynchronous callback
     * to return the result.
     *
     * @param { ?Callback1Argument<AudioStreamDeviceChangeInfo> } [callback] - Callback used to return the output device
     *     descriptor of the current audio stream and the change reason. If this parameter is specified, only
     *     the specified callback is unregistered. Otherwise, all callbacks associated with the
     *     **audioOutputDeviceChangeWithInfo** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offAudioOutputDeviceChangeWithInfo(callback!: ?Callback1Argument<AudioStreamDeviceChangeInfo> = None): Unit

    /**
     * Unsubscribes from subtitle update events.
     *
     * @param { ?Callback1Argument<SubtitleInfo> } [callback] - Callback that has been registered to listen for subtitle
     *     update events. If this parameter is specified, only the specified callback is unregistered. Otherwise,
     *     all callbacks associated with the **subtitleUpdate** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offSubtitleUpdate(callback!: ?Callback1Argument<SubtitleInfo> = None): Unit

    /**
     * Unsubscribes from track information update events.
     *
     * @param { ?Callback1Argument<Array<MediaDescription>> } [callback] - Callback that has been registered to listen
     *     for track information updates. If this parameter is specified, only the specified callback is
     *     unregistered. Otherwise, all callbacks associated with the **trackInfoUpdate** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offTrackInfoUpdate(callback!: ?Callback1Argument<Array<MediaDescription>> = None): Unit

    /**
     * Unsubscribes from update events of the maximum amplitude.
     *
     * @param { ?Callback1Argument<Array<Float32>> } [callback] - Callback that has been registered to listen for amplitude
     *     updates. If this parameter is specified, only the specified callback is unregistered. Otherwise, all
     *     callbacks associated with the **amplitudeUpdate** event will be unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offAmplitudeUpdate(callback!: ?Callback1Argument<Array<Float32>> = None): Unit

    /**
     * Unsubscribes from the AVPlayer state change event.
     *
     * @param { ?OnAVPlayerStateChangeHandle } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **stateChange** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offStateChange(callback!: ?OnAVPlayerStateChangeHandle = None): Unit

    /**
     * Unsubscribes from the video size change event.
     *
     * @param { ?OnVideoSizeChangeHandler } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **videoSizeChange** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offVideoSizeChange(callback!: ?OnVideoSizeChangeHandler = None): Unit

    /**
     * Unsubscribes from the track selection change event.
     *
     * @param { ?OnTrackChangeHandler } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **trackChange** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offTrackChange(callback!: ?OnTrackChangeHandler = None): Unit

    /**
     * Unsubscribes from the buffering update event.
     *
     * @param { ?OnBufferingUpdateHandler } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **bufferingUpdate** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offBufferingUpdate(callback!: ?OnBufferingUpdateHandler = None): Unit

    /**
     * Unsubscribes from the playback rate change completion event.
     *
     * @param { ?OnPlaybackRateDone } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **playbackRateDone** event will be
     *     unregistered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVPlayer",
        throwexception: true
    ]
    public func offPlaybackRateDone(callback!: ?OnPlaybackRateDone = None): Unit

}

/**
 * Describes the value type of a media description or playback info entry. This enum is a Cangjie-specific
 * type-safe alternative to the ArkTS **Object** value type used in index-signature interfaces such as
 * MediaDescription and PlaybackInfo.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum ValueType {
    /**
     * Indicates that the value is a 32-bit integer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    INT(Int32)
    |
    /**
     * Indicates that the value is a 64-bit integer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    INT64(Int64)
    |
    /**
     * Indicates that the value is a double-precision floating-point number.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    DOUBLE(Float64)
    |
    /**
     * Indicates that the value is a string.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    STRING(String)
    | ...
}

extend ValueType <: ToString {
    /**
     * Converts the ValueType to its string representation.
     * @returns { String } A string representation of the ValueType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend ValueType <: Equatable<ValueType> {
    /**
     * Compares this ValueType with another for equality.
     * @param { ValueType } other - The ValueType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: ValueType): Bool

    /**
     * Compares this ValueType with another for inequality.
     * @param { ValueType } other - The ValueType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: ValueType): Bool
}

/**
 * Provides the container definition for media description key-value pairs. Each entry is a key-value pair,
 * and the key is defined in MediaDescriptionKey.
 *
 * This type is the Cangjie alternative to the ArkTS index-signature interface **MediaDescription**
 * ([key: string]: Object).
 */
public type MediaDescription = HashMap<String, ValueType>

/**
 * Provides player statistic info. Each entry is a key-value pair, and the key is defined in PlaybackInfoKey.
 *
 * This type is the Cangjie alternative to the ArkTS index-signature interface **PlaybackInfo**
 * (Record<string, Object>).
 */
public type PlaybackInfo = HashMap<PlaybackInfoKey, ValueType>

/**
 * Enumerates the playback description keys.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum PlaybackInfoKey {
    /**
     * IP address of the server. The corresponding key value type is string.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    ServerIpAddress
    |
    /**
     * Average download rate. The corresponding key value type is number, measured in bit/s.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AvgDownloadRate
    |
    /**
     * Download rate in one second. The corresponding key value type is number, measured in bit/s.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    DownloadRate
    |
    /**
     * Download status. The corresponding key value type is number. The value **1** means that the downloaded is in
     * progress, and **0** means that the download is complete.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    IsDownloading
    |
    /**
     * Duration that the cached data can be played. The corresponding key value type is number, measured in seconds.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    BufferDuration
    | ...
}

extend PlaybackInfoKey <: ToString {
    /**
     * Converts the PlaybackInfoKey to its string representation.
     * @returns { String } A string representation of the PlaybackInfoKey.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend PlaybackInfoKey <: Equatable<PlaybackInfoKey> {
    /**
     * Compares this PlaybackInfoKey with another for equality.
     * @param { PlaybackInfoKey } other - The PlaybackInfoKey to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: PlaybackInfoKey): Bool

    /**
     * Compares this PlaybackInfoKey with another for inequality.
     * @param { PlaybackInfoKey } other - The PlaybackInfoKey to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: PlaybackInfoKey): Bool
}

/**
 * Enumerates the buffering event types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum BufferingInfoType {
    /**
     * Buffering starts. When this event is triggered, the player pauses the playback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    BufferingStart
    |
    /**
     * Buffering ends. When this event is triggered, the player resumes the playback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    BufferingEnd
    |
    /**
     * Buffering percentage. You can use this event to monitor the buffering status.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    BufferingPercent
    |
    /**
     * Estimated duration, in ms, that the buffered data can be played. This event is triggered once the data change
     * amount in the buffer exceeds 500 ms. You can use this event to develop a progress bar.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CachedDuration
    | ...
}

extend BufferingInfoType <: ToString {
    /**
     * Converts the BufferingInfoType to its string representation.
     * @returns { String } A string representation of the BufferingInfoType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend BufferingInfoType <: Equatable<BufferingInfoType> {
    /**
     * Compares this BufferingInfoType with another for equality.
     * @param { BufferingInfoType } other - The BufferingInfoType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: BufferingInfoType): Bool

    /**
     * Compares this BufferingInfoType with another for inequality.
     * @param { BufferingInfoType } other - The BufferingInfoType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: BufferingInfoType): Bool
}

/**
 * Provides preferred playback settings for player.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public class PlaybackStrategy {
    /**
     * Choose a stream with width close to it.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredWidth: ?UInt32

    /**
     * Choose a stream with height close to it.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredHeight: ?UInt32

    /**
     * Chooses a preferred buffer duration.
     *
     * <p>The preferred buffer duration in the playback policy, is used to set the buffer size. For details,
     * see Online Video Frame Freezing Optimization Practice.</p>
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredBufferDuration: ?UInt32

    /**
     * If true, the player should choose HDR stream if exist.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredHdr: ?Bool

    /**
     * mute the specified media stream when playing.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop mutedMediaType: ?MediaType

    /**
     * Audio language.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredAudioLanguage: ?String

    /**
     * Subtitle language.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop preferredSubtitleLanguage: ?String

    /**
     * Constructs a PlaybackStrategy.
     *
     * @param { ?UInt32 } [preferredWidth] - Preferred stream width.
     * @param { ?UInt32 } [preferredHeight] - Preferred stream height.
     * @param { ?UInt32 } [preferredBufferDuration] - Preferred buffer duration.
     * @param { ?Bool } [preferredHdr] - Whether to prefer an HDR stream if exists.
     * @param { ?MediaType } [mutedMediaType] - Media type to mute during playback.
     * @param { ?String } [preferredAudioLanguage] - Preferred audio language.
     * @param { ?String } [preferredSubtitleLanguage] - Preferred subtitle language.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public init(
        preferredWidth!: ?UInt32 = None,
        preferredHeight!: ?UInt32 = None,
        preferredBufferDuration!: ?UInt32 = None,
        preferredHdr!: ?Bool = None,
        mutedMediaType!: ?MediaType = None,
        preferredAudioLanguage!: ?String = None,
        preferredSubtitleLanguage!: ?String = None
    )
}

/**
 * Provides subtitle information. When a subtitle update event is subscribed to, the information about the
 * external subtitle is returned through a callback.
 * Can be synchronized to the time reported by AVPlayer#timeUpdate event
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public class SubtitleInfo {
    /**
     * Duration of the text to be displayed, as milliseconds.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop duration: ?Int32

    /**
     * Display start time of the text, as milliseconds.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop startTime: ?Int32

    /**
     * Text information of current update event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop text: ?String
}

/**
 * Enumerates the AVRecorder states. This enum is a Cangjie-specific type-safe alternative to the ArkTS
 * union type **AVRecorderState**.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public enum AVRecorderState {
    /**
     * The AVRecorder enters this state after createAVRecorder() is called, corresponding to the ArkTS
     * string literal **idle**. In this case, you can configure static properties such as the profile.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Idle
    |
    /**
     * The AVRecorder enters this state when prepare() is called in the idle state, corresponding to the
     * ArkTS string literal **prepared**. In this case, the recording engine has prepared the resources.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Prepared
    |
    /**
     * The AVRecorder enters this state when start() is called in the prepared state, corresponding to the
     * ArkTS string literal **started**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Started
    |
    /**
     * The AVRecorder enters this state when pause() is called in the started state, corresponding to the
     * ArkTS string literal **paused**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Paused
    |
    /**
     * The AVRecorder enters this state when stop() is called in the started or paused state, corresponding
     * to the ArkTS string literal **stopped**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Stopped
    |
    /**
     * The AVRecorder enters this state when release() is called, corresponding to the ArkTS string literal
     * **released**. The recording engine associated with the AVRecorder instance is destroyed, and the
     * recording process ends. This is the final state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Released
    |
    /**
     * The AVRecorder enters this state when an irreversible error occurs in the recording engine,
     * corresponding to the ArkTS string literal **error**. You can call reset() to reset the properties or
     * call release() to destroy the recording engine.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    Error
    | ...
}

extend AVRecorderState <: ToString {
    /**
     * Converts the AVRecorderState to its string representation.
     * @returns { String } A string representation of the AVRecorderState.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func toString(): String
}

extend AVRecorderState <: Equatable<AVRecorderState> {
    /**
     * Compares this AVRecorderState with another for equality.
     * @param { AVRecorderState } other - The AVRecorderState to compare with.
     * @returns { Bool } True if both states are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func ==(other: AVRecorderState): Bool

    /**
     * Compares this AVRecorderState with another for inequality.
     * @param { AVRecorderState } other - The AVRecorderState to compare with.
     * @returns { Bool } True if both states are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func !=(other: AVRecorderState): Bool
}

/**
 * Defines the type of the callback invoked to report the AVRecorder state change.
 */
public type OnAVRecorderStateChangeHandler = Callback2Argument<AVRecorderState, StateChangeReason>

/**
 * AVRecorder is a class for audio and video recording management. It provides APIs to record media assets. Before
 * calling any API in AVRecorder, you must use
 * createAVRecorder() to
 * create an AVRecorder instance.
 *
 * For details about the audio and video recording demo, see
 * Audio Recording and
 * Video Recording.
 *
 * > **NOTE**
 * >
 * > > To use the camera to record videos, the camera module is required. For details about how to use the APIs
 * > provided by the camera module, see Camera Management.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public class AVRecorder {
    /**
     * Sets audio and video recording parameters. This API uses an asynchronous callback to return the result.
     *
     * @param { AVRecorderConfig } config - Audio and video recording parameters to set.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 201 - Permission denied. Return by callback.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        permission: "ohos.permission.MICROPHONE",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func prepare(config: AVRecorderConfig, callback: AsyncCallback<Unit>): Unit

    /**
     * Obtains the real-time configuration of this AVRecorder. This API uses an asynchronous callback to return the
     * result.
     *
     * This API can be called only after
     * prepare() is called.
     *
     * @param { AsyncCallback<AVRecorderConfig> } callback - Callback used to return the result. If
     * the operation is
     *     successful, **err** is **undefined** and **data** is the real-time configuration obtained;
     *     otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func getAVRecorderConfig(callback: AsyncCallback<AVRecorderConfig>): Unit

    /**
     * Obtains the surface required for recording. This API uses an asynchronous callback to return the result.
     *
     * The caller obtains the surface buffer from this surface and fills in the corresponding video data.
     *
     * Note that the video data must carry the timestamp (in ns) and buffer size, and the start time of the timestamp
     * must be based on the system startup time.
     *
     * This API can be called only after the
     * prepare() API is
     * called.
     *
     * @param { AsyncCallback<String> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined** and **data** is the surface ID obtained; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func getInputSurface(callback: AsyncCallback<String>): Unit

    /**
     * Updates the video rotation angle, in degrees. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the prepare() event
     * is triggered and before the start() API is called.
     *
     * @param { Int32 } rotation - Rotation angle, which can only be 0, 90, 180, or 270 degrees.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func updateRotation(rotation: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Starts video recording. This API uses an asynchronous callback to return the result.
     *
     * For audio-only recording, this API can be called only after the
     * prepare() API is
     * called. For video-only recording, this API can be called only after the
     * getInputSurface() API is called.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func start(callback: AsyncCallback<Unit>): Unit

    /**
     * Pauses video recording. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the start() API
     * is called. You can call resume() to resume
     * recording.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func pause(callback: AsyncCallback<Unit>): Unit

    /**
     * Resumes video recording. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the pause() API
     * is called.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func resume(callback: AsyncCallback<Unit>): Unit

    /**
     * Stops video recording. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the start() or
     * pause() API is called.
     *
     * For audio-only recording, you can call
     * prepare() again for re
     * -recording. For video-only recording or audio and video recording, you can call
     * prepare() and
     * getInputSurface() again for re-
     * recording.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func stop(callback: AsyncCallback<Unit>): Unit

    /**
     * Resets audio and video recording. This API uses an asynchronous callback to return the result.
     *
     * For audio-only recording, you can call
     * prepare() again for re
     * -recording. For video-only recording or audio and video recording, you can call
     * prepare() and
     * getInputSurface() again for re-
     * recording.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operate not permit. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func reset(callback: AsyncCallback<Unit>): Unit

    /**
     * Releases the audio and video recording resources. This API uses an asynchronous callback to return the result.
     *
     * After the resources are released, you can no longer perform any operation on the AVRecorder instance.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit

    /**
     * Obtains the maximum amplitude of the current audio capturer. This API uses an asynchronous callback to
     * return the
     * result.
     *
     * This API can be called only after the
     * prepare() API is
     * called. If this API is called after stop() is
     * successfully called, an error is reported.
     *
     * The return value is the maximum amplitude within the duration from the time the maximum amplitude is obtained
     * last time to the current time. For example, if you have obtained the maximum amplitude at 1s and you call this
     * API again at 2s, then the return value is the maximum amplitude within the duration from 1s to 2s.
     *
     * @param { AsyncCallback<Int32> } callback - Callback used to return the result. If the operation
     * is successful,
     *     **err** is **undefined** and **data** is the maximum amplitude obtained; otherwise, **err** is an error
     *     object.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func getAudioCapturerMaxAmplitude(callback: AsyncCallback<Int32>): Unit

    /**
     * Obtains available encoders. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Array<EncoderInfo>> } callback - Callback used to return the result. If
     * the operation is
     *     successful, **err** is **undefined** and **data** is the available encoders obtained; otherwise, **err** is
     *     an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func getAvailableEncoder(callback: AsyncCallback<Array<EncoderInfo>>): Unit

    /**
     * Obtains the information about the current audio capturer. This API uses an asynchronous callback to return
     * the result.
     *
     * This API can be called only after the prepare() API is called. If this API is called after stop()
     * is successfully called, an error is reported.
     *
     * @param { AsyncCallback<AudioCapturerChangeInfo> } callback - Callback used to return the result. If
     * the operation is
     *     successful, **err** is **undefined** and **data** is the AudioCapturerChangeInfo object obtained;
     *     otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func getCurrentAudioCapturerInfo(callback: AsyncCallback<AudioCapturerChangeInfo>): Unit

    /**
     * Subscribes to AVRecorder errors. This event is used only for error prompt and does not require the user to
     * stop recording control. If the AVRecorderState is also switched to error, call reset() or release()
     * to exit the recording.
     *
     * An application can subscribe to only one AVRecorder error event. When the application initiates multiple
     * subscriptions to this event, the last subscription is applied.
     * This event is triggered when an error occurs during recording.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 201 - Permission denied.
     * @throws { BusinessException } 801 - Capability not supported.
     * @throws { BusinessException } 5400101 - No memory.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400103 - I/O error.
     * @throws { BusinessException } 5400104 - Time out.
     * @throws { BusinessException } 5400105 - Service died.
     * @throws { BusinessException } 5400106 - Unsupported format.
     * @throws { BusinessException } 5400107 - Audio interrupted.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func onError(callback: Callback0Argument): Unit

    /**
     * Subscribes to the AVRecorder state change event. The event is triggered when the AVRecorder switches from the current state to the target state.
     *
     * @param { OnAVRecorderStateChangeHandler } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400105 - Service died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func onStateChange(callback: OnAVRecorderStateChangeHandler): Unit

    /**
     * Subscribes to audio capturer change events. The event is triggered when the audio capturer configuration changes.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400105 - Service died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder",
        throwexception: true
    ]
    public func onAudioCapturerChange(callback: Callback1Argument<AudioCapturerChangeInfo>): Unit

    /**
     * Unsubscribes from AVRecorder errors. After the unsubscription,
     * your application can no longer receive AVRecorder errors.
     *
     * @param { ?Callback0Argument } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **error** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func offError(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from the AVRecorder state change event.
     *
     * @param { ?OnAVRecorderStateChangeHandler } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **stateChange** event will be
     *     unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func offStateChange(callback!: ?OnAVRecorderStateChangeHandler = None): Unit

    /**
     * Unsubscribes from audio capturer change events.
     *
     * @param { ?Callback1Argument<AudioCapturerChangeInfo> } [callback] - Callback invoked when the event is triggered.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **audioCapturerChange** event will be
     *     unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfo> = None): Unit

    /**
     * AVRecorder state. It can be used as a query parameter when the AVRecorder is in any state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public prop state: AVRecorderState

}

/**
 * Provides the geographical location definitions for media resources.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public class Location {
    /**
     * Latitude.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop latitude: Float64

    /**
     * Longitude.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public mut prop longitude: Float64
}

/**
 * Enumerates the video scale modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
]
public enum VideoScaleType {
    /**
     * Default mode. The video will be stretched to fit the window.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    VideoScaleTypeFit
    |
    /**
     * Maintains the video's aspect ratio, and scales to fill the shortest side of the window, with the longer side
     * cropped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    VideoScaleTypeFitCrop
    |
    /**
     * Maintains the video's aspect ratio, and scales to fill the longer side of the window, with the shorter side
     * centered and unfilled parts left black.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    VideoScaleTypeScaledAspect
    | ...
}

extend VideoScaleType <: ToString {
    /**
     * Converts the VideoScaleType to its string representation.
     * @returns { String } A string representation of the VideoScaleType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    public func toString(): String
}

extend VideoScaleType <: Equatable<VideoScaleType> {
    /**
     * Compares this VideoScaleType with another for equality.
     * @param { VideoScaleType } other - The VideoScaleType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    public operator func ==(other: VideoScaleType): Bool

    /**
     * Compares this VideoScaleType with another for inequality.
     * @param { VideoScaleType } other - The VideoScaleType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.VideoPlayer"
    ]
    public operator func !=(other: VideoScaleType): Bool
}

/**
 * Enumerates the container format types (CFTs).
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum ContainerFormatType {
    /**
     * Video container format MP4.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftMpeg4
    |
    /**
     * Audio container format M4A.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftMpeg4a
    |
    /**
     * Audio container format MP3.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftMp3
    |
    /**
     * Audio container format WAV.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftWav
    |
    /**
     * Audio container format AMR.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftAmr
    |
    /**
     * Audio container format AAC. The default format is ADTS frame header.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    CftAac
    | ...
}

extend ContainerFormatType <: ToString {
    /**
     * Converts the ContainerFormatType to its string representation.
     * @returns { String } A string representation of the ContainerFormatType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend ContainerFormatType <: Equatable<ContainerFormatType> {
    /**
     * Compares this ContainerFormatType with another for equality.
     * @param { ContainerFormatType } other - The ContainerFormatType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: ContainerFormatType): Bool

    /**
     * Compares this ContainerFormatType with another for inequality.
     * @param { ContainerFormatType } other - The ContainerFormatType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: ContainerFormatType): Bool
}

/**
 * Enumerates the media types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum MediaType {
    /**
     * The media type is not supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeUnsupported
    |
    /**
     * Media.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeAud
    |
    /**
     * Video.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeVid
    |
    /**
     * Subtitle.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeSubtitle
    |
    /**
     * Attachment information (for example, an embedded external file).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeAttachment
    |
    /**
     * Data.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeData
    |
    /**
     * Metadata with a timestamp.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeTimedMetadata
    |
    /**
     * Auxiliary (track) information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    MediaTypeAuxiliary
    | ...
}

extend MediaType <: ToString {
    /**
     * Converts the MediaType to its string representation.
     * @returns { String } A string representation of the MediaType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend MediaType <: Equatable<MediaType> {
    /**
     * Compares this MediaType with another for equality.
     * @param { MediaType } other - The MediaType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: MediaType): Bool

    /**
     * Compares this MediaType with another for inequality.
     * @param { MediaType } other - The MediaType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: MediaType): Bool
}

/**
 * Enumerates the audio source types for video recording.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public enum AudioSourceType {
    /**
     * Default audio input source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeDefault
    |
    /**
     * Microphone audio input source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeMic
    |
    /**
     * Audio source in speech recognition scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeVoiceRecognition
    |
    /**
     * Voice communication source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeVoiceCommunication
    |
    /**
     * Voice message source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeVoiceMessage
    |
    /**
     * Audio source in camera recording scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AudioSourceTypeCamcorder
    | ...
}

extend AudioSourceType <: ToString {
    /**
     * Converts the AudioSourceType to its string representation.
     * @returns { String } A string representation of the AudioSourceType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func toString(): String
}

extend AudioSourceType <: Equatable<AudioSourceType> {
    /**
     * Compares this AudioSourceType with another for equality.
     * @param { AudioSourceType } other - The AudioSourceType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func ==(other: AudioSourceType): Bool

    /**
     * Compares this AudioSourceType with another for inequality.
     * @param { AudioSourceType } other - The AudioSourceType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func !=(other: AudioSourceType): Bool
}

/**
 * Enumerates the video source types for video recording.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public enum VideoSourceType {
    /**
     * The input surface carries raw data.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    VideoSourceTypeSurfaceYuv
    |
    /**
     * The input surface carries ES data.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    VideoSourceTypeSurfaceEs
    | ...
}

extend VideoSourceType <: ToString {
    /**
     * Converts the VideoSourceType to its string representation.
     * @returns { String } A string representation of the VideoSourceType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func toString(): String
}

extend VideoSourceType <: Equatable<VideoSourceType> {
    /**
     * Compares this VideoSourceType with another for equality.
     * @param { VideoSourceType } other - The VideoSourceType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func ==(other: VideoSourceType): Bool

    /**
     * Compares this VideoSourceType with another for inequality.
     * @param { VideoSourceType } other - The VideoSourceType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func !=(other: VideoSourceType): Bool
}

/**
 * Enumerates the modes for creating media files.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public enum FileGenerationMode {
    /**
     * The application creates a media file in the sandbox.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AppCreate
    |
    /**
     * The system creates a media file. Currently, this mode takes effect only in camera recording scenarios. The URL
     * set by the application is ignored.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    AutoCreateCameraScene
    | ...
}

extend FileGenerationMode <: ToString {
    /**
     * Converts the FileGenerationMode to its string representation.
     * @returns { String } A string representation of the FileGenerationMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public func toString(): String
}

extend FileGenerationMode <: Equatable<FileGenerationMode> {
    /**
     * Compares this FileGenerationMode with another for equality.
     * @param { FileGenerationMode } other - The FileGenerationMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func ==(other: FileGenerationMode): Bool

    /**
     * Compares this FileGenerationMode with another for inequality.
     * @param { FileGenerationMode } other - The FileGenerationMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public operator func !=(other: FileGenerationMode): Bool
}

/**
 * Describes the information about an encoder.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public class EncoderInfo {
    /**
     * MIME type of the encoder.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop mimeType: CodecMimeType

    /**
     * Bit rate range of the encoder, with the minimum and maximum bit rates specified, in bit/s.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop bitRate: ?Range

    /**
     * Video frame rate range, with the minimum and maximum frame rates specified, in fps.
     * This parameter is available only for video encoders.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop frameRate: ?Range

    /**
     * Video frame width range, with the minimum and maximum widths specified, in px.
     * This parameter is available only for video encoders.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop width: ?Range

    /**
     * Video frame height range, with the minimum and maximum heights specified, in px.
     * This parameter is available only for video encoders.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop height: ?Range

    /**
     * Number of audio channels for the audio capturer, with the minimum and maximum numbers of audio channels
     * specified.
     * This parameter is available only for audio encoders.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop channels: ?Range

    /**
     * Audio sampling rate, including all available audio sampling rates, in Hz. The value depends on the
     * encoder type,
     * and this parameter is available only for audio encoders.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop sampleRate: ?Array<Int32>

    /**
     * Encoder type. The value **audio** means an audio encoder, and **video** means a video encoder.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop encoderType: String
}

/**
 * Provides Range with lower and upper limit.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public class Range {
    /**
     * Minimum value.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop min: Int32

    /**
     * Maximum value.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop max: Int32
}

/**
 * Describes the audio and video recording profile.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public class AVRecorderProfile {
    /**
     * Audio encoding bit rate, in bit/s. This parameter is mandatory for audio recording.<br>Supported bit
     * rate ranges:
     * <br>- Range [32000 - 500000] for the AAC encoding format.<br>- Range [64000] for the G.711 μ-law
     * encoding format.
     * <br>- Range [8000, 16000, 32000, 40000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 160000, 192000,
     * 224000, 256000, 320000] for the MP3 encoding format.<br>When the MP3 encoding format is used,
     * the mapping between the sampling rate and bit rate is as follows:<br>- When the sampling rate is lower than
     * 16 kHZ, the bit rate range is [8000 - 64000].<br>- When the sampling rate ranges from 16 kHz to 32 kHz,
     * the bit rate range is [8000 - 160000].<br>- When the sampling rate is greater than 32 kHz, the bit rate range
     * is [32000 - 320000].<br>- Range [4750, 5150, 5900, 6700, 7400, 7950, 10200, 12200] for
     * the AMR-NB encoding format.<br>- Range [6600, 8850, 12650, 14250, 15850, 18250, 19850, 23050, 23850] for the
     * AMR-WB encoding format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop audioBitrate: ?Int32

    /**
     * Number of audio channels. This parameter is mandatory for audio recording.<br>- Range [1 - 2] for the
     * AAC encoding format.<br>- Range [1] for the G.711 μ-law encoding format.<br>- Range [1 - 2] for the
     * MP3 encoding
     * format.<br>- Range [1] for the AMR-NB and AMR-WB encoding formats.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop audioChannels: ?Int32

    /**
     * Audio encoding format. This parameter is mandatory for audio recording. Currently, AUDIO_AAC, AUDIO_MP3,
     * AUDIO_G711MU, AUDIO_AMR_NB, and AUDIO_AMR_WB are supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop audioCodec: ?CodecMimeType

    /**
     * Audio sampling rate, in Hz. This parameter is mandatory for audio recording.<br>Supported sampling rate ranges:
     * <br>- Range [8000, 11025, 12000, 16000, 22050, 24000, 32000, 44100, 48000, 64000, 88200, 96000] for the AAC
     * encoding format.<br>- Range [8000] for the G.711 μ-law encoding format.<br>- Range [8000, 11025, 12000, 16000,
     * 22050, 24000, 32000, 44100, 48000] for the MP3 encoding format.<br>- Range [8000] for the AMR-NB
     * encoding format.
     * <br>- Range [16000] for the AMR-WB encoding format.<br>Variable bit rate. The bit rate is for reference only.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop audioSampleRate: ?Int32

    /**
     * Container format of a file. This parameter is mandatory. Currently, the MP4, M4A, MP3, WAV, AMR, and AAC
     * container formats are supported. The AUDIO_MP3 encoding format cannot be used in the MP4 container format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop fileFormat: ContainerFormatType

    /**
     * Video encoding bit rate, in bit/s. This parameter is mandatory for video recording. The value range is
     * [10000 - 100000000], in bit/s.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoBitrate: ?Int32

    /**
     * Video encoding format. This parameter is mandatory for video recording.
     * Currently, VIDEO_AVC and VIDEO_HEVC is supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoCodec: ?CodecMimeType

    /**
     * Width of a video frame, in px. This parameter is mandatory for video recording. The value range is [176
     * - 4096].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoFrameWidth: ?Int32

    /**
     * Height of a video frame, in px. This parameter is mandatory for video recording. The value range is [144
     * - 4096].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoFrameHeight: ?Int32

    /**
     * Video frame rate, in fps. This parameter is mandatory for video recording. The value range is [1 - 60].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoFrameRate: ?Int32

    /**
     * HDR encoding. This parameter is optional for video recording. The default value is **false**, and there is no
     * requirement on the encoding format. When **isHdr** is set to **true**, the encoding format must be
     * **video/hevc**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop isHdr: ?Bool

    /**
     * Whether temporal layered encoding is supported. This parameter is optional for video recording. The
     * default value
     * is **false**. If this parameter is set to **true**, some frames in the video output streams can be skipped
     * without being encoded.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop enableTemporalScale: ?Bool
}

/**
 * Describes the audio and video recording parameters.
 *
 * The **audioSourceType** and **videoSourceType** parameters are used to distinguish audio-only recording,
 * video-only recording, and audio and video recording. For audio-only recording, set only **audioSourceType**.
 * For video-only recording, set only **videoSourceType**. For audio and video recording, set both **audioSourceType**
 * and **videoSourceType**.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVRecorder"
]
public class AVRecorderConfig {
    /**
     * Type of the audio source to record. This parameter is mandatory for audio recording.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop audioSourceType: ?AudioSourceType

    /**
     * Type of the video source to record. This parameter is mandatory for video recording.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop videoSourceType: ?VideoSourceType

    /**
     * Recording profile. This parameter is mandatory.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop profile: AVRecorderProfile

    /**
     * Recording output URL: fd://xx (fd number).<br>This parameter is mandatory.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop url: String

    /**
     * Mode for creating the file, which is used together with on('photoAssetAvailable').
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop fileGenerationMode: ?FileGenerationMode

    /**
     * Metadata. For details, see **AVMetadata**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop metadata: ?AVMetadata

    /**
     * Maximum recording duration, in seconds. The value range is [1, 2^31-1]. If an invalid value is provided,
     * it is reset to the maximum allowed duration. Once the recording reaches the specified duration,
     * it stops automatically and notifies via the **stateChange** callback that the recording has stopped:
     * AVRecorderState = 'stopped', StateChangeReason = BACKGROUND.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public mut prop maxDuration: ?Int32

    /**
     * Constructs an AVRecorderConfig.
     *
     * @param { AVRecorderProfile } profile - Recording profile.
     * @param { String } url - Recording output URL.
     * @param { ?AudioSourceType } [audioSourceType] - Audio source type.
     * @param { ?VideoSourceType } [videoSourceType] - Video source type.
     * @param { ?FileGenerationMode } [fileGenerationMode] - File generation mode.
     * @param { ?AVMetadata } [metadata] - Recording metadata.
     * @param { ?Int32 } [maxDuration] - Maximum recording duration.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVRecorder"
    ]
    public init(
        profile: AVRecorderProfile,
        url: String,
        audioSourceType!: ?AudioSourceType = None,
        videoSourceType!: ?VideoSourceType = None,
        fileGenerationMode!: ?FileGenerationMode = None,
        metadata!: ?AVMetadata = None,
        maxDuration!: ?Int32 = None
    )
}

/**
 * Enumerates the video playback seek modes, which can be passed in the **seek** API.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum SeekMode {
    /**
     * Seeks to the next key frame at the specified position. You are advised to use this value for the rewind
     * operation.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    SeekNextSync
    |
    /**
     * Seeks to the previous key frame at the specified position. You are advised to use this value for the fast-forward
     * operation.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    SeekPrevSync
    |
    /**
     * Seeks to the frame closest to the specified position. You are advised to use this value for accurate seek.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    SeekClosest
    |
    /**
     * Offers a smooth and fluid visual experience for seeking. Applications can use a progress bar component to
     * continuously invoke the **seek** method, and the AVPlayer will update the video frames smoothly in response to
     * these calls.
     *
     * Applications can call
     * isSeekContinuousSupported to check
     * whether the video source supports this seeking mode.
     *
     * If the video source does not support this mode, calling **seek** will result in an
     * **AVERR_SEEK_CONTINUOUS_UNSUPPORTED** error (see AVErrorCode), and the smoothness of
     * frame updates will be compromised.
     *
     * This seek mode does not trigger the
     * on('seekDone')
     * event.
     *
     * To exit this seeking mode, applications must call **seek(-1, SeekMode.SeekContinuous)** to end the seeking
     * process.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    SeekContinuous
    | ...
}

extend SeekMode <: ToString {
    /**
     * Converts the SeekMode to its string representation.
     * @returns { String } A string representation of the SeekMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend SeekMode <: Equatable<SeekMode> {
    /**
     * Compares this SeekMode with another for equality.
     * @param { SeekMode } other - The SeekMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: SeekMode): Bool

    /**
     * Compares this SeekMode with another for inequality.
     * @param { SeekMode } other - The SeekMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: SeekMode): Bool
}

/**
 * Enumerates the **selectTrack** modes for video playback.
 *
 * SwitchMode can be passed as a parameter through the **selectTrack** method. Currently, both DASH and HLS video
 * tracks support this extended parameter.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum SwitchMode {
    /**
     * Smooth playback is ensured after the switching. This mode has a delay, that is, the switching does not take
     * effect immediately.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    Smooth
    |
    /**
     * The playback starts from the start position of the current segment after the switching. In this mode, the
     * switching takes effect immediately and repeated playback may occur.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    Segment
    |
    /**
     * The playback starts from the frame closest to the current playback time. In this mode, the switching takes effect
     * immediately, and the playback is suspended for 3s to 5s and then resumed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    Closest
    | ...
}

extend SwitchMode <: ToString {
    /**
     * Converts the SwitchMode to its string representation.
     * @returns { String } A string representation of the SwitchMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend SwitchMode <: Equatable<SwitchMode> {
    /**
     * Compares this SwitchMode with another for equality.
     * @param { SwitchMode } other - The SwitchMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: SwitchMode): Bool

    /**
     * Compares this SwitchMode with another for inequality.
     * @param { SwitchMode } other - The SwitchMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: SwitchMode): Bool
}

/**
 * Enumerates the codec MIME types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.Core"
]
public enum CodecMimeType {
    /**
     * Video in H.263 format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoH263
    |
    /**
     * Video in AVC format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoAvc
    |
    /**
     * Video in MPEG-2 format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoMpeg2
    |
    /**
     * Video in MPEG-4 format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoMpeg4
    |
    /**
     * Video in VP8 format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoVp8
    |
    /**
     * Audio in MP4A-LATM format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioAac
    |
    /**
     * Audio in Vorbis format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioVorbis
    |
    /**
     * Audio in FLAC format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioFlac
    |
    /**
     * Video in H.265 format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    VideoHevc
    |
    /**
     * Audio in MPEG format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioMp3
    |
    /**
     * Audio in G.711 μ-law format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioG711mu
    |
    /**
     * Audio in AMR-NB format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioAmrNb
    |
    /**
     * Audio in AMR-WB format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioAmrWb
    |
    /**
     * Audio in raw streams format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    AudioRaw
    | ...
}

extend CodecMimeType <: ToString {
    /**
     * Converts the CodecMimeType to its string representation.
     * @returns { String } A string representation of the CodecMimeType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public func toString(): String
}

extend CodecMimeType <: Equatable<CodecMimeType> {
    /**
     * Compares this CodecMimeType with another for equality.
     * @param { CodecMimeType } other - The CodecMimeType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func ==(other: CodecMimeType): Bool

    /**
     * Compares this CodecMimeType with another for inequality.
     * @param { CodecMimeType } other - The CodecMimeType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.Core"
    ]
    public operator func !=(other: CodecMimeType): Bool
}

/**
 * Describes the video transcoding parameters.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
]
public class AVTranscoderConfig {
    /**
     * Bitrate of the output audio, in bit/s. The value range is [1-500000]. The default value is 48 kbit/s.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop audioBitrate: ?Int32

    /**
     * Encoding format of the output audio. Currently, only AAC is supported. The default value is **AudioAac**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop audioCodec: ?CodecMimeType

    /**
     * Container format of the output video file. Currently, MP4 and M4A are supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop fileFormat: ContainerFormatType

    /**
     * Bitrate of the output video, in bit/s. The default bitrate depends on the resolution of the output video.
     * The default bitrate is 1 Mbit/s for the resolution in the range [240p, 480P],
     * 2 Mbit/s for the range (480P,720P], 4 Mbit/s for the range (720P,1080P], and 8 Mbit/s for 1080p or higher.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop videoBitrate: ?Int32

    /**
     * Encoding format of the output video. If the specified format is not supported, prepare will faile.
     * Default value: AudioAac
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop videoCodec: ?CodecMimeType

    /**
     * Width of the output video frame, in px. The value range is [240 - 3840].
     * The default value is the width of the source video frame.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop videoFrameWidth: ?Int32

    /**
     * Height of the output video frame, in px. The value range is [240 - 2160].
     * The default value is the height of the source video frame.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public mut prop videoFrameHeight: ?Int32

    /**
     * A constructor used to create an AVTranscoderConfig.
     *
     * @param { ?Int32 } [audioBitrate] - Bitrate of the output audio, in bit/s. The value range is [1-500000]. The
     * default value is 48 kbit/s.
     * @param { ?CodecMimeType } [audioCodec] - Encoding format of the output video. If the specified format is not supported, prepare will faile.
     * The default value is **AudioAac**.
     * @param { ?ContainerFormatType } fileFormat - Container format of the output video file. Currently, MP4 and M4A
     * are supported.
     * @param { ?Int32 } [videoBitrate] - Bitrate of the output video, in bit/s. The default bitrate depends on the
     * resolution of the output video. The default bitrate is 1 Mbit/s for the resolution in the range [240p, 480P], 2
     * Mbit/s for the range (480P,720P], 4 Mbit/s for the range (720P,1080P], and 8 Mbit/s for 1080p or higher.
     * @param { ?CodecMimeType } [videoCodec] - Encoding format of the output video. Currently, only AVC and HEVC are
     * supported. If the source video is in HEVC format, the default value is **VideoHevc**. Otherwise, the default
     * value is **VideoAvc**.
     * @param { ?Int32 } [videoFrameWidth] - Width of the output video frame, in px. The value range is [240 - 3840]. The
     * default value is the width of the source video frame.
     * @param { ?Int32 } [videoFrameHeight] - Height of the output video frame, in px. The value range is [240 - 2160].
     * The default value is the height of the source video frame.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public init(
        audioBitrate!: ?Int32 = None,
        audioCodec!: ?CodecMimeType = None,
        fileFormat!: ?ContainerFormatType,
        videoBitrate!: ?Int32 = None,
        videoCodec!: ?CodecMimeType = None,
        videoFrameWidth!: ?Int32 = None,
        videoFrameHeight!: ?Int32 = None
    )
}

/**
 * AVTranscoder is a transcoding management class. It provides APIs to transcode videos. Before calling any API in
 * AVTranscoder, you must use createAVTranscoder() to
 * create an AVTranscoder instance.
 *
 * For details about the AVTranscoder demo, see
 * Using AVTranscoder for Transcoding.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
]
public class AVTranscoder {
    /**
     * Source media file descriptor, which specifies the data source.
     *
     * There is a media file that stores continuous assets, the address offset is 0, and the byte length is 100. Its
     * file descriptor is **AVFileDescriptor { fd = resourceHandle; offset = 0; length = 100; }**.
     *
     * **NOTE**
     *
     * - After the resource handle (FD) is transferred to an AVTranscoder instance, do not use the resource handle to
     * perform other read and write operations, including but not limited to transferring this handle to
     * other AVPlayer,
     * AVMetadataExtractor, AVImageGenerator, or AVTranscoder instance.
     * - Competition occurs when multiple AVTranscoders use the same resource handle to read and write files at
     * the same
     * time, resulting in errors in obtaining data.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public mut prop fdSrc: AVFileDescriptor

    /**
     * Destination media file descriptor, which specifies the data source. After creating an AVTranscoder
     * instance, you
     * must set both **fdSrc** and **fdDst**.
     *
     * **NOTE**
     *
     * - After the resource handle (FD) is transferred to an AVTranscoder instance, do not use the resource handle to
     * perform other read and write operations, including but not limited to transferring this handle to
     * other AVPlayer,
     * AVMetadataExtractor, AVImageGenerator, or AVTranscoder instance.
     * - Competition occurs when multiple AVTranscoders use the same resource handle to read and write files at
     * the same
     * time, resulting in errors in obtaining data.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public mut prop fdDst: Int32

    /**
     * Sets video transcoding parameters. This API uses an asynchronous callback to return the result.
     *
     * @param { AVTranscoderConfig } config - Video transcoding parameters to set.<!--RP1--><!--RP1End-->
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     * @throws { BusinessException } 5400106 - Unsupported format. Returned by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func prepare(config: AVTranscoderConfig, callback: AsyncCallback<Unit>): Unit

    /**
     * Starts video transcoding. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the prepare() API is called.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func start(callback: AsyncCallback<Unit>): Unit

    /**
     * Pauses video transcoding. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the start() API is called. You can call
     * resume() to resume transcoding.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func pause(callback: AsyncCallback<Unit>): Unit

    /**
     * Resumes video transcoding. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the pause() API is called.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func resume(callback: AsyncCallback<Unit>): Unit

    /**
     * Cancels video transcoding. This API uses an asynchronous callback to return the result.
     *
     * This API can be called only after the prepare(),
     * start(), pause(), or
     * resume() API is called.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func cancel(callback: AsyncCallback<Unit>): Unit

    /**
     * Releases video transcoding resources. This API uses an asynchronous callback to return the result.
     *
     * After the resources are released, you can no longer perform any operation on the AVTranscoder instance.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the
     *     operation is successful, **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit

    /**
     * Subscribes to the event indicating that transcoding is complete.
     * An application can subscribe to only one transcoding completion event.
     * When the application initiates multiple subscriptions to this event, the last subscription is applied.
     *
     * When this event is reported, the current transcoding operation is complete.
     * You need to call release() to exit the transcoding.
     *
     * @param { Callback0Argument } callback - Callback that has been registered to listen for
     *     transcoding completion events.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func onComplete(callback: Callback0Argument): Unit

    /**
     * Subscribes to AVTranscoder errors. If this event is reported, call release()
     * to exit the transcoding.
     *
     * An application can subscribe to only one AVTranscoder error event.
     * When the application initiates multiple subscriptions to this event, the last subscription is applied.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 801 - Capability not supported.
     * @throws { BusinessException } 5400101 - No memory.
     * @throws { BusinessException } 5400102 - Operation not allowed.
     * @throws { BusinessException } 5400103 - I/O error.
     * @throws { BusinessException } 5400104 - Time out.
     * @throws { BusinessException } 5400105 - Service died.
     * @throws { BusinessException } 5400106 - Unsupported format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func onError(callback: Callback0Argument): Unit

    /**
     * Subscribes to transcoding progress updates. An application can subscribe to only one transcoding
     * progress update
     * event. When the application initiates multiple subscriptions to this event, the last subscription is applied.
     *
     * @param { Callback1Argument<Int32> } callback - Callback invoked when the event is triggered.
     *     **progress** is a number that indicates the current transcoding progress, in percentage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func onProgressUpdate(callback: Callback1Argument<Int32>): Unit

    /**
     * Unsubscribes from the event indicating that transcoding is complete.
     * This event can be triggered by both user operations and the system.
     *
     * @param { ?Callback0Argument } [callback] - Callback that has been registered to listen for
     *     transcoding completion events.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **complete** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func offComplete(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from AVTranscoder errors. After the unsubscription, your application can no longer
     * receive AVTranscoder errors.
     * This event is triggered when an error occurs during transcoding.
     *
     * @param { ?Callback0Argument } [callback] - Callback that has been registered to listen for
     * AVTranscoder errors.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **error** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func offError(callback!: ?Callback0Argument = None): Unit

    /**
     * Unsubscribes from transcoding progress updates.
     * This event can be triggered by both user operations and the system.
     *
     * @param { ?Callback1Argument<Int32> } [callback] - Called that has been registered to listen for progress updates.
     *     You are advised to use the default value because only the last registered callback is retained in
     *     the current allback mechanism.
     *     If this parameter is specified, only the specified callback is unregistered.
     *     Otherwise, all callbacks associated with the **progressUpdate** event will be
     *     unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.AVTranscoder"
    ]
    public func offProgressUpdate(callback!: ?Callback1Argument<Int32> = None): Unit
}

/**
 * Describes the playback parameters of the sound pool.
 *
 * These parameters are used to control the playback volume, number of loops, and priority.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.SoundPool"
]
public class PlayParameters {
    /**
     * Playback rate. For details, see AudioRendererRate.
     * The default value is RenderRateNormal, corresponding to the enumerated value 0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public mut prop rate: AudioRendererRate

    /**
     * Volume of the left channel. The value range is [0.0, 1.0], and the default value is **1.0**.
     *
     * When the volume exceeds the boundary value, the boundary value is automatically used.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public mut prop leftVolume: Float32

    /**
     * Number of loops.
     *
     * If this parameter is set to a value greater than or equal to 0, the number of times the content is
     * actually played is the value of **loop** plus 1. If this parameter is set to a value less than 0, the
     * content is played repeatedly. The default value is **0**, indicating that the content is played only once.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public mut prop loop: Int32

    /**
     * Priority for playing an audio stream. The value **0** indicates the lowest priority. A larger value
     * indicates a higher priority. The value must be an integer greater than or equal to 0. The default
     * value is **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public mut prop priority: Int32

    /**
     * Volume of the right channel. Currently, the volume cannot be set separately for the left and right
     * channels. The volume set for the left channel is used. The value range is [0.0, 1.0], and the default
     * value is **1.0**.
     *
     * When the volume exceeds the boundary value, the boundary value is automatically used.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public mut prop rightVolume: Float32

    /**
     * Constructs a PlayParameters.
     *
     * @param { ?Int32 } [loop] - Playback loop count.
     * @param { ?AudioRendererRate } [rate] - Playback rate.
     * @param { ?Float32 } [leftVolume] - Left channel volume.
     * @param { ?Float32 } [rightVolume] - Right channel volume.
     * @param { ?Int32 } [priority] - Playback priority.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public init(
        loop!: ?Int32 = None,
        rate!: ?AudioRendererRate = None,
        leftVolume!: ?Float32 = None,
        rightVolume!: ?Float32 = None,
        priority!: ?Int32 = None
    )
}

/**
 * Implements a sound pool that provides APIs for loading, unloading, playing, and stopping playing system
 * sounds, setting the volume, and setting the number of loops. Before using these APIs, you must call
 * createSoundPool to create a SoundPool instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.SoundPool"
]
public class SoundPool {
    /**
     * Loads a sound. This API uses an asynchronous callback to return the result.
     *
     * This API uses an asynchronous callback to obtain the resource ID. The input parameter URL is a string
     * starting with **fd://xx**, which is generated based on the file descriptor (FD) obtained.
     *
     * @param { String } uri - URI of the audio file to load. Generally, the URI starts with **fd://xx**.
     * @param { AsyncCallback<Int32> } callback - Callback used to return the sound ID. A valid value must
     *     be greater than 0.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func load(uri: String, callback: AsyncCallback<Int32>): Unit

    /**
     * Loads a sound. This API uses an asynchronous callback to return the result.
     *
     * This API uses an asynchronous callback to obtain the resource ID. For the input parameters, resource
     * information can be passed in manually or acquired automatically by reading the application's built-in
     * resources.
     *
     * @param { Int32 } fd - Resource handle, which is obtained by calling resourceManager.getRawFd.
     * @param { Int64 } offset - Resource offset, which needs to be entered based on the preset resource
     *     information. An invalid value causes a failure to parse audio and video resources.
     * @param { Int64 } length - Resource length, which needs to be entered based on the preset resource
     *     information. An invalid value causes a failure to parse audio and video resources.
     * @param { AsyncCallback<Int32> } callback - Callback used to return the sound ID. A valid value must
     *     be greater than 0.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func load(fd: Int32, offset: Int64, length: Int64, callback: AsyncCallback<Int32>): Unit

    /**
     * Plays a sound and obtains the stream ID. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } soundID - Sound ID, which is obtained by calling **load()**.
     * @param { AsyncCallback<Int32> } callback - Callback used to return the stream ID. A valid value
     *     must be greater than 0.
     * @param { ?PlayParameters } [params] - Playback parameters.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func play(soundID: Int32, callback: AsyncCallback<Int32>, params!: ?PlayParameters = None): Unit

    /**
     * Stops audio playback. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } streamID - Audio stream ID, which is obtained by calling **play()**.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func stop(streamID: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Sets the loop mode. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } streamID - Audio stream ID, which is obtained by calling **play()**.
     * @param { Int32 } loop - Number of loops. If this parameter is set to a value greater than or equal
     *     to 0, the number of times the content is actually played is the value of **loop** plus 1.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func setLoop(streamID: Int32, loop: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Sets the priority for an audio stream. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } streamID - Audio stream ID, which is obtained by calling **play()**.
     * @param { Int32 } priority - Priority. The value **0** means the lowest priority. The value is an
     *     integer greater than or equal to 0.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func setPriority(streamID: Int32, priority: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Sets the volume for an audio stream. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } streamID - Audio stream ID, which is obtained by calling **play()**.
     * @param { Float32 } leftVolume - Volume of the left channel. The value range is [0.0, 1.0].
     * @param { Float32 } rightVolume - Volume of the right channel. The value range is [0.0, 1.0].
     *     Currently, setting the volume for the right channel does not take effect. The volume set for the
     *     left channel is used.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func setVolume(
        streamID: Int32,
        leftVolume: Float32,
        rightVolume: Float32,
        callback: AsyncCallback<Unit>
    ): Unit

    /**
     * Unloads a sound. This API uses an asynchronous callback to return the result.
     *
     * @param { Int32 } soundID - Sound ID, which is obtained by calling **load()**.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400102 - Operation not allowed. Return by callback.
     * @throws { BusinessException } 5400103 - IO error. Return by callback.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func unload(soundID: Int32, callback: AsyncCallback<Unit>): Unit

    /**
     * Releases a SoundPool instance. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result.
     * @throws { BusinessException } 5400105 - Service died. Return by callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit

    /**
     * Subscribes to events indicating that a sound finishes loading. This event is triggered when a sound
     * is loaded.
     *
     * @param { Callback1Argument<Int32> } callback - Callback used to return the ID of the resource that has been
     *     loaded.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func onLoadComplete(callback: Callback1Argument<Int32>): Unit

    /**
     * Subscribes to events indicating that a sound finishes playing.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func onPlayFinished(callback: Callback0Argument): Unit

    /**
     * Subscribes to SoundPool errors. This event is used only for error prompt.
     *
     * @param { Callback0Argument } callback - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func onError(callback: Callback0Argument): Unit

    /**
     * Unsubscribes from events indicating that a sound finishes loading.
     * All callbacks registered for the **loadComplete** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func offLoadComplete(): Unit

    /**
     * Unsubscribes from events indicating that a sound finishes playing.
     * All callbacks registered for the **playFinished** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func offPlayFinished(): Unit

    /**
     * Unsubscribes from SoundPool errors. After the unsubscription,
     * your application can no longer receive SoundPool errors.
     * All callbacks registered for the **error** event will be unregistered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Media.SoundPool"
    ]
    public func offError(): Unit
}

/**
 * Creates a SoundPool instance. This API uses an asynchronous callback to return the result.
 *
 * @param { Int32 } maxStreams - Maximum number of streams that can be played by the SoundPool instance.
 *     The value is an integer ranging from 1 to 32.
 * @param { AudioRendererInfo } audioRenderInfo - Audio renderer parameters. When the **usage** parameter
 *     in **audioRenderInfo** is set to **StreamUsageUnknown**, **StreamUsageMusic**, **StreamUsageMovie**,
 *     or **StreamUsageAudiobook**, the SoundPool uses the audio mixing mode when playing a short sound,
 *     without interrupting the playback of other audios.
 * @param { AsyncCallback<SoundPool> } callback - Callback used to return the result. If the operation is
 * successful, a SoundPool instance is returned; otherwise, **null** is returned. The instance is used
 * for loading and playback.
 * @throws { BusinessException } 5400101 - No memory. Return by callback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Media.SoundPool",
    throwexception: true
]
public func createSoundPool(
    maxStreams: Int32,
    audioRenderInfo: AudioRendererInfo,
    callback: AsyncCallback<SoundPool>
): Unit
