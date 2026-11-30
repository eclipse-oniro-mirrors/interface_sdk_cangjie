/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

package ohos.array_buffer

import ohos.labels.APILevel

/**
 * Represents a raw buffer of binary data, which is used to store data for the
 * different typed arrays. ArrayBuffers cannot be read from or written to directly,
 * but can be passed to a typed array to interpret the raw buffer as needed.
 * This type is provided for compatibility purposes, aligning with the existing APIs.
 */
@!APILevel[
    since: "26.1.0"
]
public class ArrayBuffer {
    /**
     * Creates an ArrayBuffer with the given byte length.
     *
     * @param { Int64 } byteLength - Indicates the buffer size in bytes.
     * @throws { IllegalArgumentException } - if byteLength is negative or exceeds the limit.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(byteLength: Int64)

    /**
     * Indicates the length of the ArrayBuffer in bytes.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Selects a range of elements in this ArrayBuffer to create an ArrayBuffer.
     *
     * @param { Int64 } begin - Start index of the range. If a negative number is passed in, it refers to the index of
     *     `begin + arrayBuffer.byteLength`.
     * @param { Int64 } [end] - End index of the range (exclusive). If a negative number is passed in, it refers to the
     *     index of `end + arrayBuffer.byteLength`. The default value is the length of the original ArrayBuffer.
     * @returns { ArrayBuffer } New ArrayBuffer generated.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public func slice(begin: Int64, end!: Option<Int64> = None): ArrayBuffer
}

/**
 * A typed array of 8-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int8Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int8 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int8

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int8 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int8): Unit

    /**
     * Creates an Int8Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates an Int8Array from the given element values.
     *
     * @param { Array<Int8> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int8>)

    /**
     * Creates an Int8Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset - Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int8Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * A typed array of 8-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt8Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt8 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt8

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt8 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt8): Unit

    /**
     * Creates a UInt8Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates a UInt8Array from the given element values.
     *
     * @param { Array<UInt8> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt8>)

    /**
     * Creates a UInt8Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the UInt8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt8Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * A typed array of 16-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int16Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int16 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int16

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int16 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int16): Unit

    /**
     * Creates an Int16Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates an Int16Array from the given element values.
     *
     * @param { Array<Int16> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int16>)

    /**
     * Creates an Int16Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int16Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int16Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * A typed array of 16-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt16Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt16 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt16

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt16 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt16): Unit

    /**
     * Creates a UInt16Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates a UInt16Array from the given element values.
     *
     * @param { Array<UInt16> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt16>)

    /**
     * Creates a UInt16Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the UInt16Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt16Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * A typed array of 32-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int32Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int32

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int32): Unit

    /**
     * Creates an Int32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates an Int32Array from the given element values.
     *
     * @param { Array<Int32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int32>)

    /**
     * Creates an Int32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int32Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int32Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * A typed array of 32-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt32Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt32

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt32): Unit

    /**
     * Creates a UInt32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates a UInt32Array from the given element values.
     *
     * @param { Array<UInt32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt32>)

    /**
     * Creates a UInt32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the UInt32Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt32Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}

/**
 * The typed array represents an array of 32-bit float numbers. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Float32Array {
    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Float32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Float32

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Float32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Float32): Unit

    /**
     * Creates a Float32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64)

    /**
     * Creates a Float32Array from the given element values.
     *
     * @param { Array<Float32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Float32>)

    /**
     * Creates a Float32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Float32Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Float32Array. The default value is **-1**, 
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1)
}