.class public Lorg/tukaani/xz/LZMAInputStream;
.super Ljava/io/InputStream;
.source "LZMAInputStream.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final DICT_SIZE_MAX:I = 0x7ffffff0


# instance fields
.field private arrayCache:Lorg/tukaani/xz/ArrayCache;

.field private endReached:Z

.field private exception:Ljava/io/IOException;

.field private in:Ljava/io/InputStream;

.field private lz:Lorg/tukaani/xz/lz/LZDecoder;

.field private lzma:Lorg/tukaani/xz/lzma/LZMADecoder;

.field private rc:Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

.field private relaxedEndCondition:Z

.field private remainingSize:J

.field private final tempBuf:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 38
    const-class v0, Lorg/tukaani/xz/LZMAInputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/LZMAInputStream;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 3
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 185
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lorg/tukaani/xz/LZMAInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 186
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 4
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "memoryLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 256
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lorg/tukaani/xz/LZMAInputStream;-><init>(Ljava/io/InputStream;ILorg/tukaani/xz/ArrayCache;)V

    .line 257
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ILorg/tukaani/xz/ArrayCache;)V
    .registers 15
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 297
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    iput-object v6, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 298
    new-instance v9, Ljava/io/DataInputStream;

    invoke-direct {v9, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 301
    .local v9, "inData":Ljava/io/DataInputStream;
    invoke-virtual {v9}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    .line 304
    .local v4, "propsByte":B
    const/4 v5, 0x0

    .line 305
    .local v5, "dictSize":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1b
    const/4 v0, 0x4

    if-ge v8, v0, :cond_29

    .line 306
    invoke-virtual {v9}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    mul-int/lit8 v1, v8, 0x8

    shl-int/2addr v0, v1

    or-int/2addr v5, v0

    .line 305
    add-int/lit8 v8, v8, 0x1

    goto :goto_1b

    .line 312
    :cond_29
    const-wide/16 v2, 0x0

    .line 313
    .local v2, "uncompSize":J
    const/4 v8, 0x0

    :goto_2c
    const/16 v0, 0x8

    if-ge v8, v0, :cond_3c

    .line 314
    invoke-virtual {v9}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    int-to-long v0, v0

    mul-int/lit8 v7, v8, 0x8

    shl-long/2addr v0, v7

    or-long/2addr v2, v0

    .line 313
    add-int/lit8 v8, v8, 0x1

    goto :goto_2c

    .line 317
    :cond_3c
    invoke-static {v5, v4}, Lorg/tukaani/xz/LZMAInputStream;->getMemoryUsage(IB)I

    move-result v10

    .line 318
    .local v10, "memoryNeeded":I
    const/4 v0, -0x1

    if-eq p2, v0, :cond_4b

    if-le v10, p2, :cond_4b

    .line 319
    new-instance v0, Lorg/tukaani/xz/MemoryLimitException;

    invoke-direct {v0, v10, p2}, Lorg/tukaani/xz/MemoryLimitException;-><init>(II)V

    throw v0

    :cond_4b
    move-object v0, p0

    move-object v1, p1

    move-object v7, p3

    .line 321
    invoke-direct/range {v0 .. v7}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V

    .line 322
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;JBI)V
    .registers 14
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "propsByte"    # B
    .param p5, "dictSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 371
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    iput-object v6, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 373
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move v5, p5

    .line 372
    invoke-direct/range {v0 .. v7}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V

    .line 374
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;JBI[B)V
    .registers 15
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "propsByte"    # B
    .param p5, "dictSize"    # I
    .param p6, "presetDict"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 410
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 412
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move v5, p5

    move-object v6, p6

    .line 411
    invoke-direct/range {v0 .. v7}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V

    .line 413
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V
    .registers 10
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "propsByte"    # B
    .param p5, "dictSize"    # I
    .param p6, "presetDict"    # [B
    .param p7, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 458
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 459
    invoke-direct/range {p0 .. p7}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V

    .line 461
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;JIIII[B)V
    .registers 19
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "lc"    # I
    .param p5, "lp"    # I
    .param p6, "pb"    # I
    .param p7, "dictSize"    # I
    .param p8, "presetDict"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 498
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 500
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v9

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    .line 499
    invoke-direct/range {v0 .. v9}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JIIII[BLorg/tukaani/xz/ArrayCache;)V

    .line 501
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;JIIII[BLorg/tukaani/xz/ArrayCache;)V
    .registers 12
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "lc"    # I
    .param p5, "lp"    # I
    .param p6, "pb"    # I
    .param p7, "dictSize"    # I
    .param p8, "presetDict"    # [B
    .param p9, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 547
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 57
    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 59
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 548
    invoke-direct/range {p0 .. p9}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JIIII[BLorg/tukaani/xz/ArrayCache;)V

    .line 550
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lorg/tukaani/xz/ArrayCache;)V
    .registers 4
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 221
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2}, Lorg/tukaani/xz/LZMAInputStream;-><init>(Ljava/io/InputStream;ILorg/tukaani/xz/ArrayCache;)V

    .line 222
    return-void
