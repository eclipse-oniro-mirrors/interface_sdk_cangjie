/* Copyright (c) 2025 Huawei Device Co., Ltd. */
package ohos.multimedia.audio

import ohos.array_buffer.ArrayBuffer
import ohos.labels.APILevel
import ohos.callback_invoke.{Callback1Argument, Callback1ArgumentWithReturn}

/**
 * This interface provides APIs for audio capture.
 *
 * Before calling any API in AudioCapturer, you must use
 * createAudioCapturer
 * to create an AudioCapturer instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturer {
    /**
     * Audio capturer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop state: AudioState
    /**
     * Obtains the audio capturer information. This API returns the result synchronously.
     *
     * @returns { ?AudioCapturerInfo } Audio capturer information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getCapturerInfoSync(): ?AudioCapturerInfo
    /**
     * Obtains the stream information of this audio capturer. This API returns the result synchronously.
     *
     * @returns { ?AudioStreamInfo } Stream information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getStreamInfoSync(): ?AudioStreamInfo
    /**
     * Obtains the stream ID of this audio capturer. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Stream ID, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getAudioStreamIdSync(): ?UInt32
    /**
     * Starts this audio capturer to start capturing audio data. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if starting the audio capturer fails due to
     *     a state error, focus preemption failure, or a system error. See the system logs for details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func start(callback: AsyncCallback<Unit>): Unit
    /**
     * Obtains the timestamp and position information of an input audio stream. This API returns the result
     * synchronously.
     *
     * @returns { ?AudioTimestampInfo } Timestamp and frame position on success, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getAudioTimestampInfoSync(): ?AudioTimestampInfo
    /**
     * Stops this audio capturer, ceasing the input audio stream. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio capturer cannot be stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func stop(callback: AsyncCallback<Unit>): Unit
    /**
     * Releases this audio capturer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio capturer cannot be released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit
    /**
     * Obtains a reasonable minimum buffer size in bytes for capturing. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Buffer size, in bytes, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getBufferSizeSync(): ?UInt32
    /**
     * Obtains the number of overflow audio frames in the audio stream that is being captured. This API returns the
     * result synchronously.
     *
     * @returns { UInt32 } Number of overflow audio frames.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getOverflowCountSync(): UInt32
    /**
     * Obtains the information of the current input devices. This API returns the result synchronously.
     *
     * @returns { ?AudioDeviceDescriptors } An array of the audio device descriptors.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentInputDevices(): ?AudioDeviceDescriptors
    /**
     * Obtains the configuration changes of the current audio capturer. This API returns the result synchronously.
     *
     * @returns { ?AudioCapturerChangeInfo } Configuration changes of the audio capturer, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentAudioCapturerChangeInfo(): ?AudioCapturerChangeInfo
    /**
     * Subscribes to mark reached events. When the number of frames captured reaches the value of the frame parameter,
     * the callback is invoked.
     * A new registration replaces the previous callback and frame position.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800101 - The frame value must be greater than 0.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onMarkReach(frame: Int64, callback: Callback1Argument<Int64>): Unit
    /**
     * Unsubscribes from the mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit
    /**
     * Subscribes to period reached events. When the period of frame capturing reaches the value of frame parameter,
     * the callback is invoked.
     * Unsubscribe before registering another callback.
     *
     * @param { Int64 } frame - Period during which frame capturing is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800101 - The frame value must be greater than 0.
     * @throws { BusinessException } 6800103 - A period reached callback is already registered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onPeriodReach(frame: Int64, callback: Callback1Argument<Int64>): Unit
    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit
    /**
     * Subscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback used to listen for the audio state change event.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onStateChange(callback: Callback1Argument<AudioState>): Unit
    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback used to listen for the audio state change event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit
    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio recording is interrupted.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func onAudioInterrupt(callback: Callback1Argument<InterruptEvent>): Unit
    /**
     * Unsubscribes from the audio interruption event. This API uses an asynchronous callback to return the result.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to return the event information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit
    /**
     * Subscribes input device change event callback.
     * The event is triggered when input device change for this stream.
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onInputDeviceChange(callback: Callback1Argument<AudioDeviceDescriptors>): Unit
    /**
     * Unsubscribes input device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offInputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit
    /**
     * Subscribes audio capturer info change event callback.
     * The event is triggered when input device change for this stream.
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onAudioCapturerChange(callback: Callback1Argument<AudioCapturerChangeInfo>): Unit
    /**
     * Unsubscribes audio capturer info change event callback.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfo> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfo> = None): Unit
    /**
     * Subscribes to the audio data read event. The event is triggered when the audio buffer is available for reading
     * more data.
     *
     * @param { Callback1Argument<ArrayBuffer> } callback - Callback with the buffer to read.
     * @throws { BusinessException } 6800301 - Thrown if subscribing to audio data read events fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onReadData(callback: Callback1Argument<ArrayBuffer>): Unit
    /**
     * Unsubscribes from the audio data read event.
     *
     * @param { Callback1Argument<ArrayBuffer> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offReadData(callback!: ?Callback1Argument<ArrayBuffer> = None): Unit
}


/**
 * Describes the audio capturer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturerChangeInfo {
    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop streamId: Int32
    /**
     * Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop capturerInfo: AudioCapturerInfo
    /**
     * Audio device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop deviceDescriptors: AudioDeviceDescriptors
    /**
     * Whether the audio capturer is muted. **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public prop muted: ?Bool
}


/**
 * Describes audio capturer information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioCapturerInfo {
    /**
     * Describes audio capturer information.
     *
     * @param { SourceType } source - Audio source type.
     * @param { Int32 } capturerFlags - Flags that control the capturer behavior. Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(source: SourceType, capturerFlags: Int32)
    /**
     * Audio source type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop source: SourceType
    /**
     * Flags that control the capturer behavior.
     *
     * Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop capturerFlags: Int32
}


/**
 * Describes audio capturer configurations.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer"
]
public class AudioCapturerOptions {
    /**
     * Describes audio capturer configurations.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @param { AudioStreamInfo } streamInfo - Audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(capturerInfo: AudioCapturerInfo, streamInfo: AudioStreamInfo)
    /**
     * Audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public mut prop streamInfo: AudioStreamInfo
    /**
     * Audio capturer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public mut prop capturerInfo: AudioCapturerInfo
}


/**
 * Enumerates the audio channels.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioChannel {
    /**
     * One audio channel (mono).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel1
    |
    /**
     * Two audio channels (stereo).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel2
    |
    /**
     * Three audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel3
    |
    /**
     * Four audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel4
    |
    /**
     * Five audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel5
    |
    /**
     * Six audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel6
    |
    /**
     * Seven audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel7
    |
    /**
     * Eight audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel8
    |
    /**
     * Nine audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel9
    |
    /**
     * Ten audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel10
    |
    /**
     * Twelve audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel12
    |
    /**
     * Fourteen audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel14
    |
    /**
     * Sixteen audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Channel16
    | ...
}

/**
 * Audio AudioChannel Layout.
 * A 64-bit integer indicates that the appearance and order of the speakers for recording or playback.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioChannelLayout {
    /**
     * Unknown Channel Layout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutUnknown
    |
    /**
     * Channel Layout For Mono, 1 channel in total.
     * Speaker layout: front center(FC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutMono
    |
    /**
     * Channel Layout For Stereo, 2 channels in total.
     * Speaker layout: front left(FL), front right(FR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutStereo
    |
    /**
     * Channel Layout For Stereo-Downmix, 2 channels in total.
     * Speaker layout: Stereo left, stereo right.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutStereoDownmix
    |
    /**
     * Channel Layout For 2.1, 3 channels in total.
     * Speaker layout: Stereo plus low-frequency effects(LFE).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point1
    |
    /**
     * Channel Layout For 3.0, 3 channels in total.
     * Speaker layout: Stereo plus back center(BC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point0
    |
    /**
     * Channel Layout For Surround, 3 channels in total.
     * Speaker layout: Stereo plus FC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutSurround
    |
    /**
     * Channel Layout For 3.1, 4 channels in total.
     * Speaker layout: Surround plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point1
    |
    /**
     * Channel Layout For 4.0, 4 channels in total.
     * Speaker layout: Surround plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout4point0
    |
    /**
     * Channel Layout For Quad, 4 channels in total.
     * Speaker layout: Stereo plus left and right back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutQuad
    |
    /**
     * Channel Layout For Quad-Side, 4 channels in total.
     * Speaker layout: Stereo plus left and right side speakers(SL, SR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutQuadSide
    |
    /**
     * Channel Layout For 2.0.2, 4 channels in total.
     * Speaker layout: Stereo plus left and right top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point0point2
    |
    /**
     * Channel Layout For ORDER1-ACN-N3D First Order Ambisonic(FOA), 4 channels in total.
     * First order, Ambisonic Channel Number(ACN) format, Normalization of three-D(N3D).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1AcnN3d
    |
    /**
     * Channel Layout For ORDER1-ACN-SN3D FOA, 4 channels in total.
     * First order, ACN format, Semi-Normalization of three-D(SN3D).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1AcnSn3d
    |
    /**
     * Channel Layout For ORDER1-FUMA FOA, 4 channels in total.
     * First order, Furse-Malham(FuMa) format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder1Fuma
    |
    /**
     * Channel Layout For 4.1, 5 channels in total.
     * Speaker layout: 4.0 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout4point1
    |
    /**
     * Channel Layout For 5.0, 5 channels in total.
     * Speaker layout: Surround plus two side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point0
    |
    /**
     * Channel Layout For 5.0-Back, 5 channels in total.
     * Speaker layout: Surround plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point0Back
    |
    /**
     * Channel Layout For 2.1.2, 5 channels in total.
     * Speaker layout: 2.0.2 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout2point1point2
    |
    /**
     * Channel Layout For 3.0.2, 5 channels in total.
     * Speaker layout: 2.0.2 plus FC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point0point2
    |
    /**
     * Channel Layout For 5.1, 6 channels in total.
     * Speaker layout: 5.0 plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1
    |
    /**
     * Channel Layout For 5.1-Back, 6 channels in total.
     * Speaker layout: 5.0-Back plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1Back
    |
    /**
     * Channel Layout For 6.0, 6 channels in total.
     * Speaker layout: 5.0 plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point0
    |
    /**
     * Channel Layout For Hexagonal, 6 channels in total.
     * Speaker layout: 5.0-Back plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutHexagonal
    |
    /**
     * Channel Layout For 3.1.2, 6 channels in total.
     * Speaker layout: 3.1 plus two top front speakers(TFL, TFR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout3point1point2
    |
    /**
     * Channel Layout For 6.0-Front, 6 channels in total.
     * Speaker layout: Quad-Side plus left and right front center speakers(FLC, FRC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point0Front
    |
    /**
     * Channel Layout For 6.1, 7 channels in total.
     * Speaker layout: 5.1 plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1
    |
    /**
     * Channel Layout For 6.1-Back, 7 channels in total.
     * Speaker layout: 5.1-Back plus BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1Back
    |
    /**
     * Channel Layout For 6.1-Front, 7 channels in total.
     * Speaker layout: 6.0-Front plus LFE.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout6point1Front
    |
    /**
     * Channel Layout For 7.0, 7 channels in total.
     * Speaker layout: 5.0 plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point0
    |
    /**
     * Channel Layout For 7.0-Front, 7 channels in total.
     * Speaker layout: 5.0 plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point0Front
    |
    /**
     * Channel Layout For 7.1, 8 channels in total.
     * Speaker layout: 5.1 plus two back speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1
    |
    /**
     * Channel Layout For Octagonal, 8 channels in total.
     * Speaker layout: 5.0 plus BL, BR and BC.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutOctagonal
    |
    /**
     * Channel Layout For 5.1.2, 8 channels in total.
     * Speaker layout: 5.1 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1point2
    |
    /**
     * Channel Layout For 7.1-Wide, 8 channels in total.
     * Speaker layout: 5.1 plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1Wide
    |
    /**
     * Channel Layout For 7.1-Wide, 8 channels in total.
     * Speaker layout: 5.1-Back plus left and right front center speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1WideBack
    |
    /**
     * Channel Layout For ORDER2-ACN-N3D Higher Order Ambisonics(HOA), 9 channels in total.
     * Second order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2AcnN3d
    |
    /**
     * Channel Layout For ORDER2-ACN-SN3D HOA, 9 channels in total.
     * Second order, ACN format, SN3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2AcnSn3d
    |
    /**
     * Channel Layout For ORDER2-FUMA HOA, 9 channels in total.
     * Second order, FuMa format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder2Fuma
    |
    /**
     * Channel Layout For 5.1.4, 10 channels in total.
     * Speaker layout: 5.1 plus four top speakers(TFL, TFR, TBL, TBR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout5point1point4
    |
    /**
     * Channel Layout For 7.1.2, 10 channels in total.
     * Speaker layout: 7.1 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1point2
    |
    /**
     * Channel Layout For 7.1.4, 12 channels in total.
     * Speaker layout: 7.1 plus four top speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout7point1point4
    |
    /**
     * Channel Layout For 10.2, 12 channels in total.
     * Speaker layout: FL, FR, FC, TFL, TFR, BL, BR, BC, SL, SR, wide left(WL), and wide right(WR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout10point2
    |
    /**
     * Channel Layout For 9.1.4, 14 channels in total.
     * Speaker layout: 7.1.4 plus two wide speakers(WL, WR).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout9point1point4
    |
    /**
     * Channel Layout For 9.1.6, 16 channels in total.
     * Speaker layout: 9.1.4 plus two top side speakers.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayout9point1point6
    |
    /**
     * Channel Layout For Hexadecagonal, 16 channels in total.
     * Speaker layout: Octagonal plus two wide speakers, six top speakers(TFL, TFR, TFC, TBL, TBR, TBC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutHexadecagonal
    |
    /**
     * Channel Layout For ORDER3-ACN-N3D HOA, 16 channels in total.
     * Third order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3AcnN3d
    |
    /**
     * Channel Layout For ORDER3-ACN-SN3D HOA, 16 channels in total.
     * Third order, ACN format, N3D.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3AcnSn3d
    |
    /**
     * Channel Layout For ORDER3-FUMA HOA, 16 channels in total.
     * Third order, FuMa format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ChLayoutAmbOrder3Fuma
    | ...
}

/**
 * Enumerates the audio concurrency modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioConcurrencyMode {
    /**
     * Uses the system strategy by default.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDefault
    |
    /**
     * Concurrent with other audio streams, that is, audio mixing.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyMixWithOthers
    |
    /**
     * Ducks other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyDuckOthers
    |
    /**
     * Pauses other audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ConcurrencyPauseOthers
    | ...
}

/**
 * Enumerates the audio data callback results.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioDataCallbackResult {
    /**
     * The callback data is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Invalid
    |
    /**
     * The callback data is valid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    Valid
    | ...
}

/**
 * Describes an audio device.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioDeviceDescriptor {
    /**
     * Device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop deviceType: DeviceType
    /**
     * Audio device id.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop id: Int32
    /**
     * Device name.
     *
     * For a Bluetooth device, you must request the ohos.permission.USE_BLUETOOTH permission.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop name: String
    /**
     * Static MAC address of the device.
     *
     * For a Bluetooth device, you must request the ohos.permission.USE_BLUETOOTH permission.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop address: String
    /**
     * Device role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop deviceRole: DeviceRole
    /**
     * Supported sampling rates.
     *
     * SystemCapability.Multimedia.Audio.Device
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop sampleRates: Array<Int32>
    /**
     * Number of channels supported.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop channelCounts: Array<Int32>
    /**
     * Supported channel masks.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop channelMasks: Array<Int32>
    /**
     * Display name of the device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public prop displayName: String
    /**
     * Supported encoding types.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop encodingTypes: ?Array<AudioEncodingType>
}


/**
 * Enumerates the error codes available for audio management.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioErrors {
    /**
     * Unsupported state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorIllegalState
    |
    /**
     * Invalid parameter.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorInvalidParam
    |
    /**
     * Memory allocation failure.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorNoMemory
    |
    /**
     * Too many audio streams.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorStreamLimit
    |
    /**
     * System error.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorSystem
    |
    /**
     * Processing timeout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorTimeout
    |
    /**
     * Unsupported parameter value.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ErrorUnsupported
    | ...
}

/**
 * Enumerates whether an audio stream can be recorded by other applications.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
]
public enum AudioPrivacyType {
    /**
     * The audio stream can be recorded or screen-projected by other applications and is not privacy-related.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePublic
    |
    /**
     * The audio stream cannot be recorded or screen-projected by other applications.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    PrivacyTypePrivate
    | ...
}

/**
 * Enumerates the audio effect modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioEffectMode {
    /**
     * The audio effect is disabled.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectNone
    |
    /**
     * The default audio effect is used.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    EffectDefault
    | ...
}

/**
 * Enumerates the audio encoding types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioEncodingType {
    /**
     * Invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeInvalid
    |
    /**
     * PCM encoding.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    EncodingTypeRaw
    | ...
}

/**
 * This interface implements audio volume and device management.
 *
 * Before calling any API in AudioManager, you must use
 * getAudioManager to obtain an AudioManager instance.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioManager {
    /**
     * Subscribes to audio scene change events. When system changes communication scene status, registered clients
     * will receive the callback.
     *
     * @param { Callback1Argument<AudioScene> } callback - Callback used to obtain the latest audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func onAudioSceneChange(callback: Callback1Argument<AudioScene>): Unit
    /**
     * Unsubscribes to audio scene change events.
     *
     * @param { Callback1Argument<AudioScene> } [callback] - Callback used in subscription.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func offAudioSceneChange(callback!: ?Callback1Argument<AudioScene> = None): Unit
    /**
     * Obtains an AudioVolumeManager instance.
     *
     * @returns { ?AudioVolumeManager } AudioVolumeManager instance, or None if the manager cannot be obtained.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getVolumeManager(): ?AudioVolumeManager
    /**
     * Obtains an AudioRoutingManager instance.
     *
     * @returns { ?AudioRoutingManager } AudioRoutingManager instance, or None if the manager cannot be obtained.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getRoutingManager(): ?AudioRoutingManager
    /**
     * Obtains an AudioSessionManager instance.
     *
     * @returns { ?AudioSessionManager } AudioSessionManager instance, or None if the manager cannot be obtained.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getSessionManager(): ?AudioSessionManager
    /**
     * Obtains an AudioStreamManager instance.
     *
     * @returns { ?AudioStreamManager } AudioStreamManager instance, or None if the manager cannot be obtained.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func getStreamManager(): ?AudioStreamManager
    /**
     * Obtains the audio scene. This API returns the result synchronously.
     *
     * @returns { AudioScene } Audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func getAudioSceneSync(): AudioScene
}


/**
 * Describes the information about the audio stream timestamp and the current data frame position.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioTimestampInfo {
    /**
     * Position of the current data frame for playback or recording.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop framePos: Int64
    /**
     * Timestamp corresponding to the current data frame position during playback or recording, in nanoseconds.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public prop timestamp: Int64
}


/**
 * This interface provides APIs for audio rendering.
 *
 * Before calling any API in AudioRenderer, you must use
 * createAudioRenderer
 * to create an AudioRenderer instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 8.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRenderer {
    /**
     * Audio renderer state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop state: AudioState
    /**
     * Obtains the information about this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?AudioRendererInfo } Audio renderer information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getRendererInfoSync(): ?AudioRendererInfo
    /**
     * Obtains the stream information of this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?AudioStreamInfo } Stream information, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getStreamInfoSync(): ?AudioStreamInfo
    /**
     * Obtains the stream ID of this audio renderer. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Stream ID, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getAudioStreamIdSync(): ?UInt32
    /**
     * Obtains the audio effect mode in use. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<AudioEffectMode> } callback - Callback used to return the result. If the operation is
     *     successful, **err** is **undefined** and **data** is the audio effect mode obtained; otherwise, **err** is an
     *     error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the renderer instance is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func getAudioEffectMode(callback: AsyncCallback<AudioEffectMode>): Unit
    /**
     * Sets an audio effect mode. This API uses an asynchronous callback to return the result.
     *
     * @param { AudioEffectMode } mode - Audio effect mode to set.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Reported through the callback if the audio effect mode is invalid.
     * @throws { BusinessException } 6800301 - Reported through the callback if setting the audio effect mode fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setAudioEffectMode(mode: AudioEffectMode, callback: AsyncCallback<Unit>): Unit
    /**
     * Starts this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if starting the audio renderer fails due to
     *     a state error, focus preemption failure, or a system error. See the system logs for details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func start(callback: AsyncCallback<Unit>): Unit
    /**
     * Obtains the timestamp and position information of an output audio stream. It adapts to the speed adjustment
     * interface. This API returns the result synchronously.
     *
     * This information is commonly used for audio and video synchronization.
     *
     * Note that when the actual playback position (**framePosition**) is 0, the timestamp remains fixed until the
     * stream begins to play. The playback position is also reset when **Flush** is called.
     *
     * Additionally, changes in the audio stream route, such as switching devices or output types, will reset the
     * playback position, whereas the timestamp keeps increasing. You are advised to call this API to obtain the
     * corresponding value only when the actual playback position and timestamp are stable. This API adapts to the
     * speed adjustment interface. For example, if the playback speed is set to 2x, the rate at which the playback
     * position increases is also twice the normal speed.
     *
     * @returns { ?AudioTimestampInfo } Timestamp and frame position on success, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getAudioTimestampInfoSync(): ?AudioTimestampInfo
    /**
     * Drains the playback buffer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if draining the renderer buffer fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func drain(callback: AsyncCallback<Unit>): Unit
    /**
     * Flushes the buffer. This API is available when AudioState is
     * **STATE_RUNNING**, **STATE_PAUSED**, or **STATE_STOPPED**. This API uses an asynchronous callback to return the
     * result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800103 - Reported through the callback if the current state does not allow
     *     flushing.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func flush(callback: AsyncCallback<Unit>): Unit
    /**
     * Pauses this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be paused.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func pause(callback: AsyncCallback<Unit>): Unit
    /**
     * Stops this audio renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func stop(callback: AsyncCallback<Unit>): Unit
    /**
     * Releases the renderer. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot be released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func release(callback: AsyncCallback<Unit>): Unit
    /**
     * Obtains a reasonable minimum buffer size in bytes for rendering. This API returns the result synchronously.
     *
     * @returns { ?UInt32 } Buffer size, in bytes, or None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getBufferSizeSync(): ?UInt32
    /**
     * Sets the playback speed.
     *
     * @param { Float64 } speed - Playback rate, which ranges from 0.25 to 4.0.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setSpeed(speed: Float64): Unit
    /**
     * Obtains the playback speed.
     *
     * @returns { Float64 } Playback rate, which ranges from 0.25 to 4.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getSpeed(): Float64
    /**
     * Sets the audio interruption mode for the application. This API returns the result synchronously.
     *
     * @param { InterruptMode } mode - Audio interruption mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func setInterruptModeSync(mode: InterruptMode): Unit
    /**
     * Sets the volume for the audio stream. This API uses an asynchronous callback to return the result.
     *
     * @param { Float64 } volume - Volume to set, which is in the range [0.0, 1.0].
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800104 - Reported through the callback if the volume is less than 0.0 or greater
     *     than 1.0.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer cannot set the
     *     volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setVolume(volume: Float64, callback: AsyncCallback<Unit>): Unit
    /**
     * Obtains the volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Volume, in the range [0.0, 1.0].
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getVolume(): Float64
    /**
     * Sets a volume ramp. This API returns the result synchronously.
     *
     * @param { Float64 } volume - Target volume, within the range [0.0, 1.0].
     * @param { Int32 } duration - Time range during which the ramp applies, in ms.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setVolumeWithRamp(volume: Float64, duration: Int32): Unit
    /**
     * Obtains the minimum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Minimum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMinStreamVolumeSync(): Float64
    /**
     * Obtains the maximum volume of the audio stream. This API returns the result synchronously.
     *
     * @returns { Float64 } Maximum volume of the audio stream, which ranges from 0.0 to 1.0.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getMaxStreamVolumeSync(): Float64
    /**
     * Obtains the number of underflow audio frames in the audio stream that is being played. This API returns the
     * result synchronously.
     *
     * @returns { UInt32 } Number of underflow audio frames.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getUnderflowCountSync(): UInt32
    /**
     * Obtains the output device information of the audio stream. This API returns the result synchronously.
     *
     * @returns { ?AudioDeviceDescriptors } Output device information.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func getCurrentOutputDevicesSync(): ?AudioDeviceDescriptors
    /**
     * Sets the audio channel blending mode. This API returns the result synchronously.
     *
     * @param { ChannelBlendMode } mode - Audio channel blending mode.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800103 - State error. Operation is not permitted at current state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setChannelBlendMode(mode: ChannelBlendMode): Unit
    /**
     * Sets the silent mode in concurrent playback for the audio stream.
     *
     * If the silent mode in concurrent playback is enabled, the system mutes the audio stream and does not interrupt
     * other audio streams. If the silent mode in concurrent playback is disabled, the audio stream can gain focus based
     * on the system focus strategy.
     *
     * @param { Bool } on - Whether to enable or disable the silent mode in concurrent playback for the audio stream.
     *     **true** to enable, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func setSilentModeAndMixWithOthers(on: Bool): Unit
    /**
     * Obtains the silent mode in concurrent playback for the audio stream.
     *
     * @returns { Bool } Enabled status of the silent mode in concurrent playback. **true** if enabled, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getSilentModeAndMixWithOthers(): Bool
    /**
     * Temporarily changes the current audio device. This API uses an asynchronous callback to return the result.
     * This function applies on audiorenderers whose StreamUsage are
     * STREAM_USAGE_VOICE_COMMUNICATION/STREAM_USAGE_VIDEO_COMMUNICATION/STREAM_USAGE_VOICE_MESSAGE.
     * Setting the device will only takes effect if no other accessory such as headphones are in use
     *
     * @param { DeviceType } deviceType - the available deviceTypes are
     *                                    EARPIECE: Built-in earpiece
     *                                    SPEAKER: Built-in speaker
     *                                    DEFAULT: System default output device
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Thrown synchronously if the device type is invalid.
     * @throws { BusinessException } 6800103 - Reported through the callback if the stream usage is unsupported
     *     or the default output device cannot be set.
     * @throws { BusinessException } 6800301 - Reported through the callback if the audio renderer is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func setDefaultOutputDevice(deviceType: DeviceType, callback: AsyncCallback<Unit>): Unit
    /**
     * Listens for audio interrupt events. This method uses a callback to get interrupt events. The interrupt event is
     * triggered when audio playback is interrupted.
     *
     * @param { Callback1Argument<InterruptEvent> } callback - Callback used to listen for interrupt callback.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt",
        throwexception: true
    ]
    public func onAudioInterrupt(callback: Callback1Argument<InterruptEvent>): Unit
    /**
     * Unsubscribes audio interrupt events.
     *
     * @param { Callback1Argument<InterruptEvent> } [callback] - Callback used to listen for interrupt callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public func offAudioInterrupt(callback!: ?Callback1Argument<InterruptEvent> = None): Unit
    /**
     * Subscribes to mark reached events. When the number of frames rendered reaches the value of the frame parameter,
     * the callback is invoked.
     * A new registration replaces the previous callback and frame position.
     *
     * @param { Int64 } frame - Number of frames to trigger the event. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onMarkReach(frame: Int64, callback: Callback1Argument<Int64>): Unit
    /**
     * Unsubscribes from mark reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offMarkReach(callback!: ?Callback1Argument<Int64> = None): Unit
    /**
     * Subscribes to period reached events. When the period of frame rendering reaches the value of frame parameter,
     * the callback is invoked.
     * A nonpositive frame value is ignored. If already subscribed, the first callback and interval are kept.
     *
     * @param { Int64 } frame - Period during which frame rendering is listened. The value must be greater than 0.
     * @param { Callback1Argument<Int64> } callback - Callback invoked when the event is triggered.
     * @throws { BusinessException } 6800301 - Failed to register the callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onPeriodReach(frame: Int64, callback: Callback1Argument<Int64>): Unit
    /**
     * Unsubscribes from period reached events.
     *
     * @param { Callback1Argument<Int64> } [callback] - Callback invoked when the event is triggered.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offPeriodReach(callback!: ?Callback1Argument<Int64> = None): Unit
    /**
     * Subscribes audio renderer state change event callback.
     *
     * @param { Callback1Argument<AudioState> } callback - Callback invoked when state change.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onStateChange(callback: Callback1Argument<AudioState>): Unit
    /**
     * Unsubscribes audio state change event callback.
     *
     * @param { Callback1Argument<AudioState> } [callback] - Callback invoked when state change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offStateChange(callback!: ?Callback1Argument<AudioState> = None): Unit
    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChange(callback: Callback1Argument<AudioDeviceDescriptors>): Unit
    /**
     * Subscribes output device change event callback.
     * The event is triggered when output device change for this stream.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } callback - Callback used to listen device change event.
     * @throws { BusinessException } 6800301 - The native object or callback bridge is unavailable. Thrown synchronously.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onOutputDeviceChangeWithInfo(callback: Callback1Argument<AudioStreamDeviceChangeInfo>): Unit
    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offOutputDeviceChange(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit
    /**
     * Unsubscribes output device change event callback.
     *
     * @param { Callback1Argument<AudioStreamDeviceChangeInfo> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offOutputDeviceChangeWithInfo(callback!: ?Callback1Argument<AudioStreamDeviceChangeInfo> = None): Unit
    /**
     * Subscribes to the audio data write event. The event is triggered when the audio buffer is available for writing
     * more data.
     *
     * @param { AudioRendererWriteDataCallback } callback - Audio renderer write data callback.
     * @throws { BusinessException } 6800301 - Thrown if subscribing to audio data write events fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onWriteData(callback: AudioRendererWriteDataCallback): Unit
    /**
     * Unsubscribes from the audio data write event.
     *
     * @param { AudioRendererWriteDataCallback } [callback] - Audio renderer write data callback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offWriteData(callback!: ?AudioRendererWriteDataCallback = None): Unit
}


/**
 * Describes the audio renderer change event.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRendererChangeInfo {
    /**
     * Unique ID of an audio stream.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop streamId: Int32
    /**
     * Audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop rendererInfo: AudioRendererInfo
    /**
     * Audio device description.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public prop deviceDescriptors: AudioDeviceDescriptors
}


/**
 * Describes audio renderer information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioRendererInfo {
    /**
     * Describes audio renderer information.
     *
     * @param { StreamUsage } usage - Audio stream usage.
     * @param { Int32 } rendererFlags - Flags that control the renderer behavior. Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(usage: StreamUsage, rendererFlags: Int32)
    /**
     * Audio stream usage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop usage: StreamUsage
    /**
     * Flags that control the renderer behavior.
     *
     * Set this parameter to **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop rendererFlags: Int32
}


/**
 * Describes audio renderer configurations.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class AudioRendererOptions {
    /**
     * Describes audio renderer configurations.
     *
     * @param { AudioRendererInfo } rendererInfo - Describes audio renderer information.
     * @param { AudioStreamInfo } streamInfo - Describes audio stream information.
     * @param { ?AudioPrivacyType } [privacyType] - Whether the audio stream can be recorded by other applications.
     *     The default value is **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public init(rendererInfo: AudioRendererInfo, streamInfo: AudioStreamInfo, privacyType!: ?AudioPrivacyType = None)
    /**
     * Describes audio stream information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop streamInfo: AudioStreamInfo
    /**
     * Describes audio renderer information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop rendererInfo: AudioRendererInfo
    /**
     * Whether the audio stream can be recorded by other applications. The default value is **0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    public mut prop privacyType: AudioPrivacyType
}


/**
 * Enumerates the audio renderer rates.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum AudioRendererRate {
    /**
     * Normal rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateNormal
    |
    /**
     * Double rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateDouble
    |
    /**
     * 0.5x rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    RenderRateHalf
    | ...
}

/**
 * This interface implements audio routing management.
 *
 * Before calling any API in AudioRoutingManager, you must use
 * getRoutingManager to obtain an
 * AudioRoutingManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioRoutingManager {
    /**
     * Obtains the audio devices with a specific flag. This API returns the result synchronously.
     *
     * @param { DeviceFlag } deviceFlag - Audio device flag.
     * @returns { ?AudioDeviceDescriptors } Device list.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getDevicesSync(deviceFlag: DeviceFlag): ?AudioDeviceDescriptors
    /**
     * Subscribes to device change events. When a device is connected/disconnected, registered clients will receive
     * the callback.
     *
     * @param { DeviceFlag } deviceFlag - Audio device flag.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onDeviceChange(deviceFlag: DeviceFlag, callback: Callback1Argument<DeviceChangeAction>): Unit
    /**
     * UnSubscribes to device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used to obtain the device update details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit
    /**
     * Subscribes to available device change events. When a device is connected/disconnected, registered clients will receive
     * the callback.
     *
     * @param { DeviceUsage } deviceUsage - Audio device usage.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onAvailableDeviceChange(deviceUsage: DeviceUsage, callback: Callback1Argument<DeviceChangeAction>): Unit
    /**
     * UnSubscribes to available device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used to obtain the device update details.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit
    /**
     * Subscribes to prefer output device change events. When prefer device for target audio renderer info changes,
     * registered clients will receive the callback.
     *
     * @param { AudioRendererInfo } rendererInfo - Audio renderer information.
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to obtain the changed prefer devices
     *     information.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - Thrown if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onPreferOutputDeviceChangeForRendererInfo(rendererInfo: AudioRendererInfo, callback: Callback1Argument<AudioDeviceDescriptors>): Unit
    /**
     * UnSubscribes to prefer output device change events.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used to obtain
     *     the changed prefer devices in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offPreferOutputDeviceChangeForRendererInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit
    /**
     * Obtains the available audio devices. This API returns the result synchronously.
     *
     * @param { DeviceUsage } deviceUsage - Audio device type (classified by usage).
     * @returns { ?AudioDeviceDescriptors } Device list.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getAvailableDevices(deviceUsage: DeviceUsage): ?AudioDeviceDescriptors
    /**
     * Gets preferred input device for target audio capturer info.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @returns { ?AudioDeviceDescriptors } Information about the input device with the highest priority.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getPreferredInputDeviceForCapturerInfoSync(capturerInfo: AudioCapturerInfo): ?AudioDeviceDescriptors
    /**
     * Obtains the output device with the highest priority based on the audio renderer information. This API returns the
     * result synchronously.
     *
     * @param { AudioRendererInfo } rendererInfo - Audio renderer information.
     * @returns { AudioDeviceDescriptors } Information about the output device with the highest priority.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func getPreferredOutputDeviceForRendererInfoSync(rendererInfo: AudioRendererInfo): AudioDeviceDescriptors
    /**
     * Subscribes to preferred input device change events. When preferred device for target
     * audio capturer info changes, registered clients will receive the callback.
     *
     * @param { AudioCapturerInfo } capturerInfo - Audio capturer information.
     * @param { Callback1Argument<AudioDeviceDescriptors> } callback - Callback used to obtain the
     *     changed preferred devices information.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - Thrown synchronously if registering the callback fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onPreferredInputDeviceChangeForCapturerInfo(capturerInfo: AudioCapturerInfo, callback: Callback1Argument<AudioDeviceDescriptors>): Unit
    /**
     * Unsubscribes to preferred input device change events.
     *
     * @param { Callback1Argument<AudioDeviceDescriptors> } [callback] - Callback used to obtain
     *     the changed preferred devices in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offPreferredInputDeviceChangeForCapturerInfo(callback!: ?Callback1Argument<AudioDeviceDescriptors> = None): Unit
}


/**
 * Enumerates the audio sample formats.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSampleFormat {
    /**
     * Invalid format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatInvalid
    |
    /**
     * Unsigned 8-bit integer.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatU8
    |
    /**
     * Signed 16-bit integer, little endian.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS16le
    |
    /**
     * Signed 24-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS24le
    |
    /**
     * Signed 32-bit integer, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatS32le
    |
    /**
     * Signed 32-bit floating-point number, little endian.
     *
     * Due to system restrictions, only some devices support this sampling format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleFormatF32le
    | ...
}

/**
 * Enumerates the audio sampling rates. The sampling rates supported vary according to the device in use.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSamplingRate {
    /**
     * The sampling rate is 8000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate8000
    |
    /**
     * The sampling rate is 11025.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate11025
    |
    /**
     * The sampling rate is 12000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate12000
    |
    /**
     * The sampling rate is 16000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate16000
    |
    /**
     * The sampling rate is 22050.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate22050
    |
    /**
     * The sampling rate is 24000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate24000
    |
    /**
     * The sampling rate is 32000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate32000
    |
    /**
     * The sampling rate is 44100.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate44100
    |
    /**
     * The sampling rate is 48000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate48000
    |
    /**
     * The sampling rate is 64000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate64000
    |
    /**
     * The sampling rate is 88200.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate88200
    |
    /**
     * The sampling rate is 96000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate96000
    |
    /**
     * The sampling rate is 176400.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate176400
    |
    /**
     * The sampling rate is 192000.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SampleRate192000
    | ...
}

/**
 * Enumerates the audio ring modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioRingMode {
    /**
     * Silent mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeSilent
    |
    /**
     * Vibration mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeVibrate
    |
    /**
     * Normal mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    RingerModeNormal
    | ...
}

/**
 * Enumerates the audio scenes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Communication"
]
public enum AudioScene {
    /**
     * Default audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneDefault
    |
    /**
     * Ringing audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneRinging
    |
    /**
     * Phone call audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioScenePhoneCall
    |
    /**
     * Voice chat audio scene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    AudioSceneVoiceChat
    | ...
}

/**
 * Describes the event indicating that an audio session is deactivated.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionDeactivatedEvent {
    /**
     * Reason for deactivating an audio session.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop reason: AudioSessionDeactivatedReason
}


/**
 * Enumerates the reasons for deactivating an audio session.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioSessionDeactivatedReason {
    /**
     * The application focus is preempted.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    DeactivatedLowerPriority
    |
    /**
     * The audio session times out.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    DeactivatedTimeout
    | ...
}

/**
 * This interface implements audio session management.
 *
 * Before calling any API in AudioSessionManager, you must use
 * getSessionManager to obtain an
 * AudioSessionManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 12.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionManager {
    /**
     * Activates an audio session. This API uses an asynchronous callback to return the result.
     *
     * @param { AudioSessionStrategy } strategy - Audio session strategy.
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system. Possible causes:
     *     1.Focus preemption failure.
     *     2.Audio server process died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func activateAudioSession(strategy: AudioSessionStrategy, callback: AsyncCallback<Unit>): Unit
    /**
     * Deactivates this audio session. This API uses an asynchronous callback to return the result.
     *
     * @param { AsyncCallback<Unit> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined**; otherwise, **err** is an error object.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system. Possible causes:
     *     1.The audio session is not existed or has been released.
     *     2.Audio server process died.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func deactivateAudioSession(callback: AsyncCallback<Unit>): Unit
    /**
     * Checks whether this audio session is activated.
     *
     * @returns { Bool } Check result for whether the audio session is activated. **true** if activated, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func isAudioSessionActivated(): Bool
    /**
     * Listens for audio session deactivated event. When the audio session is deactivated,
     * registered clients will receive the callback.
     *
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } callback -
     *     Callback invoked for the audio session deactivated event. [since 23]
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core",
        throwexception: true
    ]
    public func onAudioSessionDeactivated(callback: Callback1Argument<AudioSessionDeactivatedEvent>): Unit
    /**
     * Unsubscribes to audio session deactivated event.
     *
     * @param { Callback1Argument<AudioSessionDeactivatedEvent> } [callback] - Callback invoked for
     *     the audio session deactivated event. [since 23]
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func offAudioSessionDeactivated(callback!: ?Callback1Argument<AudioSessionDeactivatedEvent> = None): Unit
    /**
     * Subscribes to available device change events. When a device is connected/disconnected, registered clients
     * will receive the callback.
     *
     * @param { DeviceUsage } deviceUsage - Audio device usage to filter available devices.
     * @param { Callback1Argument<DeviceChangeAction> } callback - Callback used to obtain the device update details.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device",
        throwexception: true
    ]
    public func onAvailableDeviceChange(deviceUsage: DeviceUsage, callback: Callback1Argument<DeviceChangeAction>): Unit
    /**
     * Unsubscribes to available device change events.
     *
     * @param { Callback1Argument<DeviceChangeAction> } [callback] - Callback used in subscribe.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func offAvailableDeviceChange(callback!: ?Callback1Argument<DeviceChangeAction> = None): Unit
}


/**
 * Describes an audio session strategy.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioSessionStrategy {
    /**
     * Describes an audio session strategy.
     *
     * @param { AudioConcurrencyMode } concurrencyMode - Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(concurrencyMode: AudioConcurrencyMode)
    /**
     * Audio concurrency mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop concurrencyMode: AudioConcurrencyMode
}


/**
 * Enumerates the audio states.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum AudioState {
    /**
     * Invalid state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateInvalid
    |
    /**
     * Creating instance state.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateNew
    |
    /**
     * Prepared.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePrepared
    |
    /**
     * Running.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateRunning
    |
    /**
     * Stopped.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateStopped
    |
    /**
     * Released.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StateReleased
    |
    /**
     * Paused.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StatePaused
    | ...
}

/**
 * Describes the event received by the application when the audio stream device is changed.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class AudioStreamDeviceChangeInfo {
    /**
     * Audio device descriptors after change.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop devices: AudioDeviceDescriptors
    /**
     * Audio stream device change reason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop changeReason: AudioStreamDeviceChangeReason
}


/**
 * Enumerates the reasons for audio stream device changes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum AudioStreamDeviceChangeReason {
    /**
     * Unknown reason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonUnknown
    |
    /**
     * A new device is available.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonNewDeviceAvailable
    |
    /**
     * The old device is unavailable. When this reason is reported, consider pausing audio playback.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOldDeviceUnavailable
    |
    /**
     * Forcibly selected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonOverrode
    |
    /**
     * The audio session has been activated.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonSessionActivated
    |
    /**
     * An audio stream with higher priority appears.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    ReasonStreamPriorityChanged
    | ...
}

/**
 * Describes audio stream information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioStreamInfo {
    /**
     * Describes audio stream information.
     *
     * @param { AudioChannel } channels - Number of audio channels.
     * @param { AudioEncodingType } encodingType - Audio encoding type.
     * @param { AudioSampleFormat } sampleFormat - Audio sample format.
     * @param { AudioSamplingRate } samplingRate - Audio sampling rate.
     * @param { ?AudioChannelLayout } [channelLayout] - Audio channel layout. The default value is **0x0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public init(channels: AudioChannel, encodingType: AudioEncodingType, sampleFormat: AudioSampleFormat, samplingRate: AudioSamplingRate, channelLayout!: ?AudioChannelLayout = None)
    /**
     * Audio sampling rate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop samplingRate: AudioSamplingRate
    /**
     * Number of audio channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop channels: AudioChannel
    /**
     * Audio sample format.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop sampleFormat: AudioSampleFormat
    /**
     * Audio encoding type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop encodingType: AudioEncodingType
    /**
     * Audio channel layout. The default value is **0x0**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public mut prop channelLayout: AudioChannelLayout
}


/**
 * This interface implements audio stream management.
 *
 * Before calling any API in AudioStreamManager, you must use
 * getStreamManager to obtain an
 * AudioStreamManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public class AudioStreamManager {
    /**
     * Obtains the information about this audio renderer. This API returns the result synchronously.
     *
     * > **NOTE**
     * >
     * > The audio renderer information returned by this API may include internal audio playback streams, such as
     * > cellular calls and ultrasonic streams.
     *
     * @returns { ?AudioRendererChangeInfoArray } Audio renderer information.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func getCurrentAudioRendererInfoArraySync(): ?AudioRendererChangeInfoArray
    /**
     * Obtains the information about this audio capturer. This API returns the result synchronously.
     *
     * > **NOTE**
     * >
     * > The audio capturer information returned by this API may include internal audio recording streams, such as voice
     * > wakeup and cellular calls.
     *
     * @returns { ?AudioCapturerChangeInfoArray } Audio capturer information.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func getCurrentAudioCapturerInfoArraySync(): ?AudioCapturerChangeInfoArray
    /**
     * Obtains information about the audio effect mode in use. This API returns the result synchronously.
     *
     * @param { StreamUsage } usage - Audio stream usage.
     * @returns { ?AudioEffectInfoArray } Information about the audio effect mode.
     *     Returns Some([]) if the result is empty, and None if the query fails.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func getAudioEffectInfoArraySync(usage: StreamUsage): ?AudioEffectInfoArray
    /**
     * Listens for audio renderer change events. When there is any audio renderer change,
     * registered clients will receive the callback.
     *
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioRendererChangeInfoArray> } callback - Callback invoked for the audio renderer change
     *     event.
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer",
        throwexception: true
    ]
    public func onAudioRendererChange(callback: Callback1Argument<AudioRendererChangeInfoArray>): Unit
    /**
     * Unsubscribes to audio renderer change events.
     *
     * @param { Callback1Argument<AudioRendererChangeInfoArray> } [callback] - Callback invoked for the audio renderer change
     *     event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func offAudioRendererChange(callback!: ?Callback1Argument<AudioRendererChangeInfoArray> = None): Unit
    /**
     * Listens for audio capturer change events. When there is any audio capturer change,
     * registered clients will receive the callback.
     *
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfoArray> } callback - Callback invoked for the audio capturer change
     *     event.
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer",
        throwexception: true
    ]
    public func onAudioCapturerChange(callback: Callback1Argument<AudioCapturerChangeInfoArray>): Unit
    /**
     * Unsubscribes to audio capturer change events.
     *
     * @param { Callback1Argument<AudioCapturerChangeInfoArray> } [callback] - Callback invoked for the audio capturer change
     *     event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Capturer"
    ]
    public func offAudioCapturerChange(callback!: ?Callback1Argument<AudioCapturerChangeInfoArray> = None): Unit
}


/**
 * This interface implements audio volume management.
 *
 * Before calling any API in AudioVolumeManager, you must use
 * getVolumeManager to obtain an
 * AudioVolumeManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class AudioVolumeManager {
    /**
     * Obtains a VolumeGroupManager instance. This API returns the result synchronously.
     *
     * @param { Int32 } groupId - Volume group ID. The default value is **DEFAULT_VOLUME_GROUP_ID**.
     * @returns { AudioVolumeGroupManager } VolumeGroupManager instance.
     * @throws { BusinessException } 6800101 - The specified volume group is invalid or cannot be obtained.
     * @throws { BusinessException } 6800301 - The audio volume manager instance is unavailable.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getVolumeGroupManagerSync(groupId: Int32): AudioVolumeGroupManager
}


/**
 * This interface implements volume management for an audio group.
 *
 * Before calling any API in AudioVolumeGroupManager, you must use
 * getVolumeGroupManagerSync
 * to obtain an AudioVolumeGroupManager instance.
 *
 * > **NOTE**
 * >
 * > - The initial APIs of this interface are supported since API version 9.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public class AudioVolumeGroupManager {
    /**
     * Listens for ringer mode change events. This method uses a callback to get ringer mode changes.
     *
     * If the audio service cannot register the listener, the system logs the error.
     *
     * @param { Callback1Argument<AudioRingMode> } callback - Callback used to get the updated ringer mode.
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func onRingerModeChange(callback: Callback1Argument<AudioRingMode>): Unit
    /**
     * Unsubscribes to the ringer mode state change events.
     *
     * @param { Callback1Argument<AudioRingMode> } [callback] - Callback used to get the updated ringer mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func offRingerModeChange(callback!: ?Callback1Argument<AudioRingMode> = None): Unit
    /**
     * Listens for system microphone state change events. This method uses a callback to get microphone change events.
     *
     * @param { Callback1Argument<MicStateChangeEvent> } callback - Callback used to get the system microphone state change
     *     event.
     * @throws { BusinessException } 6800301 - Thrown synchronously if the native object or callback bridge is invalid.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func onMicStateChange(callback: Callback1Argument<MicStateChangeEvent>): Unit
    /**
     * Unsubscribes to the microphone state change events.
     *
     * @param { Callback1Argument<MicStateChangeEvent> } [callback] - Callback used to get the system microphone state change
     *     event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func offMicStateChange(callback!: ?Callback1Argument<MicStateChangeEvent> = None): Unit
    /**
     * Obtains the maximum amplitude (in the range [0, 1]) of the audio stream for an input device. This API uses an
     * asynchronous callback to return the result.
     *
     * @param { AudioDeviceDescriptor } inputDevice - Descriptor of the target device.
     * @param { AsyncCallback<Float32> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined** and **data** is the maximum amplitude, which is in the range [0, 1]; otherwise,
     *     **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMaxAmplitudeForInputDevice(inputDevice: AudioDeviceDescriptor, callback: AsyncCallback<Float32>): Unit
    /**
     * Obtains the maximum amplitude (in the range [0, 1]) of the audio stream for an output device. This API uses an
     * asynchronous callback to return the result.
     *
     * @param { AudioDeviceDescriptor } outputDevice - Descriptor of the target device.
     * @param { AsyncCallback<Float32> } callback - Callback used to return the result. If the operation is successful,
     *     **err** is **undefined** and **data** is the maximum amplitude, which is in the range [0, 1]; otherwise,
     *     **err** is an error object.
     * @throws { BusinessException } 6800101 - Parameter verification failed. The parameter value is invalid.
     * @throws { BusinessException } 6800301 - System error. An unexpected error occurred in audio system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume",
        throwexception: true
    ]
    public func getMaxAmplitudeForOutputDevice(outputDevice: AudioDeviceDescriptor, callback: AsyncCallback<Float32>): Unit
    /**
     * Obtains the ringer mode. This API returns the result synchronously.
     *
     * @returns { AudioRingMode } Ringer mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func getRingerModeSync(): AudioRingMode
    /**
     * Checks whether the microphone is muted. This API returns the result synchronously.
     *
     * @returns { Bool } Check result for whether the microphone is muted. **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func isMicrophoneMuteSync(): Bool
    /**
     * Checks whether the fixed volume mode is enabled. When the fixed volume mode is enabled, the volume cannot be
     * adjusted. This API returns the result synchronously.
     *
     * @returns { Bool } Check result for whether the fixed volume mode is enabled. **true** if enabled, **false**
     *     otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Volume"
    ]
    public func isVolumeUnadjustable(): Bool
}


/**
 * Enumerates the audio channel blending modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum ChannelBlendMode {
    /**
     * No channel process.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeDefault
    |
    /**
     * Blends the left and right channels together.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeBlendLr
    |
    /**
     * Copies the left channel and applies it to both the left and right channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeAllLeft
    |
    /**
     * Copies the right channel and applies it to both the left and right channels.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    ModeAllRight
    | ...
}


/**
 * Describes the device connection status and device information.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class DeviceChangeAction {
    /**
     * Device information.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop deviceDescriptors: AudioDeviceDescriptors
    /**
     * Device change type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop deviceChangeType: DeviceChangeType
}


/**
 * Enumerates the device connection statuses.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceChangeType {
    /**
     * Connected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Connect
    |
    /**
     * Disconnected.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Disconnect
    | ...
}

/**
 * Enumerates the audio device flags.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceFlag {
    /**
     * Output devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevicesFlag
    |
    /**
     * Input devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevicesFlag
    |
    /**
     * All devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllDevicesFlag
    | ...
}

/**
 * Enumerates the device roles.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceRole {
    /**
     * Input role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    InputDevice
    |
    /**
     * Output role.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    OutputDevice
    | ...
}

/**
 * Enumerates the device types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceType {
    /**
     * Invalid device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Invalid
    |
    /**
     * Built-in earpiece.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Earpiece
    |
    /**
     * Built-in speaker.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Speaker
    |
    /**
     * Wired headset with a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadset
    |
    /**
     * Wired headset without a microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    WiredHeadphones
    |
    /**
     * Bluetooth device using Synchronous Connection Oriented (SCO) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothSco
    |
    /**
     * Bluetooth device using Advanced Audio Distribution Profile (A2DP) links.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    BluetoothA2dp
    |
    /**
     * Built-in microphone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Mic
    |
    /**
     * USB Type-C headset.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbHeadset
    |
    /**
     * Display port (DP), which is used to connect to external devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    DisplayPort
    |
    /**
     * Remote cast device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteCast
    |
    /**
     * USB device (excluding USB headsets).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    UsbDevice
    |
    /**
     * HDMI device (such as HDMI, ARC, and eARC).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Hdmi
    |
    /**
     * Wired digital device (such as S/PDIF).
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    LineDigital
    |
    /**
     * Distributed device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    RemoteDaudio
    |
    /**
     * Hearing aid audio device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    HearingAid
    |
    /**
     * Nearlink device. This original device type can be obtained after it is declared via
     * **declareDeviceTypesCompatibility**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Nearlink
    |
    /**
     * System private device. This device is a private device within the system, and applications can ignore it.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    SystemPrivate
    |
    /**
     * Default device type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    Default
    | ...
}

/**
 * Enumerates the audio device types by usage.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public enum DeviceUsage {
    /**
     * Media output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaOutputDevices
    |
    /**
     * Media input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    MediaInputDevices
    |
    /**
     * All media devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllMediaDevices
    |
    /**
     * Call output device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallOutputDevices
    |
    /**
     * Call input device.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    CallInputDevices
    |
    /**
     * All call devices.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    AllCallDevices
    | ...
}

/**
 * Describes the interruption event received by the application when the audio is interrupted.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public class InterruptEvent {
    /**
     * Whether the audio interruption is forcibly taken by the system or taken by an application.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop forceType: InterruptForceType
    /**
     * Whether the audio interruption has started or ended.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop eventType: InterruptType
    /**
     * Hint provided along the interruption to provide information related to the interruption event.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public mut prop hintType: InterruptHint
}


/**
 * Enumerates the types of force that causes audio interruption.
 *
 * The force type is obtained when an InterruptEvent is received.
 *
 * This type specifies whether audio interruption is forcibly performed by the system. The operation information (such
 * as audio pause or stop) can be obtained through InterruptHint. For details about the
 * audio interruption policy, see Introduction to Audio Focus.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptForceType {
    /**
     * The operation is forcibly performed by the system.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptForce
    |
    /**
     * The operation will not be performed by the system. InterruptHint is used to provide
     * recommended operations for the application, and the application can determine the next processing mode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptShare
    | ...
}

/**
 * Enumerates the hints provided along with audio interruption.
 *
 * The hint is obtained when an InterruptEvent is received.
 *
 * The hint specifies the operation (such as audio pause or volume adjustment) to be performed on audio streams based
 * on the focus strategy.
 *
 * You can determine whether the operation is forcibly performed by the system based on
 * InterruptForceType in **InterruptEvent**. For details, see
 * Introduction to Audio Focus.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptHint {
    /**
     * None.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintNone
    |
    /**
     * A hint is displayed, indicating that the audio stream is restored. The application can proactively trigger
     * operations related to rendering or recording.
     *
     * This operation cannot be forcibly performed by the system, and the corresponding
     * InterruptForceType must be **INTERRUPT_SHARE**.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintResume
    |
    /**
     * A hint is displayed, indicating that the audio stream is paused and the audio focus is lost temporarily.
     *
     * When the audio focus is available, the **INTERRUPT_HINT_RESUME** event is received.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintPause
    |
    /**
     * A hint is displayed, indicating that the audio stream stops and the audio focus is lost.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintStop
    |
    /**
     * A hint is displayed, indicating that audio ducking starts and the audio is played at a lower volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintDuck
    |
    /**
     * A hint is displayed, indicating that audio ducking ends and the audio is played at the normal volume.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptHintUnduck
    | ...
}

/**
 * Enumerates the audio interruption modes.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Interrupt"
]
public enum InterruptMode {
    /**
     * Mode that different stream share one interrupt unit.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    ShareMode
    |
    /**
     * Mode that each stream has independent interrupt unit.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    IndependentMode
    | ...
}

/**
 * Enumerates the audio interruption types.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer"
]
public enum InterruptType {
    /**
     * Audio interruption started.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptTypeBegin
    |
    /**
     * Audio interruption ended.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    InterruptTypeEnd
    | ...
}

/**
 * Describes the event received by the application when the microphone mute status is changed.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Device"
]
public class MicStateChangeEvent {
    /**
     * Mute status of the microphone **true** if muted, **false** otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public mut prop mute: Bool
}


/**
 * Enumerates the types of audio streams captured.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum SourceType {
    /**
     * Invalid audio source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeInvalid
    |
    /**
     * Mic source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeMic
    |
    /**
     * Voice recognition source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceRecognition
    |
    /**
     * Voice communication source. (The 3A algorithm is not enabled if recording is started independently. It is enabled
     * when the AudioRenderer of the STREAM_USAGE_VOICE_COMMUNICATION or
     * STREAM_USAGE_VIDEO_COMMUNICATION type is also used to start playback.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceCommunication
    |
    /**
     * Voice message source.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeVoiceMessage
    |
    /**
     * Camcorder source type.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    SourceTypeCamcorder
    | ...
}

/**
 * Enumerates the types of audio streams played.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public enum StreamUsage {
    /**
     * Unknown content.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageUnknown
    |
    /**
     * Music.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageMusic
    |
    /**
     * VoIP voice call. (The 3A algorithm is enabled when this stream starts.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceCommunication
    |
    /**
     * Voice assistant.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceAssistant
    |
    /**
     * Audio stream for alarming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAlarm
    |
    /**
     * Voice message.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVoiceMessage
    |
    /**
     * Ringtone.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageRingtone
    |
    /**
     * Notification.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageNotification
    |
    /**
     * Accessibility.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAccessibility
    |
    /**
     * Movie or video.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageMovie
    |
    /**
     * Gaming.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageGame
    |
    /**
     * Audiobooks (including crosstalks and storytelling), news radio, and podcasts.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageAudiobook
    |
    /**
     * Navigation.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageNavigation
    |
    /**
     * VoIP video call. (The 3A algorithm is enabled when this stream starts.)
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    StreamUsageVideoCommunication
    | ...
}

/**
 * Defines an AudioCapturerChangeInfo array, which is read-only.
 */
