.class Lorg/tukaani/xz/BlockInputStream;
.super Ljava/io/InputStream;
.source "BlockInputStream.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final check:Lorg/tukaani/xz/check/Check;

.field private compressedSizeInHeader:J

.field private compressedSizeLimit:J

.field private endReached:Z

.field private filterChain:Ljava/io/InputStream;

.field private final headerSize:I

.field private final inCounted:Lorg/tukaani/xz/CountingInputStream;

.field private final inData:Ljava/io/DataInputStream;

.field private final tempBuf:[B

.field private uncompressedSize:J

.field private uncompressedSizeInHeader:J

.field private final verifyCheck:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 20
    const-class v0, Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/BlockInputStream;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public constructor <init>(Ljava/io/InputStream;Lorg/tukaani/xz/check/Check;ZIJJLorg/tukaani/xz/ArrayCache;)V
    .registers 35
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "check"    # Lorg/tukaani/xz/check/Check;
    .param p3, "verifyCheck"    # Z
    .param p4, "memoryLimit"    # I
    .param p5, "unpaddedSizeInIndex"    # J
    .param p7, "uncompressedSizeInIndex"    # J
    .param p9, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/tukaani/xz/IndexIndicatorException;
        }
    .end annotation

    .prologue
    .line 42
    invoke-direct/range {p0 .. p0}, Ljava/io/InputStream;-><init>()V

    .line 27
    const-wide/16 v20, -0x1

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    .line 28
    const-wide/16 v20, -0x1

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    .line 31
    const-wide/16 v20, 0x0

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    .line 32
    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lorg/tukaani/xz/BlockInputStream;->endReached:Z

    .line 34
    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [B

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->tempBuf:[B

    .line 43
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    .line 44
    move/from16 v0, p3

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lorg/tukaani/xz/BlockInputStream;->verifyCheck:Z

    .line 45
    new-instance v19, Ljava/io/DataInputStream;

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->inData:Ljava/io/DataInputStream;

    .line 48
    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/BlockInputStream;->inData:Ljava/io/DataInputStream;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    .line 51
    .local v4, "b":I
    if-nez v4, :cond_5e

    .line 52
    new-instance v19, Lorg/tukaani/xz/IndexIndicatorException;

    invoke-direct/range {v19 .. v19}, Lorg/tukaani/xz/IndexIndicatorException;-><init>()V

    throw v19

    .line 55
    :cond_5e
    add-int/lit8 v19, v4, 0x1

    mul-int/lit8 v19, v19, 0x4

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    .line 57
    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v19, v0

    move/from16 v0, v19

    new-array v5, v0, [B

    .line 58
    .local v5, "buf":[B
    const/16 v19, 0x0

    int-to-byte v0, v4

    move/from16 v20, v0

    aput-byte v20, v5, v19

    .line 59
    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/BlockInputStream;->inData:Ljava/io/DataInputStream;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v21, v0

    add-int/lit8 v21, v21, -0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-virtual {v0, v5, v1, v2}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 62
    const/16 v19, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v20, v0

    add-int/lit8 v20, v20, -0x4

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v21, v0

    add-int/lit8 v21, v21, -0x4

    move/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v5, v0, v1, v2}, Lorg/tukaani/xz/common/DecoderUtil;->isCRC32Valid([BIII)Z

    move-result v19

    if-nez v19, :cond_b8

    .line 63
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    const-string v20, "XZ Block Header is corrupt"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 66
    :cond_b8
    const/16 v19, 0x1

    aget-byte v19, v5, v19

    and-int/lit8 v19, v19, 0x3c

    if-eqz v19, :cond_c8

    .line 67
    new-instance v19, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v20, "Unsupported options in XZ Block Header"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 71
    :cond_c8
    const/16 v19, 0x1

    aget-byte v19, v5, v19

    and-int/lit8 v19, v19, 0x3

    add-int/lit8 v10, v19, 0x1

    .line 72
    .local v10, "filterCount":I
    new-array v11, v10, [J

    .line 73
    .local v11, "filterIDs":[J
    new-array v12, v10, [[B

    .line 77
    .local v12, "filterProps":[[B
    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/16 v19, 0x2

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v20, v0

    add-int/lit8 v20, v20, -0x6

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v6, v5, v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 83
    .local v6, "bufStream":Ljava/io/ByteArrayInputStream;
    const-wide v20, 0x7ffffffffffffffcL

    :try_start_ec
    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-long v0, v0

    move-wide/from16 v22, v0

    sub-long v20, v20, v22

    .line 84
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/check/Check;->getSize()I

    move-result v19

    move/from16 v0, v19

    int-to-long v0, v0

    move-wide/from16 v22, v0

    sub-long v20, v20, v22

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    .line 88
    const/16 v19, 0x1

    aget-byte v19, v5, v19

    and-int/lit8 v19, v19, 0x40

    if-eqz v19, :cond_153

    .line 89
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v20

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    .line 91
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    move-wide/from16 v20, v0

    const-wide/16 v22, 0x0

    cmp-long v19, v20, v22

    if-eqz v19, :cond_138

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    move-wide/from16 v20, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    move-wide/from16 v22, v0

    cmp-long v19, v20, v22

    if-lez v19, :cond_147

    .line 93
    :cond_138
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct/range {v19 .. v19}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v19
    :try_end_13e
    .catch Ljava/io/IOException; {:try_start_ec .. :try_end_13e} :catch_13e

    .line 115
    :catch_13e
    move-exception v7

    .line 116
    .local v7, "e":Ljava/io/IOException;
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    const-string v20, "XZ Block Header is corrupt"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 95
    .end local v7    # "e":Ljava/io/IOException;
    :cond_147
    :try_start_147
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    move-wide/from16 v20, v0

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    .line 100
    :cond_153
    const/16 v19, 0x1

    aget-byte v19, v5, v19

    move/from16 v0, v19

    and-int/lit16 v0, v0, 0x80

    move/from16 v19, v0

    if-eqz v19, :cond_169

    .line 101
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v20

    move-wide/from16 v0, v20

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    .line 104
    :cond_169
    const/16 v17, 0x0

    .local v17, "i":I
    :goto_16b
    move/from16 v0, v17

    if-ge v0, v10, :cond_1a1

    .line 105
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v20

    aput-wide v20, v11, v17

    .line 107
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v14

    .line 108
    .local v14, "filterPropsSize":J
    invoke-virtual {v6}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v19

    move/from16 v0, v19

    int-to-long v0, v0

    move-wide/from16 v20, v0

    cmp-long v19, v14, v20

    if-lez v19, :cond_18c

    .line 109
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct/range {v19 .. v19}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v19

    .line 111
    :cond_18c
    long-to-int v0, v14

    move/from16 v19, v0

    move/from16 v0, v19

    new-array v0, v0, [B

    move-object/from16 v19, v0

    aput-object v19, v12, v17

    .line 112
    aget-object v19, v12, v17

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/io/ByteArrayInputStream;->read([B)I
    :try_end_19e
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_19e} :catch_13e

    .line 104
    add-int/lit8 v17, v17, 0x1

    goto :goto_16b

    .line 120
    .end local v14    # "filterPropsSize":J
    :cond_1a1
    invoke-virtual {v6}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v17

    :goto_1a5
    if-lez v17, :cond_1b8

    .line 121
    invoke-virtual {v6}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v19

    if-eqz v19, :cond_1b5

    .line 122
    new-instance v19, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v20, "Unsupported options in XZ Block Header"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 120
    :cond_1b5
    add-int/lit8 v17, v17, -0x1

    goto :goto_1a5

    .line 127
    :cond_1b8
    const-wide/16 v20, -0x1

    cmp-long v19, p5, v20

    if-eqz v19, :cond_236

    .line 131
    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    move/from16 v19, v0

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/check/Check;->getSize()I

    move-result v20

    add-int v16, v19, v20

    .line 132
    .local v16, "headerAndCheckSize":I
    move/from16 v0, v16

    int-to-long v0, v0

    move-wide/from16 v20, v0

    cmp-long v19, v20, p5

    if-ltz v19, :cond_1db

    .line 133
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    const-string v20, "XZ Index does not match a Block Header"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 139
    :cond_1db
    move/from16 v0, v16

    int-to-long v0, v0

    move-wide/from16 v20, v0

    sub-long v8, p5, v20

    .line 141
    .local v8, "compressedSizeFromIndex":J
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    move-wide/from16 v20, v0

    cmp-long v19, v8, v20

    if-gtz v19, :cond_202

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    move-wide/from16 v20, v0

    const-wide/16 v22, -0x1

    cmp-long v19, v20, v22

    if-eqz v19, :cond_20a

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    move-wide/from16 v20, v0

    cmp-long v19, v20, v8

    if-eqz v19, :cond_20a

    .line 144
    :cond_202
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    const-string v20, "XZ Index does not match a Block Header"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 150
    :cond_20a
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    move-wide/from16 v20, v0

    const-wide/16 v22, -0x1

    cmp-long v19, v20, v22

    if-eqz v19, :cond_228

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    move-wide/from16 v20, v0

    cmp-long v19, v20, p7

    if-eqz v19, :cond_228

    .line 152
    new-instance v19, Lorg/tukaani/xz/CorruptedInputException;

    const-string v20, "XZ Index does not match a Block Header"

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 157
    :cond_228
    move-object/from16 v0, p0

    iput-wide v8, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    .line 158
    move-object/from16 v0, p0

    iput-wide v8, v0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    .line 159
    move-wide/from16 v0, p7

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    .line 165
    .end local v8    # "compressedSizeFromIndex":J
    .end local v16    # "headerAndCheckSize":I
    :cond_236
    array-length v0, v11

    move/from16 v19, v0

    move/from16 v0, v19

    new-array v13, v0, [Lorg/tukaani/xz/FilterDecoder;

    .line 167
    .local v13, "filters":[Lorg/tukaani/xz/FilterDecoder;
    const/16 v17, 0x0

    :goto_23f
    array-length v0, v13

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_2a1

    .line 168
    aget-wide v20, v11, v17

    const-wide/16 v22, 0x21

    cmp-long v19, v20, v22

    if-nez v19, :cond_25c

    .line 169
    new-instance v19, Lorg/tukaani/xz/LZMA2Decoder;

    aget-object v20, v12, v17

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/LZMA2Decoder;-><init>([B)V

    aput-object v19, v13, v17

    .line 167
    :goto_259
    add-int/lit8 v17, v17, 0x1

    goto :goto_23f

    .line 171
    :cond_25c
    aget-wide v20, v11, v17

    const-wide/16 v22, 0x3

    cmp-long v19, v20, v22

    if-nez v19, :cond_26e

    .line 172
    new-instance v19, Lorg/tukaani/xz/DeltaDecoder;

    aget-object v20, v12, v17

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/DeltaDecoder;-><init>([B)V

    aput-object v19, v13, v17

    goto :goto_259

    .line 174
    :cond_26e
    aget-wide v20, v11, v17

    invoke-static/range {v20 .. v21}, Lorg/tukaani/xz/BCJDecoder;->isBCJFilterID(J)Z

    move-result v19

    if-eqz v19, :cond_282

    .line 175
    new-instance v19, Lorg/tukaani/xz/BCJDecoder;

    aget-wide v20, v11, v17

    aget-object v22, v12, v17

    invoke-direct/range {v19 .. v22}, Lorg/tukaani/xz/BCJDecoder;-><init>(J[B)V

    aput-object v19, v13, v17

    goto :goto_259

    .line 178
    :cond_282
    new-instance v19, Lorg/tukaani/xz/UnsupportedOptionsException;

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "Unknown Filter ID "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    aget-wide v22, v11, v17

    move-object/from16 v0, v20

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v19 .. v20}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v19

    .line 182
    :cond_2a1
    invoke-static {v13}, Lorg/tukaani/xz/RawCoder;->validate([Lorg/tukaani/xz/FilterCoder;)V

    .line 185
    if-ltz p4, :cond_2d0

    .line 186
    const/16 v18, 0x0

    .line 187
    .local v18, "memoryNeeded":I
    const/16 v17, 0x0

    :goto_2aa
    array-length v0, v13

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_2be

    .line 188
    aget-object v19, v13, v17

    invoke-interface/range {v19 .. v19}, Lorg/tukaani/xz/FilterDecoder;->getMemoryUsage()I

    move-result v19

    add-int v18, v18, v19

    .line 187
    add-int/lit8 v17, v17, 0x1

    goto :goto_2aa

    .line 190
    :cond_2be
    move/from16 v0, v18

    move/from16 v1, p4

    if-le v0, v1, :cond_2d0

    .line 191
    new-instance v19, Lorg/tukaani/xz/MemoryLimitException;

    move-object/from16 v0, v19

    move/from16 v1, v18

    move/from16 v2, p4

    invoke-direct {v0, v1, v2}, Lorg/tukaani/xz/MemoryLimitException;-><init>(II)V

    throw v19

    .line 196
    .end local v18    # "memoryNeeded":I
    :cond_2d0
    new-instance v19, Lorg/tukaani/xz/CountingInputStream;

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CountingInputStream;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->inCounted:Lorg/tukaani/xz/CountingInputStream;

    .line 199
    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/BlockInputStream;->inCounted:Lorg/tukaani/xz/CountingInputStream;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    .line 200
    array-length v0, v13

    move/from16 v19, v0

    add-int/lit8 v17, v19, -0x1

    :goto_2f0
    if-ltz v17, :cond_30d

    .line 201
    aget-object v19, v13, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    move-object/from16 v20, v0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    move-object/from16 v2, p9

    invoke-interface {v0, v1, v2}, Lorg/tukaani/xz/FilterDecoder;->getInputStream(Ljava/io/InputStream;Lorg/tukaani/xz/ArrayCache;)Ljava/io/InputStream;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    .line 200
    add-int/lit8 v17, v17, -0x1

    goto :goto_2f0

    .line 202
    :cond_30d
    return-void
.end method

.method private validate()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v8, -0x1

    .line 252
    iget-object v5, p0, Lorg/tukaani/xz/BlockInputStream;->inCounted:Lorg/tukaani/xz/CountingInputStream;

    invoke-virtual {v5}, Lorg/tukaani/xz/CountingInputStream;->getSize()J

    move-result-wide v0

    .line 256
    .local v0, "compressedSize":J
    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    cmp-long v5, v6, v8

    if-eqz v5, :cond_14

    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeInHeader:J

    cmp-long v5, v6, v0

    if-nez v5, :cond_22

    :cond_14
    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    cmp-long v5, v6, v8

    if-eqz v5, :cond_28

    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    iget-wide v8, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    cmp-long v5, v6, v8

    if-eqz v5, :cond_28

    .line 260
    :cond_22
    new-instance v5, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v5}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v5

    :cond_28
    move-wide v2, v0

    .line 263
    .end local v0    # "compressedSize":J
    .local v2, "compressedSize":J
    const-wide/16 v6, 0x1

    add-long v0, v2, v6

    .end local v2    # "compressedSize":J
    .restart local v0    # "compressedSize":J
    const-wide/16 v6, 0x3

    and-long/2addr v6, v2

    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-eqz v5, :cond_44

    .line 264
    iget-object v5, p0, Lorg/tukaani/xz/BlockInputStream;->inData:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    if-eqz v5, :cond_28

    .line 265
    new-instance v5, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v5}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v5

    .line 268
    :cond_44
    iget-object v5, p0, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    invoke-virtual {v5}, Lorg/tukaani/xz/check/Check;->getSize()I

    move-result v5

    new-array v4, v5, [B

    .line 269
    .local v4, "storedCheck":[B
    iget-object v5, p0, Lorg/tukaani/xz/BlockInputStream;->inData:Ljava/io/DataInputStream;

    invoke-virtual {v5, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .line 270
    iget-boolean v5, p0, Lorg/tukaani/xz/BlockInputStream;->verifyCheck:Z

    if-eqz v5, :cond_86

    iget-object v5, p0, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    invoke-virtual {v5}, Lorg/tukaani/xz/check/Check;->finish()[B

    move-result-object v5

    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_86

    .line 271
    new-instance v5, Lorg/tukaani/xz/CorruptedInputException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Integrity check ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    .line 272
    invoke-virtual {v7}, Lorg/tukaani/xz/check/Check;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") does not match"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 273
    :cond_86
    return-void
.end method


# virtual methods
.method public available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 276
    iget-object v0, p0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .registers 3

    .prologue
    .line 286
    :try_start_0
    iget-object v1, p0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_9

    .line 296
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    .line 297
    return-void

    .line 287
    :catch_9
    move-exception v0

    .line 293
    .local v0, "e":Ljava/io/IOException;
    sget-boolean v1, Lorg/tukaani/xz/BlockInputStream;->$assertionsDisabled:Z

    if-nez v1, :cond_5

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method

.method public getUncompressedSize()J
    .registers 3

    .prologue
    .line 304
    iget-wide v0, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    return-wide v0
.end method

.method public getUnpaddedSize()J
    .registers 5

    .prologue
    .line 300
    iget v0, p0, Lorg/tukaani/xz/BlockInputStream;->headerSize:I

    int-to-long v0, v0

    iget-object v2, p0, Lorg/tukaani/xz/BlockInputStream;->inCounted:Lorg/tukaani/xz/CountingInputStream;

    invoke-virtual {v2}, Lorg/tukaani/xz/CountingInputStream;->getSize()J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    invoke-virtual {v2}, Lorg/tukaani/xz/check/Check;->getSize()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v0, -0x1

    .line 205
    iget-object v1, p0, Lorg/tukaani/xz/BlockInputStream;->tempBuf:[B

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v3, v2}, Lorg/tukaani/xz/BlockInputStream;->read([BII)I

    move-result v1

    if-ne v1, v0, :cond_c

    :goto_b
    return v0

    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/BlockInputStream;->tempBuf:[B

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    goto :goto_b
.end method

.method public read([BII)I
    .registers 16
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v10, 0x0

    const/4 v8, 0x1

    const/4 v3, -0x1

    .line 209
    iget-boolean v4, p0, Lorg/tukaani/xz/BlockInputStream;->endReached:Z

    if-eqz v4, :cond_a

    move v2, v3

    .line 248
    :cond_9
    :goto_9
    return v2

    .line 212
    :cond_a
    iget-object v4, p0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    invoke-virtual {v4, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 214
    .local v2, "ret":I
    if-lez v2, :cond_6b

    .line 215
    iget-boolean v4, p0, Lorg/tukaani/xz/BlockInputStream;->verifyCheck:Z

    if-eqz v4, :cond_1b

    .line 216
    iget-object v4, p0, Lorg/tukaani/xz/BlockInputStream;->check:Lorg/tukaani/xz/check/Check;

    invoke-virtual {v4, p1, p2, v2}, Lorg/tukaani/xz/check/Check;->update([BII)V

    .line 218
    :cond_1b
    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    int-to-long v6, v2

    add-long/2addr v4, v6

    iput-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    .line 221
    iget-object v4, p0, Lorg/tukaani/xz/BlockInputStream;->inCounted:Lorg/tukaani/xz/CountingInputStream;

    invoke-virtual {v4}, Lorg/tukaani/xz/CountingInputStream;->getSize()J

    move-result-wide v0

    .line 222
    .local v0, "compressedSize":J
    cmp-long v4, v0, v10

    if-ltz v4, :cond_47

    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->compressedSizeLimit:J

    cmp-long v4, v0, v4

    if-gtz v4, :cond_47

    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    cmp-long v4, v4, v10

    if-ltz v4, :cond_47

    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_4d

    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_4d

    .line 227
    :cond_47
    new-instance v3, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v3}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v3

    .line 236
    :cond_4d
    if-lt v2, p3, :cond_57

    iget-wide v4, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSize:J

    iget-wide v6, p0, Lorg/tukaani/xz/BlockInputStream;->uncompressedSizeInHeader:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_9

    .line 237
    :cond_57
    iget-object v4, p0, Lorg/tukaani/xz/BlockInputStream;->filterChain:Ljava/io/InputStream;

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v4

    if-eq v4, v3, :cond_65

    .line 238
    new-instance v3, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v3}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v3

    .line 240
    :cond_65
    invoke-direct {p0}, Lorg/tukaani/xz/BlockInputStream;->validate()V

    .line 241
    iput-boolean v8, p0, Lorg/tukaani/xz/BlockInputStream;->endReached:Z

    goto :goto_9

    .line 243
    .end local v0    # "compressedSize":J
    :cond_6b
    if-ne v2, v3, :cond_9

    .line 244
    invoke-direct {p0}, Lorg/tukaani/xz/BlockInputStream;->validate()V

    .line 245
    iput-boolean v8, p0, Lorg/tukaani/xz/BlockInputStream;->endReached:Z

    goto :goto_9
.end method