.end method

.method private static getDictSize(I)I
    .registers 3
    .param p0, "dictSize"    # I

    .prologue
    .line 139
    if-ltz p0, :cond_7

    const v0, 0x7ffffff0

    if-le p0, v0, :cond_f

    .line 140
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "LZMA dictionary is too big for this implementation"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 153
    :cond_f
    const/16 v0, 0x1000

    if-ge p0, v0, :cond_15

    .line 154
    const/16 p0, 0x1000

    .line 158
    :cond_15
    add-int/lit8 v0, p0, 0xf

    and-int/lit8 v0, v0, -0x10

    return v0
.end method

.method public static getMemoryUsage(IB)I
    .registers 7
    .param p0, "dictSize"    # I
    .param p1, "propsByte"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/tukaani/xz/UnsupportedOptionsException;,
            Lorg/tukaani/xz/CorruptedInputException;
        }
    .end annotation

    .prologue
    .line 92
    if-ltz p0, :cond_7

    const v3, 0x7ffffff0

    if-le p0, v3, :cond_f

    .line 93
    :cond_7
    new-instance v3, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v4, "LZMA dictionary is too big for this implementation"

    invoke-direct {v3, v4}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 96
    :cond_f
    and-int/lit16 v2, p1, 0xff

    .line 97
    .local v2, "props":I
    const/16 v3, 0xe0

    if-le v2, v3, :cond_1d

    .line 98
    new-instance v3, Lorg/tukaani/xz/CorruptedInputException;

    const-string v4, "Invalid LZMA properties byte"

    invoke-direct {v3, v4}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 100
    :cond_1d
    rem-int/lit8 v2, v2, 0x2d

    .line 101
    div-int/lit8 v1, v2, 0x9

    .line 102
    .local v1, "lp":I
    mul-int/lit8 v3, v1, 0x9

    sub-int v0, v2, v3

    .line 104
    .local v0, "lc":I
    invoke-static {p0, v0, v1}, Lorg/tukaani/xz/LZMAInputStream;->getMemoryUsage(III)I

    move-result v3

    return v3
.end method

.method public static getMemoryUsage(III)I
    .registers 6
    .param p0, "dictSize"    # I
    .param p1, "lc"    # I
    .param p2, "lp"    # I

    .prologue
    .line 124
    if-ltz p1, :cond_b

    const/16 v0, 0x8

    if-gt p1, v0, :cond_b

    if-ltz p2, :cond_b

    const/4 v0, 0x4

    if-le p2, v0, :cond_13

    .line 125
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid lc or lp"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 134
    :cond_13
    invoke-static {p0}, Lorg/tukaani/xz/LZMAInputStream;->getDictSize(I)I

    move-result v0

    div-int/lit16 v0, v0, 0x400

    add-int/lit8 v0, v0, 0xa

    const/16 v1, 0x600

    add-int v2, p1, p2

    shl-int/2addr v1, v2

    div-int/lit16 v1, v1, 0x400

    add-int/2addr v0, v1

    return v0