public type AudioCapturerChangeInfoArray = Array<AudioCapturerChangeInfo>

/**
 * Defines an AudioDeviceDescriptor array, which is read-
 * only.
 */
public type AudioDeviceDescriptors = Array<AudioDeviceDescriptor>

/**
 * Defines an array that contains the audio effect mode corresponding to a specific audio content type (specified by
 * **ContentType**) and audio stream usage (specified by **StreamUsage**). The
 * AudioEffectMode array is read-only.
 */
public type AudioEffectInfoArray = Array<AudioEffectMode>

/**
 * Defines an AudioRendererChangeInfo array, which is read-only.
 */
public type AudioRendererChangeInfoArray = Array<AudioRendererChangeInfo>

/**
 * Defines the callback function used to write data to the audio renderer. Once the callback function finishes its
 * execution, the audio service queues the data pointed to by **data** for playback. Therefore, do not change the data
 * outside the callback. It is crucial to fill **data** with the exact length of data designated for playback;
 * otherwise, noises may occur during playback.
 *
 * @param { ArrayBuffer } data - Data to be written to the buffer.
 * @returns { ?AudioDataCallbackResult } If **void** or **AudioDataCallbackResult.VALID** is returned, the data
 *     is valid and the audio data is played. If **AudioDataCallbackResult.INVALID** is returned, the data is invalid
 *     and the audio data is not played.
 */
