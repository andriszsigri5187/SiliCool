.class public Lorg/tukaani/xz/LZMAOutputStream;
.super Lorg/tukaani/xz/FinishableOutputStream;
.source "LZMAOutputStream.java"


# instance fields
.field private final arrayCache:Lorg/tukaani/xz/ArrayCache;

.field private currentUncompressedSize:J

.field private exception:Ljava/io/IOException;

.field private final expectedUncompressedSize:J

.field private finished:Z

.field private lz:Lorg/tukaani/xz/lz/LZEncoder;

.field private lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

.field private out:Ljava/io/OutputStream;

.field private final props:I

.field private final rc:Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;

.field private final tempBuf:[B

.field private final useEndMarker:Z


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;J)V
    .registers 12
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # Lorg/tukaani/xz/LZMA2Options;
    .param p3, "inputSize"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 130
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v6}, Lorg/tukaani/xz/LZMAOutputStream;-><init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;JLorg/tukaani/xz/ArrayCache;)V

    .line 131
    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;JLorg/tukaani/xz/ArrayCache;)V
    .registers 15
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # Lorg/tukaani/xz/LZMA2Options;
    .param p3, "inputSize"    # J
    .param p5, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 158
    const-wide/16 v0, -0x1

    cmp-long v0, p3, v0

    if-nez v0, :cond_11

    move v5, v4

    :goto_8
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v6, p3

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Lorg/tukaani/xz/LZMAOutputStream;-><init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;ZZJLorg/tukaani/xz/ArrayCache;)V

    .line 159
    return-void

    .line 158
    :cond_11
    const/4 v5, 0x0

    goto :goto_8
.end method

.method public constructor <init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;Z)V
    .registers 5
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # Lorg/tukaani/xz/LZMA2Options;
    .param p3, "useEndMarker"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 182
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/tukaani/xz/LZMAOutputStream;-><init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;ZLorg/tukaani/xz/ArrayCache;)V

    .line 183
    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;ZLorg/tukaani/xz/ArrayCache;)V
    .registers 14
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # Lorg/tukaani/xz/LZMA2Options;
    .param p3, "useEndMarker"    # Z
    .param p4, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 210
    const/4 v4, 0x0

    const-wide/16 v6, -0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    move-object v8, p4

    invoke-direct/range {v1 .. v8}, Lorg/tukaani/xz/LZMAOutputStream;-><init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;ZZJLorg/tukaani/xz/ArrayCache;)V

    .line 211
    return-void
.end method