.end method

.method private initialize(Ljava/io/InputStream;JBI[BLorg/tukaani/xz/ArrayCache;)V
    .registers 22
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "propsByte"    # B
    .param p5, "dictSize"    # I
    .param p6, "presetDict"    # [B
    .param p7, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 558
    const-wide/16 v2, -0x1

    cmp-long v2, p2, v2

    if-gez v2, :cond_e

    .line 559
    new-instance v2, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v3, "Uncompressed size is too big"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 564
    :cond_e
    move/from16 v0, p4

    and-int/lit16 v12, v0, 0xff

    .line 565
    .local v12, "props":I
    const/16 v2, 0xe0

    if-le v12, v2, :cond_1e

    .line 566
    new-instance v2, Lorg/tukaani/xz/CorruptedInputException;

    const-string v3, "Invalid LZMA properties byte"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 568
    :cond_1e
    div-int/lit8 v8, v12, 0x2d

    .line 569
    .local v8, "pb":I
    mul-int/lit8 v2, v8, 0x9

    mul-int/lit8 v2, v2, 0x5

    sub-int/2addr v12, v2

    .line 570
    div-int/lit8 v7, v12, 0x9

    .line 571
    .local v7, "lp":I
    mul-int/lit8 v2, v7, 0x9

    sub-int v6, v12, v2

    .line 575
    .local v6, "lc":I
    if-ltz p5, :cond_34

    const v2, 0x7ffffff0

    move/from16 v0, p5

    if-le v0, v2, :cond_3c

    .line 576
    :cond_34
    new-instance v2, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v3, "LZMA dictionary is too big for this implementation"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_3c
    move-object v2, p0

    move-object v3, p1

    move-wide/from16 v4, p2

    move/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    .line 579
    invoke-direct/range {v2 .. v11}, Lorg/tukaani/xz/LZMAInputStream;->initialize(Ljava/io/InputStream;JIIII[BLorg/tukaani/xz/ArrayCache;)V

    .line 581
    return-void
.end method

.method private initialize(Ljava/io/InputStream;JIIII[BLorg/tukaani/xz/ArrayCache;)V
    .registers 16
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "uncompSize"    # J
    .param p4, "lc"    # I
    .param p5, "lp"    # I
    .param p6, "pb"    # I
    .param p7, "dictSize"    # I
    .param p8, "presetDict"    # [B
    .param p9, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x4

    .line 590
    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-ltz v0, :cond_15

    if-ltz p4, :cond_15

    const/16 v0, 0x8

    if-gt p4, v0, :cond_15

    if-ltz p5, :cond_15

    if-gt p5, v2, :cond_15

    if-ltz p6, :cond_15

    if-le p6, v2, :cond_1b

    .line 592
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 594
    :cond_1b
    iput-object p1, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    .line 595
    iput-object p9, p0, Lorg/tukaani/xz/LZMAInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    .line 599
    invoke-static {p7}, Lorg/tukaani/xz/LZMAInputStream;->getDictSize(I)I

    move-result p7

    .line 600
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_33

    int-to-long v0, p7

    cmp-long v0, v0, p2

    if-lez v0, :cond_33

    .line 601
    long-to-int v0, p2

    invoke-static {v0}, Lorg/tukaani/xz/LZMAInputStream;->getDictSize(I)I

    move-result p7

    .line 603
    :cond_33
    new-instance v0, Lorg/tukaani/xz/lz/LZDecoder;

    invoke-static {p7}, Lorg/tukaani/xz/LZMAInputStream;->getDictSize(I)I

    move-result v1

    invoke-direct {v0, v1, p8, p9}, Lorg/tukaani/xz/lz/LZDecoder;-><init>(I[BLorg/tukaani/xz/ArrayCache;)V

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    .line 604
    new-instance v0, Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

    invoke-direct {v0, p1}, Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

    .line 605
    new-instance v0, Lorg/tukaani/xz/lzma/LZMADecoder;

    iget-object v1, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    iget-object v2, p0, Lorg/tukaani/xz/LZMAInputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

    move v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lorg/tukaani/xz/lzma/LZMADecoder;-><init>(Lorg/tukaani/xz/lz/LZDecoder;Lorg/tukaani/xz/rangecoder/RangeDecoder;III)V

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->lzma:Lorg/tukaani/xz/lzma/LZMADecoder;

    .line 607
    iput-wide p2, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    .line 608
    return-void
.end method

.method private putArraysToCache()V
    .registers 3

    .prologue
    .line 770
    iget-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    if-eqz v0, :cond_e

    .line 771
    iget-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    iget-object v1, p0, Lorg/tukaani/xz/LZMAInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    invoke-virtual {v0, v1}, Lorg/tukaani/xz/lz/LZDecoder;->putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V

    .line 772
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    .line 774
    :cond_e
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 783
    iget-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_f

    .line 784
    invoke-direct {p0}, Lorg/tukaani/xz/LZMAInputStream;->putArraysToCache()V

    .line 787
    :try_start_8
    iget-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_10

    .line 789
    iput-object v1, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    .line 792
    :cond_f
    return-void

    .line 789
    :catchall_10
    move-exception v0

    iput-object v1, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    .line 790
    throw v0
.end method

.method public enableRelaxedEndCondition()V
    .registers 2

    .prologue
    .line 634
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    .line 635
    return-void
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

    .line 657
    iget-object v1, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v3, v2}, Lorg/tukaani/xz/LZMAInputStream;->read([BII)I

    move-result v1

    if-ne v1, v0, :cond_c

    :goto_b
    return v0

    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/LZMAInputStream;->tempBuf:[B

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
    const/4 v4, -0x1

    const-wide/16 v10, 0x0

    .line 684
    if-ltz p2, :cond_10

    if-ltz p3, :cond_10

    add-int v5, p2, p3

    if-ltz v5, :cond_10

    add-int v5, p2, p3

    array-length v6, p1

    if-le v5, v6, :cond_16

    .line 685
    :cond_10
    new-instance v4, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v4}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v4

    .line 687
    :cond_16
    if-nez p3, :cond_1a

    .line 688
    const/4 v3, 0x0

    .line 761
    :cond_19
    :goto_19
    return v3

    .line 690
    :cond_1a
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->in:Ljava/io/InputStream;

    if-nez v5, :cond_26

    .line 691
    new-instance v4, Lorg/tukaani/xz/XZIOException;

    const-string v5, "Stream closed"

    invoke-direct {v4, v5}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 693
    :cond_26
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    if-eqz v5, :cond_2d

    .line 694
    iget-object v4, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    throw v4

    .line 696
    :cond_2d
    iget-boolean v5, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    if-eqz v5, :cond_33

    move v3, v4

    .line 697
    goto :goto_19

    .line 700
    :cond_33
    const/4 v3, 0x0

    .line 702
    .local v3, "size":I
    :cond_34
    if-lez p3, :cond_19

    .line 706
    move v1, p3

    .line 707
    .local v1, "copySizeMax":I
    :try_start_37
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    cmp-long v5, v6, v10

    if-ltz v5, :cond_47

    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    int-to-long v8, p3

    cmp-long v5, v6, v8

    if-gez v5, :cond_47

    .line 708
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    long-to-int v1, v6

    .line 710
    :cond_47
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    invoke-virtual {v5, v1}, Lorg/tukaani/xz/lz/LZDecoder;->setLimit(I)V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_4c} :catch_76

    .line 714
    :try_start_4c
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->lzma:Lorg/tukaani/xz/lzma/LZMADecoder;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/LZMADecoder;->decode()V
    :try_end_51
    .catch Lorg/tukaani/xz/CorruptedInputException; {:try_start_4c .. :try_end_51} :catch_7a
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_51} :catch_76

    .line 733
    :goto_51
    :try_start_51
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    invoke-virtual {v5, p1, p2}, Lorg/tukaani/xz/lz/LZDecoder;->flush([BI)I

    move-result v0

    .line 734
    .local v0, "copiedSize":I
    add-int/2addr p2, v0

    .line 735
    sub-int/2addr p3, v0

    .line 736
    add-int/2addr v3, v0

    .line 738
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    cmp-long v5, v6, v10

    if-ltz v5, :cond_9e

    .line 740
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    int-to-long v8, v0

    sub-long/2addr v6, v8

    iput-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    .line 741
    sget-boolean v5, Lorg/tukaani/xz/LZMAInputStream;->$assertionsDisabled:Z

    if-nez v5, :cond_95

    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    cmp-long v5, v6, v10

    if-gez v5, :cond_95

    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    throw v4
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_76} :catch_76

    .line 763
    .end local v0    # "copiedSize":I
    :catch_76
    move-exception v2

    .line 764
    .local v2, "e":Ljava/io/IOException;
    iput-object v2, p0, Lorg/tukaani/xz/LZMAInputStream;->exception:Ljava/io/IOException;

    .line 765
    throw v2

    .line 715
    .end local v2    # "e":Ljava/io/IOException;
    :catch_7a
    move-exception v2

    .line 720
    .local v2, "e":Lorg/tukaani/xz/CorruptedInputException;
    :try_start_7b
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    const-wide/16 v8, -0x1

    cmp-long v5, v6, v8

    if-nez v5, :cond_8b

    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->lzma:Lorg/tukaani/xz/lzma/LZMADecoder;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/LZMADecoder;->endMarkerDetected()Z

    move-result v5

    if-nez v5, :cond_8c

    .line 721
    :cond_8b
    throw v2

    .line 723
    :cond_8c
    const/4 v5, 0x1

    iput-boolean v5, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 729
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

    invoke-virtual {v5}, Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;->normalize()V

    goto :goto_51

    .line 743
    .end local v2    # "e":Lorg/tukaani/xz/CorruptedInputException;
    .restart local v0    # "copiedSize":I
    :cond_95
    iget-wide v6, p0, Lorg/tukaani/xz/LZMAInputStream;->remainingSize:J

    cmp-long v5, v6, v10

    if-nez v5, :cond_9e

    .line 744
    const/4 v5, 0x1

    iput-boolean v5, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    .line 747
    :cond_9e
    iget-boolean v5, p0, Lorg/tukaani/xz/LZMAInputStream;->endReached:Z

    if-eqz v5, :cond_34

    .line 752
    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->lz:Lorg/tukaani/xz/lz/LZDecoder;

    invoke-virtual {v5}, Lorg/tukaani/xz/lz/LZDecoder;->hasPending()Z

    move-result v5

    if-nez v5, :cond_b6

    iget-boolean v5, p0, Lorg/tukaani/xz/LZMAInputStream;->relaxedEndCondition:Z

    if-nez v5, :cond_bc

    iget-object v5, p0, Lorg/tukaani/xz/LZMAInputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;

    .line 753
    invoke-virtual {v5}, Lorg/tukaani/xz/rangecoder/RangeDecoderFromStream;->isFinished()Z

    move-result v5

    if-nez v5, :cond_bc

    .line 754
    :cond_b6
    new-instance v4, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v4}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v4

    .line 756
    :cond_bc
    invoke-direct {p0}, Lorg/tukaani/xz/LZMAInputStream;->putArraysToCache()V
    :try_end_bf
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_bf} :catch_76

    .line 757
    if-nez v3, :cond_19

    move v3, v4

    goto/16 :goto_19
.end method