public type AudioRendererWriteDataCallback = Callback1ArgumentWithReturn<ArrayBuffer, ?AudioDataCallbackResult>

/**
 * Define default interrupt group id for audio.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Interrupt"
]
public const DEFAULT_INTERRUPT_GROUP_ID: Int32 = 1

/**
 * Define default volume group id for audio.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Volume"
]
public const DEFAULT_VOLUME_GROUP_ID: Int32 = 1

/**
 * Obtains an AudioManager instance.
 *
 * @returns { ?AudioManager } AudioManager instance, or None if the manager cannot be obtained.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Core"
]
public func getAudioManager(): ?AudioManager

/**
 * Creates an AudioCapturer instance. This API uses an asynchronous callback to return the result.
 *
 * @param { AudioCapturerOptions } options - Capturer configurations.
 * @param { AsyncCallback<AudioCapturer> } callback - Callback used to return the result. If the operation is
 *     successful, **err** is **undefined** and **data** is the AudioCapturer instance obtained; otherwise, **err** is
 *     an error object.
 * @throws { BusinessException } 6800101 - Thrown before scheduling the callback if the stream uses
 *     AudioSampleFormat.SampleFormatInvalid.
 * @throws { BusinessException } 6800301 - Reported through the callback if native capturer creation fails because of
 *     invalid audio configuration, a permission check failure, or a system error.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Capturer",
    throwexception: true
]
public func createAudioCapturer(options: AudioCapturerOptions, callback: AsyncCallback<AudioCapturer>): Unit

/**
 * Obtains an AudioRenderer instance. This method uses an asynchronous callback to return the renderer
 * instance.
 *
 * The AudioRenderer instance is used to play streaming audio data.
 * When using AudioRenderer apis, there are many instructions for application
 * to achieve better performance and lower power consumption:
 * In music or audiobook background playback situation, you can have low power
 * consumption by following this best practices document **Low-Power Rules in Music Playback Scenarios**.
 * And for navigation situation, you can follow **Low-Power Rules in Navigation and Positioning Scenarios**.
 *
 * Application developer should also be careful when app goes to background, please check if your audio playback
 * is still needed, see **Audio Resources** in best practices document.
 * And avoiding to send silence audio data continuously to waste system resources, otherwise system will take
 * control measures when this behavior is detected, see **Audio Playback** in best practices document.
 *
 * If you want to use AudioRenderer api to implement a music playback application, there are also many interactive
 * scenes to consider, see **Developing an Audio Application** in best practices document.
 *
 * @param { AudioRendererOptions } options - Renderer configurations.
 * @param { AsyncCallback<AudioRenderer> } callback - Callback used to return the result. If the operation is
 *     successful, **err** is **undefined** and **data** is the AudioRenderer instance obtained; otherwise, **err** is
 *     an error object.
 * @throws { BusinessException } 6800101 - Thrown before scheduling the callback if the stream uses
 *     AudioSampleFormat.SampleFormatInvalid.
 * @throws { BusinessException } 6800301 - Reported through the callback if native renderer creation fails.
 */
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.Multimedia.Audio.Renderer",
    throwexception: true
]
public func createAudioRenderer(options: AudioRendererOptions, callback: AsyncCallback<AudioRenderer>): Unit

