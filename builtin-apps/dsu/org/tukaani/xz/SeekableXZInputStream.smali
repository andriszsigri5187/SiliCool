.class public Lorg/tukaani/xz/SeekableXZInputStream;
.super Lorg/tukaani/xz/SeekableInputStream;
.source "SeekableXZInputStream.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final arrayCache:Lorg/tukaani/xz/ArrayCache;

.field private blockCount:I

.field private blockDecoder:Lorg/tukaani/xz/BlockInputStream;

.field private check:Lorg/tukaani/xz/check/Check;

.field private checkTypes:I

.field private final curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

.field private curPos:J

.field private endReached:Z

.field private exception:Ljava/io/IOException;

.field private in:Lorg/tukaani/xz/SeekableInputStream;

.field private indexMemoryUsage:I

.field private largestBlockSize:J

.field private final memoryLimit:I

.field private final queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

.field private seekNeeded:Z

.field private seekPos:J

.field private final streams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/tukaani/xz/index/IndexDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private final tempBuf:[B

.field private uncompressedSize:J

.field private final verifyCheck:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 91
    const-class v0, Lorg/tukaani/xz/SeekableXZInputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;)V
    .registers 3
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 230
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lorg/tukaani/xz/SeekableXZInputStream;-><init>(Lorg/tukaani/xz/SeekableInputStream;I)V

    .line 231
    return-void
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;I)V
    .registers 4
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "memoryLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 305
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/tukaani/xz/SeekableXZInputStream;-><init>(Lorg/tukaani/xz/SeekableInputStream;IZ)V

    .line 306
    return-void
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;ILorg/tukaani/xz/ArrayCache;)V
    .registers 5
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 352
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, p3}, Lorg/tukaani/xz/SeekableXZInputStream;-><init>(Lorg/tukaani/xz/SeekableInputStream;IZLorg/tukaani/xz/ArrayCache;)V

    .line 353
    return-void
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;IZ)V
    .registers 5
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "verifyCheck"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 413
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/tukaani/xz/SeekableXZInputStream;-><init>(Lorg/tukaani/xz/SeekableInputStream;IZLorg/tukaani/xz/ArrayCache;)V

    .line 414
    return-void
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;IZLorg/tukaani/xz/ArrayCache;)V
    .registers 31
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "verifyCheck"    # Z
    .param p4, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 464
    invoke-direct/range {p0 .. p0}, Lorg/tukaani/xz/SeekableInputStream;-><init>()V

    .line 113
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    .line 120
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    .line 126
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->checkTypes:I

    .line 131
    const-wide/16 v22, 0x0

    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    .line 136
    const-wide/16 v22, 0x0

    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/SeekableXZInputStream;->largestBlockSize:J

    .line 141
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    .line 169
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    .line 174
    const-wide/16 v22, 0x0

    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    .line 185
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    .line 191
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    .line 196
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    .line 202
    const/4 v6, 0x1

    new-array v6, v6, [B

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->tempBuf:[B

    .line 465
    move-object/from16 v0, p4

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/SeekableXZInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    .line 466
    move/from16 v0, p3

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lorg/tukaani/xz/SeekableXZInputStream;->verifyCheck:Z

    .line 467
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    .line 468
    new-instance v15, Ljava/io/DataInputStream;

    move-object/from16 v0, p1

    invoke-direct {v15, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 472
    .local v15, "inData":Ljava/io/DataInputStream;
    const-wide/16 v22, 0x0

    move-object/from16 v0, p1

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    .line 473
    sget-object v6, Lorg/tukaani/xz/XZ;->HEADER_MAGIC:[B

    array-length v6, v6

    new-array v4, v6, [B

    .line 474
    .local v4, "buf":[B
    invoke-virtual {v15, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .line 475
    sget-object v6, Lorg/tukaani/xz/XZ;->HEADER_MAGIC:[B

    invoke-static {v4, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-nez v6, :cond_86

    .line 476
    new-instance v6, Lorg/tukaani/xz/XZFormatException;

    invoke-direct {v6}, Lorg/tukaani/xz/XZFormatException;-><init>()V

    throw v6

    .line 480
    :cond_86
    invoke-virtual/range {p1 .. p1}, Lorg/tukaani/xz/SeekableInputStream;->length()J

    move-result-wide v18

    .line 481
    .local v18, "pos":J
    const-wide/16 v22, 0x3

    and-long v22, v22, v18

    const-wide/16 v24, 0x0

    cmp-long v6, v22, v24

    if-eqz v6, :cond_9c

    .line 482
    new-instance v6, Lorg/tukaani/xz/CorruptedInputException;

    const-string v10, "XZ file size is not a multiple of 4 bytes"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 486
    :cond_9c
    const/16 v6, 0xc

    new-array v4, v6, [B

    .line 487
    const-wide/16 v8, 0x0

    .line 489
    .local v8, "streamPadding":J
    :goto_a2
    const-wide/16 v22, 0x0

    cmp-long v6, v18, v22

    if-lez v6, :cond_20d

    .line 490
    const-wide/16 v22, 0xc

    cmp-long v6, v18, v22

    if-gez v6, :cond_b4

    .line 491
    new-instance v6, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v6}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v6

    .line 494
    :cond_b4
    const-wide/16 v22, 0xc

    sub-long v22, v18, v22

    move-object/from16 v0, p1

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    .line 495
    invoke-virtual {v15, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .line 500
    const/16 v6, 0x8

    aget-byte v6, v4, v6

    if-nez v6, :cond_e3

    const/16 v6, 0x9

    aget-byte v6, v4, v6

    if-nez v6, :cond_e3

    const/16 v6, 0xa

    aget-byte v6, v4, v6

    if-nez v6, :cond_e3

    const/16 v6, 0xb

    aget-byte v6, v4, v6

    if-nez v6, :cond_e3

    .line 502
    const-wide/16 v22, 0x4

    add-long v8, v8, v22

    .line 503
    const-wide/16 v22, 0x4

    sub-long v18, v18, v22

    .line 504
    goto :goto_a2

    .line 508
    :cond_e3
    const-wide/16 v22, 0xc

    sub-long v18, v18, v22

    .line 512
    invoke-static {v4}, Lorg/tukaani/xz/common/DecoderUtil;->decodeStreamFooter([B)Lorg/tukaani/xz/common/StreamFlags;

    move-result-object v7

    .line 513
    .local v7, "streamFooter":Lorg/tukaani/xz/common/StreamFlags;
    iget-wide v0, v7, Lorg/tukaani/xz/common/StreamFlags;->backwardSize:J

    move-wide/from16 v22, v0

    cmp-long v6, v22, v18

    if-ltz v6, :cond_fb

    .line 514
    new-instance v6, Lorg/tukaani/xz/CorruptedInputException;

    const-string v10, "Backward Size in XZ Stream Footer is too big"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 519
    :cond_fb
    iget v6, v7, Lorg/tukaani/xz/common/StreamFlags;->checkType:I

    invoke-static {v6}, Lorg/tukaani/xz/check/Check;->getInstance(I)Lorg/tukaani/xz/check/Check;

    move-result-object v6

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->check:Lorg/tukaani/xz/check/Check;

    .line 522
    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->checkTypes:I

    const/4 v10, 0x1

    iget v0, v7, Lorg/tukaani/xz/common/StreamFlags;->checkType:I

    move/from16 v22, v0

    shl-int v10, v10, v22

    or-int/2addr v6, v10

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->checkTypes:I

    .line 525
    iget-wide v0, v7, Lorg/tukaani/xz/common/StreamFlags;->backwardSize:J

    move-wide/from16 v22, v0

    sub-long v22, v18, v22

    move-object/from16 v0, p1

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    .line 530
    :try_start_122
    new-instance v5, Lorg/tukaani/xz/index/IndexDecoder;

    move-object/from16 v6, p1

    move/from16 v10, p2

    invoke-direct/range {v5 .. v10}, Lorg/tukaani/xz/index/IndexDecoder;-><init>(Lorg/tukaani/xz/SeekableInputStream;Lorg/tukaani/xz/common/StreamFlags;JI)V
    :try_end_12b
    .catch Lorg/tukaani/xz/MemoryLimitException; {:try_start_122 .. :try_end_12b} :catch_14c

    .line 542
    .local v5, "index":Lorg/tukaani/xz/index/IndexDecoder;
    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getMemoryUsage()I

    move-result v10

    add-int/2addr v6, v10

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    .line 543
    if-ltz p2, :cond_175

    .line 544
    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getMemoryUsage()I

    move-result v6

    sub-int p2, p2, v6

    .line 545
    sget-boolean v6, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v6, :cond_175

    if-gez p2, :cond_175

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 532
    .end local v5    # "index":Lorg/tukaani/xz/index/IndexDecoder;
    :catch_14c
    move-exception v12

    .line 535
    .local v12, "e":Lorg/tukaani/xz/MemoryLimitException;
    sget-boolean v6, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v6, :cond_159

    if-gez p2, :cond_159

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 536
    :cond_159
    new-instance v6, Lorg/tukaani/xz/MemoryLimitException;

    .line 537
    invoke-virtual {v12}, Lorg/tukaani/xz/MemoryLimitException;->getMemoryNeeded()I

    move-result v10

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    move/from16 v22, v0

    add-int v10, v10, v22

    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    move/from16 v22, v0

    add-int v22, v22, p2

    move/from16 v0, v22

    invoke-direct {v6, v10, v0}, Lorg/tukaani/xz/MemoryLimitException;-><init>(II)V

    throw v6

    .line 549
    .end local v12    # "e":Lorg/tukaani/xz/MemoryLimitException;
    .restart local v5    # "index":Lorg/tukaani/xz/index/IndexDecoder;
    :cond_175
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/SeekableXZInputStream;->largestBlockSize:J

    move-wide/from16 v22, v0

    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getLargestBlockSize()J

    move-result-wide v24

    cmp-long v6, v22, v24

    if-gez v6, :cond_18d

    .line 550
    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getLargestBlockSize()J

    move-result-wide v22

    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/SeekableXZInputStream;->largestBlockSize:J

    .line 554
    :cond_18d
    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getStreamSize()J

    move-result-wide v22

    const-wide/16 v24, 0xc

    sub-long v16, v22, v24

    .line 555
    .local v16, "off":J
    cmp-long v6, v18, v16

    if-gez v6, :cond_1a1

    .line 556
    new-instance v6, Lorg/tukaani/xz/CorruptedInputException;

    const-string v10, "XZ Index indicates too big compressed size for the XZ Stream"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 560
    :cond_1a1
    sub-long v18, v18, v16

    .line 561
    move-object/from16 v0, p1

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    .line 564
    invoke-virtual {v15, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .line 565
    invoke-static {v4}, Lorg/tukaani/xz/common/DecoderUtil;->decodeStreamHeader([B)Lorg/tukaani/xz/common/StreamFlags;

    move-result-object v21

    .line 568
    .local v21, "streamHeader":Lorg/tukaani/xz/common/StreamFlags;
    move-object/from16 v0, v21

    invoke-static {v0, v7}, Lorg/tukaani/xz/common/DecoderUtil;->areStreamFlagsEqual(Lorg/tukaani/xz/common/StreamFlags;Lorg/tukaani/xz/common/StreamFlags;)Z

    move-result v6

    if-nez v6, :cond_1c1

    .line 569
    new-instance v6, Lorg/tukaani/xz/CorruptedInputException;

    const-string v10, "XZ Stream Footer does not match Stream Header"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 574
    :cond_1c1
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    move-wide/from16 v22, v0

    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getUncompressedSize()J

    move-result-wide v24

    add-long v22, v22, v24

    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    .line 575
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    move-wide/from16 v22, v0

    const-wide/16 v24, 0x0

    cmp-long v6, v22, v24

    if-gez v6, :cond_1e7

    .line 576
    new-instance v6, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v10, "XZ file is too big"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 579
    :cond_1e7
    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    invoke-virtual {v5}, Lorg/tukaani/xz/index/IndexDecoder;->getRecordCount()I

    move-result v10

    add-int/2addr v6, v10

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    .line 580
    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    if-gez v6, :cond_202

    .line 581
    new-instance v6, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v10, "XZ file has over 2147483647 Blocks"

    invoke-direct {v6, v10}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 585
    :cond_202
    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 588
    const-wide/16 v8, 0x0

    .line 589
    goto/16 :goto_a2

    .line 591
    .end local v5    # "index":Lorg/tukaani/xz/index/IndexDecoder;
    .end local v7    # "streamFooter":Lorg/tukaani/xz/common/StreamFlags;
    .end local v16    # "off":J
    .end local v21    # "streamHeader":Lorg/tukaani/xz/common/StreamFlags;
    :cond_20d
    sget-boolean v6, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v6, :cond_21d

    const-wide/16 v22, 0x0

    cmp-long v6, v18, v22

    if-eqz v6, :cond_21d

    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 594
    :cond_21d
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lorg/tukaani/xz/SeekableXZInputStream;->memoryLimit:I

    .line 599
    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget-object v10, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lorg/tukaani/xz/index/IndexDecoder;

    .line 600
    .local v20, "prev":Lorg/tukaani/xz/index/IndexDecoder;
    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v14, v6, -0x2

    .local v14, "i":I
    :goto_241
    if-ltz v14, :cond_257

    .line 601
    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/tukaani/xz/index/IndexDecoder;

    .line 602
    .local v11, "cur":Lorg/tukaani/xz/index/IndexDecoder;
    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Lorg/tukaani/xz/index/IndexDecoder;->setOffsets(Lorg/tukaani/xz/index/IndexDecoder;)V

    .line 603
    move-object/from16 v20, v11

    .line 600
    add-int/lit8 v14, v14, -0x1

    goto :goto_241

    .line 610
    .end local v11    # "cur":Lorg/tukaani/xz/index/IndexDecoder;
    :cond_257
    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget-object v10, v0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/tukaani/xz/index/IndexDecoder;

    .line 611
    .local v13, "first":Lorg/tukaani/xz/index/IndexDecoder;
    new-instance v6, Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {v6, v13}, Lorg/tukaani/xz/index/BlockInfo;-><init>(Lorg/tukaani/xz/index/IndexDecoder;)V

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    .line 615
    new-instance v6, Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {v6, v13}, Lorg/tukaani/xz/index/BlockInfo;-><init>(Lorg/tukaani/xz/index/IndexDecoder;)V

    move-object/from16 v0, p0

    iput-object v6, v0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    .line 616
    return-void
.end method

.method public constructor <init>(Lorg/tukaani/xz/SeekableInputStream;Lorg/tukaani/xz/ArrayCache;)V
    .registers 4
    .param p1, "in"    # Lorg/tukaani/xz/SeekableInputStream;
    .param p2, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 267
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2}, Lorg/tukaani/xz/SeekableXZInputStream;-><init>(Lorg/tukaani/xz/SeekableInputStream;ILorg/tukaani/xz/ArrayCache;)V

    .line 268
    return-void
.end method

.method private initBlockDecoder()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1146
    :try_start_0
    iget-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    if-eqz v1, :cond_c

    .line 1147
    iget-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v1}, Lorg/tukaani/xz/BlockInputStream;->close()V

    .line 1148
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    .line 1151
    :cond_c
    new-instance v1, Lorg/tukaani/xz/BlockInputStream;

    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    iget-object v3, p0, Lorg/tukaani/xz/SeekableXZInputStream;->check:Lorg/tukaani/xz/check/Check;

    iget-boolean v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->verifyCheck:Z

    iget v5, p0, Lorg/tukaani/xz/SeekableXZInputStream;->memoryLimit:I

    iget-object v6, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v6, v6, Lorg/tukaani/xz/index/BlockInfo;->unpaddedSize:J

    iget-object v8, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v8, v8, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    iget-object v10, p0, Lorg/tukaani/xz/SeekableXZInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    invoke-direct/range {v1 .. v10}, Lorg/tukaani/xz/BlockInputStream;-><init>(Ljava/io/InputStream;Lorg/tukaani/xz/check/Check;ZIJJLorg/tukaani/xz/ArrayCache;)V

    iput-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;
    :try_end_25
    .catch Lorg/tukaani/xz/MemoryLimitException; {:try_start_0 .. :try_end_25} :catch_26
    .catch Lorg/tukaani/xz/IndexIndicatorException; {:try_start_0 .. :try_end_25} :catch_47

    .line 1166
    return-void

    .line 1155
    :catch_26
    move-exception v0

    .line 1158
    .local v0, "e":Lorg/tukaani/xz/MemoryLimitException;
    sget-boolean v1, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v1, :cond_35

    iget v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->memoryLimit:I

    if-gez v1, :cond_35

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1159
    :cond_35
    new-instance v1, Lorg/tukaani/xz/MemoryLimitException;

    .line 1160
    invoke-virtual {v0}, Lorg/tukaani/xz/MemoryLimitException;->getMemoryNeeded()I

    move-result v2

    iget v3, p0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    add-int/2addr v2, v3

    iget v3, p0, Lorg/tukaani/xz/SeekableXZInputStream;->memoryLimit:I

    iget v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    add-int/2addr v3, v4

    invoke-direct {v1, v2, v3}, Lorg/tukaani/xz/MemoryLimitException;-><init>(II)V

    throw v1

    .line 1162
    .end local v0    # "e":Lorg/tukaani/xz/MemoryLimitException;
    :catch_47
    move-exception v0

    .line 1164
    .local v0, "e":Lorg/tukaani/xz/IndexIndicatorException;
    new-instance v1, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v1
.end method

.method private locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V
    .registers 8
    .param p1, "info"    # Lorg/tukaani/xz/index/BlockInfo;
    .param p2, "blockNumber"    # I

    .prologue
    .line 1119
    if-ltz p2, :cond_6

    iget v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    if-lt p2, v2, :cond_1f

    .line 1120
    :cond_6
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid XZ Block number: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1124
    :cond_1f
    iget v2, p1, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    if-ne v2, p2, :cond_24

    .line 1133
    :goto_23
    return-void

    .line 1129
    :cond_24
    const/4 v0, 0x0

    .line 1130
    .local v0, "i":I
    :goto_25
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/tukaani/xz/index/IndexDecoder;

    .line 1131
    .local v1, "index":Lorg/tukaani/xz/index/IndexDecoder;
    invoke-virtual {v1, p2}, Lorg/tukaani/xz/index/IndexDecoder;->hasRecord(I)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 1132
    invoke-virtual {v1, p1, p2}, Lorg/tukaani/xz/index/IndexDecoder;->setBlockInfo(Lorg/tukaani/xz/index/BlockInfo;I)V

    goto :goto_23

    .line 1129
    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_25
.end method

.method private locateBlockByPos(Lorg/tukaani/xz/index/BlockInfo;J)V
    .registers 12
    .param p1, "info"    # Lorg/tukaani/xz/index/BlockInfo;
    .param p2, "pos"    # J

    .prologue
    const-wide/16 v6, 0x0

    .line 1092
    cmp-long v2, p2, v6

    if-ltz v2, :cond_c

    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    cmp-long v2, p2, v2

    if-ltz v2, :cond_25

    .line 1093
    :cond_c
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid uncompressed position: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1098
    :cond_25
    const/4 v0, 0x0

    .line 1099
    .local v0, "i":I
    :goto_26
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/tukaani/xz/index/IndexDecoder;

    .line 1100
    .local v1, "index":Lorg/tukaani/xz/index/IndexDecoder;
    invoke-virtual {v1, p2, p3}, Lorg/tukaani/xz/index/IndexDecoder;->hasUncompressedOffset(J)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 1105
    invoke-virtual {v1, p1, p2, p3}, Lorg/tukaani/xz/index/IndexDecoder;->locateBlock(Lorg/tukaani/xz/index/BlockInfo;J)V

    .line 1107
    sget-boolean v2, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v2, :cond_4d

    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    cmp-long v2, v2, v6

    if-eqz v2, :cond_4d

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1098
    :cond_4a
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 1108
    :cond_4d
    sget-boolean v2, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v2, :cond_5d

    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    cmp-long v2, v2, v6

    if-gtz v2, :cond_5d

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1109
    :cond_5d
    sget-boolean v2, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v2, :cond_6d

    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    cmp-long v2, p2, v2

    if-gez v2, :cond_6d

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1110
    :cond_6d
    sget-boolean v2, Lorg/tukaani/xz/SeekableXZInputStream;->$assertionsDisabled:Z

    if-nez v2, :cond_80

    iget-wide v2, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    iget-wide v4, p1, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    add-long/2addr v2, v4

    cmp-long v2, p2, v2

    if-ltz v2, :cond_80

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1111
    :cond_80
    return-void
.end method

.method private seek()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 1021
    iget-boolean v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    if-nez v2, :cond_1a

    .line 1022
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-virtual {v2}, Lorg/tukaani/xz/index/BlockInfo;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1023
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-virtual {v2}, Lorg/tukaani/xz/index/BlockInfo;->setNext()V

    .line 1024
    invoke-direct {p0}, Lorg/tukaani/xz/SeekableXZInputStream;->initBlockDecoder()V

    .line 1086
    :cond_15
    :goto_15
    return-void

    .line 1028
    :cond_16
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    iput-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    .line 1031
    :cond_1a
    iput-boolean v6, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    .line 1034
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_38

    .line 1035
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    iput-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    .line 1037
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    if-eqz v2, :cond_34

    .line 1038
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v2}, Lorg/tukaani/xz/BlockInputStream;->close()V

    .line 1039
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    .line 1042
    :cond_34
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    goto :goto_15

    .line 1046
    :cond_38
    iput-boolean v6, p0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    .line 1049
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    invoke-direct {p0, v2, v4, v5}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByPos(Lorg/tukaani/xz/index/BlockInfo;J)V

    .line 1061
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    iget-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v4, v4, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_53

    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_71

    .line 1063
    :cond_53
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    iget-object v3, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v4, v3, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    invoke-virtual {v2, v4, v5}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    .line 1067
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-virtual {v2}, Lorg/tukaani/xz/index/BlockInfo;->getCheckType()I

    move-result v2

    invoke-static {v2}, Lorg/tukaani/xz/check/Check;->getInstance(I)Lorg/tukaani/xz/check/Check;

    move-result-object v2

    iput-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->check:Lorg/tukaani/xz/check/Check;

    .line 1070
    invoke-direct {p0}, Lorg/tukaani/xz/SeekableXZInputStream;->initBlockDecoder()V

    .line 1071
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v2, v2, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    iput-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    .line 1076
    :cond_71
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_15

    .line 1080
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    sub-long v0, v2, v4

    .line 1081
    .local v0, "skipAmount":J
    iget-object v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v2, v0, v1}, Lorg/tukaani/xz/BlockInputStream;->skip(J)J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-eqz v2, :cond_8f

    .line 1082
    new-instance v2, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v2}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v2

    .line 1084
    :cond_8f
    iget-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    iput-wide v2, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    goto :goto_15
.end method


# virtual methods
.method public available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 879
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-nez v0, :cond_c

    .line 880
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 882
    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    if-eqz v0, :cond_13

    .line 883
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    throw v0

    .line 885
    :cond_13
    iget-boolean v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    if-nez v0, :cond_1f

    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    if-nez v0, :cond_21

    .line 886
    :cond_1f
    const/4 v0, 0x0

    .line 888
    :goto_20
    return v0

    :cond_21
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v0}, Lorg/tukaani/xz/BlockInputStream;->available()I

    move-result v0

    goto :goto_20
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 900
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/tukaani/xz/SeekableXZInputStream;->close(Z)V

    .line 901
    return-void
.end method

.method public close(Z)V
    .registers 4
    .param p1, "closeInput"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 927
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-eqz v0, :cond_19

    .line 928
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    if-eqz v0, :cond_10

    .line 929
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v0}, Lorg/tukaani/xz/BlockInputStream;->close()V

    .line 930
    iput-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    .line 934
    :cond_10
    if-eqz p1, :cond_17

    .line 935
    :try_start_12
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    invoke-virtual {v0}, Lorg/tukaani/xz/SeekableInputStream;->close()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_1a

    .line 937
    :cond_17
    iput-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    .line 940
    :cond_19
    return-void

    .line 937
    :catchall_1a
    move-exception v0

    iput-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    .line 938
    throw v0
.end method

.method public getBlockCheckType(I)I
    .registers 3
    .param p1, "blockNumber"    # I

    .prologue
    .line 744
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 745
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-virtual {v0}, Lorg/tukaani/xz/index/BlockInfo;->getCheckType()I

    move-result v0

    return v0
.end method

.method public getBlockCompPos(I)J
    .registers 4
    .param p1, "blockNumber"    # I

    .prologue
    .line 712
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 713
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v0, v0, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    return-wide v0
.end method

.method public getBlockCompSize(I)J
    .registers 6
    .param p1, "blockNumber"    # I

    .prologue
    .line 728
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 729
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v0, v0, Lorg/tukaani/xz/index/BlockInfo;->unpaddedSize:J

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    const-wide/16 v2, -0x4

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getBlockCount()I
    .registers 2

    .prologue
    .line 669
    iget v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    return v0
.end method

.method public getBlockNumber(J)I
    .registers 4
    .param p1, "pos"    # J

    .prologue
    .line 759
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1, p2}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByPos(Lorg/tukaani/xz/index/BlockInfo;J)V

    .line 760
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget v0, v0, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    return v0
.end method

.method public getBlockPos(I)J
    .registers 4
    .param p1, "blockNumber"    # I

    .prologue
    .line 682
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 683
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v0, v0, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    return-wide v0
.end method

.method public getBlockSize(I)J
    .registers 4
    .param p1, "blockNumber"    # I

    .prologue
    .line 696
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    invoke-direct {p0, v0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->locateBlockByNumber(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 697
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->queriedBlockInfo:Lorg/tukaani/xz/index/BlockInfo;

    iget-wide v0, v0, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    return-wide v0
.end method

.method public getCheckTypes()I
    .registers 2

    .prologue
    .line 629
    iget v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->checkTypes:I

    return v0
.end method

.method public getIndexMemoryUsage()I
    .registers 2

    .prologue
    .line 639
    iget v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->indexMemoryUsage:I

    return v0
.end method

.method public getLargestBlockSize()J
    .registers 3

    .prologue
    .line 651
    iget-wide v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->largestBlockSize:J

    return-wide v0
.end method

.method public getStreamCount()I
    .registers 2

    .prologue
    .line 660
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->streams:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public length()J
    .registers 3

    .prologue
    .line 947
    iget-wide v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->uncompressedSize:J

    return-wide v0
.end method

.method public position()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 956
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-nez v0, :cond_c

    .line 957
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 959
    :cond_c
    iget-boolean v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    if-eqz v0, :cond_13

    iget-wide v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    :goto_12
    return-wide v0

    :cond_13
    iget-wide v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    goto :goto_12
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

    .line 778
    iget-object v1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->tempBuf:[B

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v3, v2}, Lorg/tukaani/xz/SeekableXZInputStream;->read([BII)I

    move-result v1

    if-ne v1, v0, :cond_c

    :goto_b
    return v0

    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->tempBuf:[B

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    goto :goto_b
.end method

.method public read([BII)I
    .registers 12
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, -0x1

    .line 813
    if-ltz p2, :cond_e

    if-ltz p3, :cond_e

    add-int v4, p2, p3

    if-ltz v4, :cond_e

    add-int v4, p2, p3

    array-length v5, p1

    if-le v4, v5, :cond_14

    .line 814
    :cond_e
    new-instance v3, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v3}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v3

    .line 816
    :cond_14
    if-nez p3, :cond_18

    .line 817
    const/4 v2, 0x0

    .line 864
    :cond_17
    :goto_17
    return v2

    .line 819
    :cond_18
    iget-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-nez v4, :cond_24

    .line 820
    new-instance v3, Lorg/tukaani/xz/XZIOException;

    const-string v4, "Stream closed"

    invoke-direct {v3, v4}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 822
    :cond_24
    iget-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    if-eqz v4, :cond_2b

    .line 823
    iget-object v3, p0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    throw v3

    .line 825
    :cond_2b
    const/4 v2, 0x0

    .line 828
    .local v2, "size":I
    :try_start_2c
    iget-boolean v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    if-eqz v4, :cond_33

    .line 829
    invoke-direct {p0}, Lorg/tukaani/xz/SeekableXZInputStream;->seek()V

    .line 831
    :cond_33
    iget-boolean v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    if-eqz v4, :cond_4a

    move v2, v3

    .line 832
    goto :goto_17

    .line 841
    :cond_39
    iget-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    invoke-virtual {v4, p1, p2, p3}, Lorg/tukaani/xz/BlockInputStream;->read([BII)I

    move-result v1

    .line 843
    .local v1, "ret":I
    if-lez v1, :cond_58

    .line 844
    iget-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    int-to-long v6, v1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->curPos:J

    .line 845
    add-int/2addr v2, v1

    .line 846
    add-int/2addr p2, v1

    .line 847
    sub-int/2addr p3, v1

    .line 834
    .end local v1    # "ret":I
    :cond_4a
    :goto_4a
    if-lez p3, :cond_17

    .line 835
    iget-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;

    if-nez v4, :cond_39

    .line 836
    invoke-direct {p0}, Lorg/tukaani/xz/SeekableXZInputStream;->seek()V

    .line 837
    iget-boolean v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->endReached:Z

    if-eqz v4, :cond_39

    goto :goto_17

    .line 848
    .restart local v1    # "ret":I
    :cond_58
    if-ne v1, v3, :cond_4a

    .line 849
    const/4 v4, 0x0

    iput-object v4, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockDecoder:Lorg/tukaani/xz/BlockInputStream;
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_5d} :catch_5e

    goto :goto_4a

    .line 852
    .end local v1    # "ret":I
    :catch_5e
    move-exception v0

    .line 856
    .local v0, "e":Ljava/io/IOException;
    instance-of v3, v0, Ljava/io/EOFException;

    if-eqz v3, :cond_68

    .line 857
    new-instance v0, Lorg/tukaani/xz/CorruptedInputException;

    .end local v0    # "e":Ljava/io/IOException;
    invoke-direct {v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    .line 859
    .restart local v0    # "e":Ljava/io/IOException;
    :cond_68
    iput-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->exception:Ljava/io/IOException;

    .line 860
    if-nez v2, :cond_17

    .line 861
    throw v0
.end method

.method public seek(J)V
    .registers 6
    .param p1, "pos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 979
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-nez v0, :cond_c

    .line 980
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 982
    :cond_c
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_2b

    .line 983
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Negative seek position: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 985
    :cond_2b
    iput-wide p1, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    .line 986
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    .line 987
    return-void
.end method

.method public seekToBlock(I)V
    .registers 5
    .param p1, "blockNumber"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1000
    iget-object v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->in:Lorg/tukaani/xz/SeekableInputStream;

    if-nez v0, :cond_c

    .line 1001
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1003
    :cond_c
    if-ltz p1, :cond_12

    iget v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->blockCount:I

    if-lt p1, v0, :cond_2b

    .line 1004
    :cond_12
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid XZ Block number: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1009
    :cond_2b
    invoke-virtual {p0, p1}, Lorg/tukaani/xz/SeekableXZInputStream;->getBlockPos(I)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekPos:J

    .line 1010
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/tukaani/xz/SeekableXZInputStream;->seekNeeded:Z

    .line 1011
    return-void
.end method