.method private constructor <init>(Ljava/io/OutputStream;Lorg/tukaani/xz/LZMA2Options;ZZJLorg/tukaani/xz/ArrayCache;)V
    .registers 23
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "options"    # Lorg/tukaani/xz/LZMA2Options;
    .param p3, "useHeader"    # Z
    .param p4, "useEndMarker"    # Z
    .param p5, "expectedUncompressedSize"    # J
    .param p7, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 47
    invoke-direct {p0}, Lorg/tukaani/xz/FinishableOutputStream;-><init>()V

    .line 36
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    .line 38
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->finished:Z

    .line 39
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    .line 41
    const/4 v2, 0x1

    new-array v2, v2, [B

    iput-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->tempBuf:[B

    .line 48
    if-nez p1, :cond_1a

    .line 49
    new-instance v2, Ljava/lang/NullPointerException;

    invoke-direct {v2}, Ljava/lang/NullPointerException;-><init>()V

    throw v2

    .line 52
    :cond_1a
    const-wide/16 v2, -0x1

    cmp-long v2, p5, v2

    if-gez v2, :cond_28

    .line 53
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Invalid expected input size (less than -1)"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 56
    :cond_28
    move/from16 v0, p4

    iput-boolean v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->useEndMarker:Z

    .line 57
    move-wide/from16 v0, p5

    iput-wide v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    .line 59
    move-object/from16 v0, p7

    iput-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    .line 61
    move-object/from16 v0, p1

    iput-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->out:Ljava/io/OutputStream;

    .line 62
    new-instance v2, Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;

    move-object/from16 v0, p1

    invoke-direct {v2, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;

    .line 64
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getDictSize()I

    move-result v7

    .line 65
    .local v7, "dictSize":I
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;

    .line 66
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getLc()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getLp()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getPb()I

    move-result v5

    .line 67
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getMode()I

    move-result v6

    const/4 v8, 0x0

    .line 68
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getNiceLen()I

    move-result v9

    .line 69
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getMatchFinder()I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getDepthLimit()I

    move-result v11

    move-object/from16 v12, p7

    .line 65
    invoke-static/range {v2 .. v12}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getInstance(Lorg/tukaani/xz/rangecoder/RangeEncoder;IIIIIIIIILorg/tukaani/xz/ArrayCache;)Lorg/tukaani/xz/lzma/LZMAEncoder;

    move-result-object v2

    iput-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    .line 72
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    invoke-virtual {v2}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getLZEncoder()Lorg/tukaani/xz/lz/LZEncoder;

    move-result-object v2

    iput-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    .line 74
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getPresetDict()[B

    move-result-object v14

    .line 75
    .local v14, "presetDict":[B
    if-eqz v14, :cond_8c

    array-length v2, v14

    if-lez v2, :cond_8c

    .line 76
    if-eqz p3, :cond_87

    .line 77
    new-instance v2, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v3, "Preset dictionary cannot be used in .lzma files (try a raw LZMA stream instead)"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 81
    :cond_87
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v2, v7, v14}, Lorg/tukaani/xz/lz/LZEncoder;->setPresetDict(I[B)V

    .line 84
    :cond_8c
    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getPb()I

    move-result v2

    mul-int/lit8 v2, v2, 0x5

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getLp()I

    move-result v3

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x9

    invoke-virtual/range {p2 .. p2}, Lorg/tukaani/xz/LZMA2Options;->getLc()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->props:I

    .line 86
    if-eqz p3, :cond_cd

    .line 88
    iget v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->props:I

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 92
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_aa
    const/4 v2, 0x4

    if-ge v13, v2, :cond_b9

    .line 93
    and-int/lit16 v2, v7, 0xff

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 94
    ushr-int/lit8 v7, v7, 0x8

    .line 92
    add-int/lit8 v13, v13, 0x1

    goto :goto_aa

    .line 100
    :cond_b9
    const/4 v13, 0x0

    :goto_ba
    const/16 v2, 0x8

    if-ge v13, v2, :cond_cd

    .line 101
    mul-int/lit8 v2, v13, 0x8

    ushr-long v2, p5, v2

    long-to-int v2, v2

    and-int/lit16 v2, v2, 0xff

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 100
    add-int/lit8 v13, v13, 0x1

    goto :goto_ba

    .line 103
    .end local v13    # "i":I
    :cond_cd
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
    .line 313
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->out:Ljava/io/OutputStream;

    if-eqz v1, :cond_f

    .line 315
    :try_start_4
    invoke-virtual {p0}, Lorg/tukaani/xz/LZMAOutputStream;->finish()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_7} :catch_1e

    .line 319
    :goto_7
    :try_start_7
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_16

    .line 325
    :cond_c
    :goto_c
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->out:Ljava/io/OutputStream;

    .line 328
    :cond_f
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    if-eqz v1, :cond_20

    .line 329
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    throw v1

    .line 320
    :catch_16
    move-exception v0

    .line 321
    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    if-nez v1, :cond_c

    .line 322
    iput-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    goto :goto_c

    .line 316
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1e
    move-exception v1

    goto :goto_7

    .line 330
    :cond_20
    return-void
.end method

.method public finish()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 277
    iget-boolean v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->finished:Z

    if-nez v1, :cond_73

    .line 278
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    if-eqz v1, :cond_c

    .line 279
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    throw v1

    .line 282
    :cond_c
    :try_start_c
    iget-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    const-wide/16 v4, -0x1

    cmp-long v1, v2, v4

    if-eqz v1, :cond_4d

    iget-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    iget-wide v4, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    cmp-long v1, v2, v4

    if-eqz v1, :cond_4d

    .line 284
    new-instance v1, Lorg/tukaani/xz/XZIOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected uncompressed size ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") doesn\'t equal the number of bytes written to the stream ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_49} :catch_49

    .line 296
    :catch_49
    move-exception v0

    .line 297
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    .line 298
    throw v0

    .line 289
    .end local v0    # "e":Ljava/io/IOException;
    :cond_4d
    :try_start_4d
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v1}, Lorg/tukaani/xz/lz/LZEncoder;->setFinishing()V

    .line 290
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    invoke-virtual {v1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeForLZMA1()V

    .line 292
    iget-boolean v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->useEndMarker:Z

    if-eqz v1, :cond_60

    .line 293
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    invoke-virtual {v1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeLZMA1EndMarker()V

    .line 295
    :cond_60
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;

    invoke-virtual {v1}, Lorg/tukaani/xz/rangecoder/RangeEncoderToStream;->finish()I
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_65} :catch_49

    .line 301
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->finished:Z

    .line 303
    iget-object v1, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    invoke-virtual {v1, v2}, Lorg/tukaani/xz/lzma/LZMAEncoder;->putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V

    .line 304
    iput-object v6, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    .line 305
    iput-object v6, p0, Lorg/tukaani/xz/LZMAOutputStream;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    .line 307
    :cond_73
    return-void
.end method

.method public flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 270
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "LZMAOutputStream does not support flushing"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getProps()I
    .registers 2

    .prologue
    .line 219
    iget v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->props:I

    return v0
.end method

.method public getUncompressedSize()J
    .registers 3

    .prologue
    .line 228
    iget-wide v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    return-wide v0
.end method

.method public write(I)V
    .registers 5
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 232
    iget-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->tempBuf:[B

    int-to-byte v1, p1

    aput-byte v1, v0, v2

    .line 233
    iget-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->tempBuf:[B

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v2, v1}, Lorg/tukaani/xz/LZMAOutputStream;->write([BII)V

    .line 234
    return-void
.end method

.method public write([BII)V
    .registers 10
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 237
    if-ltz p2, :cond_d

    if-ltz p3, :cond_d

    add-int v2, p2, p3

    if-ltz v2, :cond_d

    add-int v2, p2, p3

    array-length v3, p1

    if-le v2, v3, :cond_13

    .line 238
    :cond_d
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v2}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v2

    .line 240
    :cond_13
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    if-eqz v2, :cond_1a

    .line 241
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    throw v2

    .line 243
    :cond_1a
    iget-boolean v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->finished:Z

    if-eqz v2, :cond_26

    .line 244
    new-instance v2, Lorg/tukaani/xz/XZIOException;

    const-string v3, "Stream finished or closed"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 246
    :cond_26
    iget-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_59

    iget-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    iget-wide v4, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    sub-long/2addr v2, v4

    int-to-long v4, p3

    cmp-long v2, v2, v4

    if-gez v2, :cond_59

    .line 248
    new-instance v2, Lorg/tukaani/xz/XZIOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected uncompressed input size ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lorg/tukaani/xz/LZMAOutputStream;->expectedUncompressedSize:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytes) was exceeded"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 251
    :cond_59
    iget-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    int-to-long v4, p3

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->currentUncompressedSize:J

    .line 254
    :goto_5f
    if-lez p3, :cond_73

    .line 255
    :try_start_61
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v2, p1, p2, p3}, Lorg/tukaani/xz/lz/LZEncoder;->fillWindow([BII)I

    move-result v1

    .line 256
    .local v1, "used":I
    add-int/2addr p2, v1

    .line 257
    sub-int/2addr p3, v1

    .line 258
    iget-object v2, p0, Lorg/tukaani/xz/LZMAOutputStream;->lzma:Lorg/tukaani/xz/lzma/LZMAEncoder;

    invoke-virtual {v2}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeForLZMA1()V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_6e} :catch_6f

    goto :goto_5f

    .line 260
    .end local v1    # "used":I
    :catch_6f
    move-exception v0

    .line 261
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Lorg/tukaani/xz/LZMAOutputStream;->exception:Ljava/io/IOException;

    .line 262
    throw v0

    .line 264
    .end local v0    # "e":Ljava/io/IOException;
    :cond_73
    return-void
.end method