/** Converts AudioChannel to a string. */
extend AudioChannel <: ToString {
    /**
     * Converts the AudioChannel to its string representation.
     *
     * @returns { String } A string representation of the AudioChannel.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioChannel <: Equatable<AudioChannel> {
    /**
     * Compares this AudioChannel with another for equality.
     *
     * @param { AudioChannel } other - The AudioChannel to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioChannel): Bool
    /**
     * Compares this AudioChannel with another for inequality.
     *
     * @param { AudioChannel } other - The AudioChannel to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioChannel): Bool
}


/** Converts AudioChannelLayout to a string. */
extend AudioChannelLayout <: ToString {
    /**
     * Converts the AudioChannelLayout to its string representation.
     *
     * @returns { String } A string representation of the AudioChannelLayout.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioChannelLayout <: Equatable<AudioChannelLayout> {
    /**
     * Compares this AudioChannelLayout with another for equality.
     *
     * @param { AudioChannelLayout } other - The AudioChannelLayout to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioChannelLayout): Bool
    /**
     * Compares this AudioChannelLayout with another for inequality.
     *
     * @param { AudioChannelLayout } other - The AudioChannelLayout to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioChannelLayout): Bool
}


/** Converts AudioConcurrencyMode to a string. */
extend AudioConcurrencyMode <: ToString {
    /**
     * Converts the AudioConcurrencyMode to its string representation.
     *
     * @returns { String } A string representation of the AudioConcurrencyMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioConcurrencyMode <: Equatable<AudioConcurrencyMode> {
    /**
     * Compares this AudioConcurrencyMode with another for equality.
     *
     * @param { AudioConcurrencyMode } other - The AudioConcurrencyMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioConcurrencyMode): Bool
    /**
     * Compares this AudioConcurrencyMode with another for inequality.
     *
     * @param { AudioConcurrencyMode } other - The AudioConcurrencyMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioConcurrencyMode): Bool
}


/** Converts AudioDataCallbackResult to a string. */
extend AudioDataCallbackResult <: ToString {
    /**
     * Converts the AudioDataCallbackResult to its string representation.
     *
     * @returns { String } A string representation of the AudioDataCallbackResult.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioDataCallbackResult <: Equatable<AudioDataCallbackResult> {
    /**
     * Compares this AudioDataCallbackResult with another for equality.
     *
     * @param { AudioDataCallbackResult } other - The AudioDataCallbackResult to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioDataCallbackResult): Bool
    /**
     * Compares this AudioDataCallbackResult with another for inequality.
     *
     * @param { AudioDataCallbackResult } other - The AudioDataCallbackResult to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioDataCallbackResult): Bool
}


/** Converts AudioErrors to a string. */
extend AudioErrors <: ToString {
    /**
     * Converts the AudioErrors to its string representation.
     *
     * @returns { String } A string representation of the AudioErrors.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioErrors <: Equatable<AudioErrors> {
    /**
     * Compares this AudioErrors with another for equality.
     *
     * @param { AudioErrors } other - The AudioErrors to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioErrors): Bool
    /**
     * Compares this AudioErrors with another for inequality.
     *
     * @param { AudioErrors } other - The AudioErrors to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioErrors): Bool
}


/** Converts AudioPrivacyType to a string. */
extend AudioPrivacyType <: ToString {
    /**
     * Converts the AudioPrivacyType to its string representation.
     *
     * @returns { String } A string representation of the AudioPrivacyType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    public func toString(): String
}
extend AudioPrivacyType <: Equatable<AudioPrivacyType> {
    /**
     * Compares this AudioPrivacyType with another for equality.
     *
     * @param { AudioPrivacyType } other - The AudioPrivacyType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    public operator func ==(other: AudioPrivacyType): Bool
    /**
     * Compares this AudioPrivacyType with another for inequality.
     *
     * @param { AudioPrivacyType } other - The AudioPrivacyType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.PlaybackCapture"
    ]
    public operator func !=(other: AudioPrivacyType): Bool
}


/** Converts AudioRingMode to a string. */
extend AudioRingMode <: ToString {
    /**
     * Converts the AudioRingMode to its string representation.
     *
     * @returns { String } A string representation of the AudioRingMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func toString(): String
}
extend AudioRingMode <: Equatable<AudioRingMode> {
    /**
     * Compares this AudioRingMode with another for equality.
     *
     * @param { AudioRingMode } other - The AudioRingMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public operator func ==(other: AudioRingMode): Bool
    /**
     * Compares this AudioRingMode with another for inequality.
     *
     * @param { AudioRingMode } other - The AudioRingMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public operator func !=(other: AudioRingMode): Bool
}


/** Converts AudioScene to a string. */
extend AudioScene <: ToString {
    /**
     * Converts the AudioScene to its string representation.
     *
     * @returns { String } A string representation of the AudioScene.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public func toString(): String
}
extend AudioScene <: Equatable<AudioScene> {
    /**
     * Compares this AudioScene with another for equality.
     *
     * @param { AudioScene } other - The AudioScene to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public operator func ==(other: AudioScene): Bool
    /**
     * Compares this AudioScene with another for inequality.
     *
     * @param { AudioScene } other - The AudioScene to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Communication"
    ]
    public operator func !=(other: AudioScene): Bool
}


/** Converts AudioEffectMode to a string. */
extend AudioEffectMode <: ToString {
    /**
     * Converts the AudioEffectMode to its string representation.
     *
     * @returns { String } A string representation of the AudioEffectMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func toString(): String
}
extend AudioEffectMode <: Equatable<AudioEffectMode> {
    /**
     * Compares this AudioEffectMode with another for equality.
     *
     * @param { AudioEffectMode } other - The AudioEffectMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func ==(other: AudioEffectMode): Bool
    /**
     * Compares this AudioEffectMode with another for inequality.
     *
     * @param { AudioEffectMode } other - The AudioEffectMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func !=(other: AudioEffectMode): Bool
}


/** Converts AudioEncodingType to a string. */
extend AudioEncodingType <: ToString {
    /**
     * Converts the AudioEncodingType to its string representation.
     *
     * @returns { String } A string representation of the AudioEncodingType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioEncodingType <: Equatable<AudioEncodingType> {
    /**
     * Compares this AudioEncodingType with another for equality.
     *
     * @param { AudioEncodingType } other - The AudioEncodingType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioEncodingType): Bool
    /**
     * Compares this AudioEncodingType with another for inequality.
     *
     * @param { AudioEncodingType } other - The AudioEncodingType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioEncodingType): Bool
}


/** Converts AudioRendererRate to a string. */
extend AudioRendererRate <: ToString {
    /**
     * Converts the AudioRendererRate to its string representation.
     *
     * @returns { String } A string representation of the AudioRendererRate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func toString(): String
}
extend AudioRendererRate <: Equatable<AudioRendererRate> {
    /**
     * Compares this AudioRendererRate with another for equality.
     *
     * @param { AudioRendererRate } other - The AudioRendererRate to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func ==(other: AudioRendererRate): Bool
    /**
     * Compares this AudioRendererRate with another for inequality.
     *
     * @param { AudioRendererRate } other - The AudioRendererRate to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func !=(other: AudioRendererRate): Bool
}


/** Converts AudioSampleFormat to a string. */
extend AudioSampleFormat <: ToString {
    /**
     * Converts the AudioSampleFormat to its string representation.
     *
     * @returns { String } A string representation of the AudioSampleFormat.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioSampleFormat <: Equatable<AudioSampleFormat> {
    /**
     * Compares this AudioSampleFormat with another for equality.
     *
     * @param { AudioSampleFormat } other - The AudioSampleFormat to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioSampleFormat): Bool
    /**
     * Compares this AudioSampleFormat with another for inequality.
     *
     * @param { AudioSampleFormat } other - The AudioSampleFormat to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioSampleFormat): Bool
}


/** Converts AudioSamplingRate to a string. */
extend AudioSamplingRate <: ToString {
    /**
     * Converts the AudioSamplingRate to its string representation.
     *
     * @returns { String } A string representation of the AudioSamplingRate.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioSamplingRate <: Equatable<AudioSamplingRate> {
    /**
     * Compares this AudioSamplingRate with another for equality.
     *
     * @param { AudioSamplingRate } other - The AudioSamplingRate to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioSamplingRate): Bool
    /**
     * Compares this AudioSamplingRate with another for inequality.
     *
     * @param { AudioSamplingRate } other - The AudioSamplingRate to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioSamplingRate): Bool
}


/** Converts AudioSessionDeactivatedReason to a string. */
extend AudioSessionDeactivatedReason <: ToString {
    /**
     * Converts the AudioSessionDeactivatedReason to its string representation.
     *
     * @returns { String } A string representation of the AudioSessionDeactivatedReason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioSessionDeactivatedReason <: Equatable<AudioSessionDeactivatedReason> {
    /**
     * Compares this AudioSessionDeactivatedReason with another for equality.
     *
     * @param { AudioSessionDeactivatedReason } other - The AudioSessionDeactivatedReason to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioSessionDeactivatedReason): Bool
    /**
     * Compares this AudioSessionDeactivatedReason with another for inequality.
     *
     * @param { AudioSessionDeactivatedReason } other - The AudioSessionDeactivatedReason to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioSessionDeactivatedReason): Bool
}


/** Converts AudioState to a string. */
extend AudioState <: ToString {
    /**
     * Converts the AudioState to its string representation.
     *
     * @returns { String } A string representation of the AudioState.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend AudioState <: Equatable<AudioState> {
    /**
     * Compares this AudioState with another for equality.
     *
     * @param { AudioState } other - The AudioState to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: AudioState): Bool
    /**
     * Compares this AudioState with another for inequality.
     *
     * @param { AudioState } other - The AudioState to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: AudioState): Bool
}


/** Converts AudioStreamDeviceChangeReason to a string. */
extend AudioStreamDeviceChangeReason <: ToString {
    /**
     * Converts the AudioStreamDeviceChangeReason to its string representation.
     *
     * @returns { String } A string representation of the AudioStreamDeviceChangeReason.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend AudioStreamDeviceChangeReason <: Equatable<AudioStreamDeviceChangeReason> {
    /**
     * Compares this AudioStreamDeviceChangeReason with another for equality.
     *
     * @param { AudioStreamDeviceChangeReason } other - The AudioStreamDeviceChangeReason to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: AudioStreamDeviceChangeReason): Bool
    /**
     * Compares this AudioStreamDeviceChangeReason with another for inequality.
     *
     * @param { AudioStreamDeviceChangeReason } other - The AudioStreamDeviceChangeReason to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: AudioStreamDeviceChangeReason): Bool
}


/** Converts ChannelBlendMode to a string. */
extend ChannelBlendMode <: ToString {
    /**
     * Converts the ChannelBlendMode to its string representation.
     *
     * @returns { String } A string representation of the ChannelBlendMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend ChannelBlendMode <: Equatable<ChannelBlendMode> {
    /**
     * Compares this ChannelBlendMode with another for equality.
     *
     * @param { ChannelBlendMode } other - The ChannelBlendMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: ChannelBlendMode): Bool
    /**
     * Compares this ChannelBlendMode with another for inequality.
     *
     * @param { ChannelBlendMode } other - The ChannelBlendMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: ChannelBlendMode): Bool
}
/** Converts DeviceChangeType to a string. */
extend DeviceChangeType <: ToString {
    /**
     * Converts the DeviceChangeType to its string representation.
     *
     * @returns { String } A string representation of the DeviceChangeType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend DeviceChangeType <: Equatable<DeviceChangeType> {
    /**
     * Compares this DeviceChangeType with another for equality.
     *
     * @param { DeviceChangeType } other - The DeviceChangeType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: DeviceChangeType): Bool
    /**
     * Compares this DeviceChangeType with another for inequality.
     *
     * @param { DeviceChangeType } other - The DeviceChangeType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: DeviceChangeType): Bool
}


/** Converts DeviceFlag to a string. */
extend DeviceFlag <: ToString {
    /**
     * Converts the DeviceFlag to its string representation.
     *
     * @returns { String } A string representation of the DeviceFlag.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend DeviceFlag <: Equatable<DeviceFlag> {
    /**
     * Compares this DeviceFlag with another for equality.
     *
     * @param { DeviceFlag } other - The DeviceFlag to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: DeviceFlag): Bool
    /**
     * Compares this DeviceFlag with another for inequality.
     *
     * @param { DeviceFlag } other - The DeviceFlag to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: DeviceFlag): Bool
}


/** Converts DeviceRole to a string. */
extend DeviceRole <: ToString {
    /**
     * Converts the DeviceRole to its string representation.
     *
     * @returns { String } A string representation of the DeviceRole.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend DeviceRole <: Equatable<DeviceRole> {
    /**
     * Compares this DeviceRole with another for equality.
     *
     * @param { DeviceRole } other - The DeviceRole to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: DeviceRole): Bool
    /**
     * Compares this DeviceRole with another for inequality.
     *
     * @param { DeviceRole } other - The DeviceRole to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: DeviceRole): Bool
}


/** Converts DeviceType to a string. */
extend DeviceType <: ToString {
    /**
     * Converts the DeviceType to its string representation.
     *
     * @returns { String } A string representation of the DeviceType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend DeviceType <: Equatable<DeviceType> {
    /**
     * Compares this DeviceType with another for equality.
     *
     * @param { DeviceType } other - The DeviceType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: DeviceType): Bool
    /**
     * Compares this DeviceType with another for inequality.
     *
     * @param { DeviceType } other - The DeviceType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: DeviceType): Bool
}


/** Converts DeviceUsage to a string. */
extend DeviceUsage <: ToString {
    /**
     * Converts the DeviceUsage to its string representation.
     *
     * @returns { String } A string representation of the DeviceUsage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public func toString(): String
}
extend DeviceUsage <: Equatable<DeviceUsage> {
    /**
     * Compares this DeviceUsage with another for equality.
     *
     * @param { DeviceUsage } other - The DeviceUsage to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func ==(other: DeviceUsage): Bool
    /**
     * Compares this DeviceUsage with another for inequality.
     *
     * @param { DeviceUsage } other - The DeviceUsage to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Device"
    ]
    public operator func !=(other: DeviceUsage): Bool
}


/** Converts InterruptForceType to a string. */
extend InterruptForceType <: ToString {
    /**
     * Converts the InterruptForceType to its string representation.
     *
     * @returns { String } A string representation of the InterruptForceType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func toString(): String
}
extend InterruptForceType <: Equatable<InterruptForceType> {
    /**
     * Compares this InterruptForceType with another for equality.
     *
     * @param { InterruptForceType } other - The InterruptForceType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func ==(other: InterruptForceType): Bool
    /**
     * Compares this InterruptForceType with another for inequality.
     *
     * @param { InterruptForceType } other - The InterruptForceType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func !=(other: InterruptForceType): Bool
}


/** Converts InterruptHint to a string. */
extend InterruptHint <: ToString {
    /**
     * Converts the InterruptHint to its string representation.
     *
     * @returns { String } A string representation of the InterruptHint.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func toString(): String
}
extend InterruptHint <: Equatable<InterruptHint> {
    /**
     * Compares this InterruptHint with another for equality.
     *
     * @param { InterruptHint } other - The InterruptHint to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func ==(other: InterruptHint): Bool
    /**
     * Compares this InterruptHint with another for inequality.
     *
     * @param { InterruptHint } other - The InterruptHint to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func !=(other: InterruptHint): Bool
}


/** Converts InterruptMode to a string. */
extend InterruptMode <: ToString {
    /**
     * Converts the InterruptMode to its string representation.
     *
     * @returns { String } A string representation of the InterruptMode.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public func toString(): String
}
extend InterruptMode <: Equatable<InterruptMode> {
    /**
     * Compares this InterruptMode with another for equality.
     *
     * @param { InterruptMode } other - The InterruptMode to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public operator func ==(other: InterruptMode): Bool
    /**
     * Compares this InterruptMode with another for inequality.
     *
     * @param { InterruptMode } other - The InterruptMode to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Interrupt"
    ]
    public operator func !=(other: InterruptMode): Bool
}


/** Converts InterruptType to a string. */
extend InterruptType <: ToString {
    /**
     * Converts the InterruptType to its string representation.
     *
     * @returns { String } A string representation of the InterruptType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public func toString(): String
}
extend InterruptType <: Equatable<InterruptType> {
    /**
     * Compares this InterruptType with another for equality.
     *
     * @param { InterruptType } other - The InterruptType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func ==(other: InterruptType): Bool
    /**
     * Compares this InterruptType with another for inequality.
     *
     * @param { InterruptType } other - The InterruptType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Renderer"
    ]
    public operator func !=(other: InterruptType): Bool
}


/** Converts SourceType to a string. */
extend SourceType <: ToString {
    /**
     * Converts the SourceType to its string representation.
     *
     * @returns { String } A string representation of the SourceType.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend SourceType <: Equatable<SourceType> {
    /**
     * Compares this SourceType with another for equality.
     *
     * @param { SourceType } other - The SourceType to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: SourceType): Bool
    /**
     * Compares this SourceType with another for inequality.
     *
     * @param { SourceType } other - The SourceType to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: SourceType): Bool
}


/** Converts StreamUsage to a string. */
extend StreamUsage <: ToString {
    /**
     * Converts the StreamUsage to its string representation.
     *
     * @returns { String } A string representation of the StreamUsage.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public func toString(): String
}
extend StreamUsage <: Equatable<StreamUsage> {
    /**
     * Compares this StreamUsage with another for equality.
     *
     * @param { StreamUsage } other - The StreamUsage to compare with.
     * @returns { Bool } True if both modes are equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func ==(other: StreamUsage): Bool
    /**
     * Compares this StreamUsage with another for inequality.
     *
     * @param { StreamUsage } other - The StreamUsage to compare with.
     * @returns { Bool } True if both modes are not equal, false otherwise.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.Multimedia.Audio.Core"
    ]
    public operator func !=(other: StreamUsage): Bool
}
