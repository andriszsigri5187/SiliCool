.class public Lorg/tukaani/xz/index/IndexDecoder;
.super Lorg/tukaani/xz/index/IndexBase;
.source "IndexDecoder.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private compressedOffset:J

.field private largestBlockSize:J

.field private final memoryUsage:I

.field private recordOffset:I

.field private final streamFlags:Lorg/tukaani/xz/common/StreamFlags;

.field private final streamPadding:J

.field private final uncompressed:[J

.field private uncompressedOffset:J

.field private final unpadded:[J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 22
    const-class v0, Lorg/tukaani/xz/index/IndexDecoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;Lorg/tukaani/xz/common/StreamFlags;JI)V
    .registers 35
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "streamFooterFlags"    # Lorg/tukaani/xz/common/StreamFlags;
    .param p3, "streamPadding"    # J
    .param p5, "memoryLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 44
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Lorg/tukaani/xz/index/IndexBase;-><init>(Lorg/tukaani/xz/XZIOException;)V

    .line 33
    const-wide/16 v24, 0x0

    move-wide/from16 v0, v24

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/index/IndexDecoder;->largestBlockSize:J

    .line 37
    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    .line 38
    const-wide/16 v24, 0x0

    move-wide/from16 v0, v24

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/index/IndexDecoder;->compressedOffset:J

    .line 39
    const-wide/16 v24, 0x0

    move-wide/from16 v0, v24

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    .line 45
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/index/IndexDecoder;->streamFlags:Lorg/tukaani/xz/common/StreamFlags;

    .line 46
    move-wide/from16 v0, p3

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/index/IndexDecoder;->streamPadding:J

    .line 50
    invoke-virtual/range {p1 .. p1}, Lorg/tukaani/xz/SeekableInputStream;->position()J

    move-result-wide v24

    move-object/from16 v0, p2

    iget-wide v0, v0, Lorg/tukaani/xz/common/StreamFlags;->backwardSize:J

    move-wide/from16 v26, v0

    add-long v24, v24, v26

    const-wide/16 v26, 0x4

    sub-long v10, v24, v26

    .line 52
    .local v10, "endPos":J
    new-instance v8, Ljava/util/zip/CRC32;

    invoke-direct {v8}, Ljava/util/zip/CRC32;-><init>()V

    .line 53
    .local v8, "crc32":Ljava/util/zip/CRC32;
    new-instance v13, Ljava/util/zip/CheckedInputStream;

    move-object/from16 v0, p1

    invoke-direct {v13, v0, v8}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    .line 56
    .local v13, "inChecked":Ljava/util/zip/CheckedInputStream;
    invoke-virtual {v13}, Ljava/util/zip/CheckedInputStream;->read()I

    move-result v17

    if-eqz v17, :cond_6c

    .line 57
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 61
    :cond_6c
    :try_start_6c
    invoke-static {v13}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v6

    .line 67
    .local v6, "count":J
    move-object/from16 v0, p2

    iget-wide v0, v0, Lorg/tukaani/xz/common/StreamFlags;->backwardSize:J

    move-wide/from16 v24, v0

    const-wide/16 v26, 0x2

    div-long v24, v24, v26

    cmp-long v17, v6, v24

    if-ltz v17, :cond_97

    .line 68
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17
    :try_end_8a
    .catch Ljava/io/EOFException; {:try_start_6c .. :try_end_8a} :catch_8a

    .line 111
    .end local v6    # "count":J
    :catch_8a
    move-exception v9

    .line 114
    .local v9, "e":Ljava/io/EOFException;
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 72
    .end local v9    # "e":Ljava/io/EOFException;
    .restart local v6    # "count":J
    :cond_97
    const-wide/32 v24, 0x7fffffff

    cmp-long v17, v6, v24

    if-lez v17, :cond_aa

    .line 73
    :try_start_9e
    new-instance v17, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v24, "XZ Index has over 2147483647 Records"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 78
    :cond_aa
    const-wide/16 v24, 0x10

    mul-long v24, v24, v6

    const-wide/16 v26, 0x3ff

    add-long v24, v24, v26

    const-wide/16 v26, 0x400

    div-long v24, v24, v26

    move-wide/from16 v0, v24

    long-to-int v0, v0

    move/from16 v17, v0

    add-int/lit8 v17, v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lorg/tukaani/xz/index/IndexDecoder;->memoryUsage:I

    .line 79
    if-ltz p5, :cond_e3

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->memoryUsage:I

    move/from16 v17, v0

    move/from16 v0, v17

    move/from16 v1, p5

    if-le v0, v1, :cond_e3

    .line 80
    new-instance v17, Lorg/tukaani/xz/MemoryLimitException;

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->memoryUsage:I

    move/from16 v24, v0

    move-object/from16 v0, v17

    move/from16 v1, v24

    move/from16 v2, p5

    invoke-direct {v0, v1, v2}, Lorg/tukaani/xz/MemoryLimitException;-><init>(II)V

    throw v17

    .line 83
    :cond_e3
    long-to-int v0, v6

    move/from16 v17, v0

    move/from16 v0, v17

    new-array v0, v0, [J

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/index/IndexDecoder;->unpadded:[J

    .line 84
    long-to-int v0, v6

    move/from16 v17, v0

    move/from16 v0, v17

    new-array v0, v0, [J

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/index/IndexDecoder;->uncompressed:[J

    .line 85
    const/16 v16, 0x0

    .line 88
    .local v16, "record":I
    long-to-int v12, v6

    .local v12, "i":I
    :goto_104
    if-lez v12, :cond_179

    .line 90
    invoke-static {v13}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v20

    .line 91
    .local v20, "unpaddedSize":J
    invoke-static {v13}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v18

    .line 97
    .local v18, "uncompressedSize":J
    invoke-virtual/range {p1 .. p1}, Lorg/tukaani/xz/SeekableInputStream;->position()J

    move-result-wide v24

    cmp-long v17, v24, v10

    if-lez v17, :cond_122

    .line 98
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 101
    :cond_122
    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->unpadded:[J

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->blocksSum:J

    move-wide/from16 v24, v0

    add-long v24, v24, v20

    aput-wide v24, v17, v16

    .line 102
    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressed:[J

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedSum:J

    move-wide/from16 v24, v0

    add-long v24, v24, v18

    aput-wide v24, v17, v16

    .line 103
    add-int/lit8 v16, v16, 0x1

    .line 104
    move-object/from16 v0, p0

    move-wide/from16 v1, v20

    move-wide/from16 v3, v18

    invoke-super {v0, v1, v2, v3, v4}, Lorg/tukaani/xz/index/IndexBase;->add(JJ)V

    .line 105
    sget-boolean v17, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v17, :cond_166

    move/from16 v0, v16

    int-to-long v0, v0

    move-wide/from16 v24, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->recordCount:J

    move-wide/from16 v26, v0

    cmp-long v17, v24, v26

    if-eqz v17, :cond_166

    new-instance v17, Ljava/lang/AssertionError;

    invoke-direct/range {v17 .. v17}, Ljava/lang/AssertionError;-><init>()V

    throw v17

    .line 108
    :cond_166
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexDecoder;->largestBlockSize:J

    move-wide/from16 v24, v0

    cmp-long v17, v24, v18

    if-gez v17, :cond_176

    .line 109
    move-wide/from16 v0, v18

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/index/IndexDecoder;->largestBlockSize:J
    :try_end_176
    .catch Ljava/io/EOFException; {:try_start_9e .. :try_end_176} :catch_8a

    .line 88
    :cond_176
    add-int/lit8 v12, v12, -0x1

    goto :goto_104

    .line 119
    .end local v18    # "uncompressedSize":J
    .end local v20    # "unpaddedSize":J
    :cond_179
    invoke-virtual/range {p0 .. p0}, Lorg/tukaani/xz/index/IndexDecoder;->getIndexPaddingSize()I

    move-result v14

    .line 120
    .local v14, "indexPaddingSize":I
    invoke-virtual/range {p1 .. p1}, Lorg/tukaani/xz/SeekableInputStream;->position()J

    move-result-wide v24

    int-to-long v0, v14

    move-wide/from16 v26, v0

    add-long v24, v24, v26

    cmp-long v17, v24, v10

    if-eqz v17, :cond_196

    .line 121
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    :cond_196
    move v15, v14

    .line 124
    .end local v14    # "indexPaddingSize":I
    .local v15, "indexPaddingSize":I
    add-int/lit8 v14, v15, -0x1

    .end local v15    # "indexPaddingSize":I
    .restart local v14    # "indexPaddingSize":I
    if-lez v15, :cond_1ad

    .line 125
    invoke-virtual {v13}, Ljava/util/zip/CheckedInputStream;->read()I

    move-result v17

    if-eqz v17, :cond_196

    .line 126
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 129
    :cond_1ad
    invoke-virtual {v8}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v22

    .line 130
    .local v22, "value":J
    const/4 v12, 0x0

    :goto_1b2
    const/16 v17, 0x4

    move/from16 v0, v17

    if-ge v12, v0, :cond_1dc

    .line 131
    mul-int/lit8 v17, v12, 0x8

    ushr-long v24, v22, v17

    const-wide/16 v26, 0xff

    and-long v24, v24, v26

    invoke-virtual/range {p1 .. p1}, Lorg/tukaani/xz/SeekableInputStream;->read()I

    move-result v17

    move/from16 v0, v17

    int-to-long v0, v0

    move-wide/from16 v26, v0

    cmp-long v17, v24, v26

    if-eqz v17, :cond_1d9

    .line 132
    new-instance v17, Lorg/tukaani/xz/CorruptedInputException;

    const-string v24, "XZ Index is corrupt"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v17

    .line 130
    :cond_1d9
    add-int/lit8 v12, v12, 0x1

    goto :goto_1b2

    .line 133
    :cond_1dc
    return-void
.end method


# virtual methods
.method public bridge synthetic getIndexSize()J
    .registers 3

    .prologue
    .line 22
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getIndexSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLargestBlockSize()J
    .registers 3

    .prologue
    .line 164
    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->largestBlockSize:J

    return-wide v0
.end method

.method public getMemoryUsage()I
    .registers 2

    .prologue
    .line 146
    iget v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->memoryUsage:I

    return v0
.end method

.method public getRecordCount()I
    .registers 3

    .prologue
    .line 156
    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordCount:J

    long-to-int v0, v0

    return v0
.end method

.method public getStreamFlags()Lorg/tukaani/xz/common/StreamFlags;
    .registers 2

    .prologue
    .line 150
    iget-object v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->streamFlags:Lorg/tukaani/xz/common/StreamFlags;

    return-object v0
.end method

.method public bridge synthetic getStreamSize()J
    .registers 3

    .prologue
    .line 22
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getStreamSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUncompressedSize()J
    .registers 3

    .prologue
    .line 160
    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedSum:J

    return-wide v0
.end method

.method public hasRecord(I)Z
    .registers 8
    .param p1, "blockNumber"    # I

    .prologue
    .line 173
    iget v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    if-lt p1, v0, :cond_11

    int-to-long v0, p1

    iget v2, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    int-to-long v2, v2

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordCount:J

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public hasUncompressedOffset(J)Z
    .registers 8
    .param p1, "pos"    # J

    .prologue
    .line 168
    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_11

    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    iget-wide v2, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedSum:J

    add-long/2addr v0, v2

    cmp-long v0, p1, v0

    if-gez v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public locateBlock(Lorg/tukaani/xz/index/BlockInfo;J)V
    .registers 10
    .param p1, "info"    # Lorg/tukaani/xz/index/BlockInfo;
    .param p2, "target"    # J

    .prologue
    .line 178
    sget-boolean v3, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_10

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    cmp-long v3, p2, v4

    if-gez v3, :cond_10

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 179
    :cond_10
    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    sub-long/2addr p2, v4

    .line 180
    sget-boolean v3, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_23

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedSum:J

    cmp-long v3, p2, v4

    if-ltz v3, :cond_23

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 182
    :cond_23
    const/4 v1, 0x0

    .line 183
    .local v1, "left":I
    iget-object v3, p0, Lorg/tukaani/xz/index/IndexDecoder;->unpadded:[J

    array-length v3, v3

    add-int/lit8 v2, v3, -0x1

    .line 185
    .local v2, "right":I
    :goto_29
    if-ge v1, v2, :cond_3e

    .line 186
    sub-int v3, v2, v1

    div-int/lit8 v3, v3, 0x2

    add-int v0, v1, v3

    .line 188
    .local v0, "i":I
    iget-object v3, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressed:[J

    aget-wide v4, v3, v0

    cmp-long v3, v4, p2

    if-gtz v3, :cond_3c

    .line 189
    add-int/lit8 v1, v0, 0x1

    goto :goto_29

    .line 191
    :cond_3c
    move v2, v0

    goto :goto_29

    .line 194
    .end local v0    # "i":I
    :cond_3e
    iget v3, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    add-int/2addr v3, v1

    invoke-virtual {p0, p1, v3}, Lorg/tukaani/xz/index/IndexDecoder;->setBlockInfo(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 195
    return-void
.end method

.method public setBlockInfo(Lorg/tukaani/xz/index/BlockInfo;I)V
    .registers 11
    .param p1, "info"    # Lorg/tukaani/xz/index/BlockInfo;
    .param p2, "blockNumber"    # I

    .prologue
    const-wide/16 v6, 0x0

    .line 200
    sget-boolean v1, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_10

    iget v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    if-ge p2, v1, :cond_10

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 201
    :cond_10
    sget-boolean v1, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_25

    iget v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    sub-int v1, p2, v1

    int-to-long v2, v1

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordCount:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_25

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 203
    :cond_25
    iput-object p0, p1, Lorg/tukaani/xz/index/BlockInfo;->index:Lorg/tukaani/xz/index/IndexDecoder;

    .line 204
    iput p2, p1, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    .line 206
    iget v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    sub-int v0, p2, v1

    .line 208
    .local v0, "pos":I
    if-nez v0, :cond_57

    .line 209
    iput-wide v6, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    .line 210
    iput-wide v6, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    .line 216
    :goto_33
    iget-object v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->unpadded:[J

    aget-wide v2, v1, v0

    iget-wide v4, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    sub-long/2addr v2, v4

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->unpaddedSize:J

    .line 217
    iget-object v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressed:[J

    aget-wide v2, v1, v0

    iget-wide v4, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    sub-long/2addr v2, v4

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    .line 219
    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->compressedOffset:J

    const-wide/16 v6, 0xc

    add-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    .line 221
    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    iget-wide v4, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    .line 222
    return-void

    .line 212
    :cond_57
    iget-object v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->unpadded:[J

    add-int/lit8 v2, v0, -0x1

    aget-wide v2, v1, v2

    const-wide/16 v4, 0x3

    add-long/2addr v2, v4

    const-wide/16 v4, -0x4

    and-long/2addr v2, v4

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    .line 213
    iget-object v1, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressed:[J

    add-int/lit8 v2, v0, -0x1

    aget-wide v2, v1, v2

    iput-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    goto :goto_33
.end method

.method public setOffsets(Lorg/tukaani/xz/index/IndexDecoder;)V
    .registers 6
    .param p1, "prev"    # Lorg/tukaani/xz/index/IndexDecoder;

    .prologue
    .line 138
    iget v0, p1, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    iget-wide v2, p1, Lorg/tukaani/xz/index/IndexDecoder;->recordCount:J

    long-to-int v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->recordOffset:I

    .line 139
    iget-wide v0, p1, Lorg/tukaani/xz/index/IndexDecoder;->compressedOffset:J

    .line 140
    invoke-virtual {p1}, Lorg/tukaani/xz/index/IndexDecoder;->getStreamSize()J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-wide v2, p1, Lorg/tukaani/xz/index/IndexDecoder;->streamPadding:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->compressedOffset:J

    .line 141
    sget-boolean v0, Lorg/tukaani/xz/index/IndexDecoder;->$assertionsDisabled:Z

    if-nez v0, :cond_29

    iget-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->compressedOffset:J

    const-wide/16 v2, 0x3

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 142
    :cond_29
    iget-wide v0, p1, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    iget-wide v2, p1, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedSum:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/tukaani/xz/index/IndexDecoder;->uncompressedOffset:J

    .line 143
    return-void
.end method
