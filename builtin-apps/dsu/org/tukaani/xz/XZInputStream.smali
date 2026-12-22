.class public Lorg/tukaani/xz/XZInputStream;
.super Ljava/io/InputStream;
.source "XZInputStream.java"


# instance fields
.field private final arrayCache:Lorg/tukaani/xz/ArrayCache;

.field private endReached:Z

.field private exception:Ljava/io/IOException;

.field private in:Ljava/io/InputStream;

.field private final memoryLimit:I

.field private final tempBuf:[B

.field private final verifyCheck:Z

.field private xzIn:Lorg/tukaani/xz/SingleXZInputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 3
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 102
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 103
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
    .line 169
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;IZ)V

    .line 170
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ILorg/tukaani/xz/ArrayCache;)V
    .registers 5
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 208
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, p3}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;IZLorg/tukaani/xz/ArrayCache;)V

    .line 209
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;IZ)V
    .registers 5
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "verifyCheck"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 264
    invoke-static {}, Lorg/tukaani/xz/ArrayCache;->getDefaultCache()Lorg/tukaani/xz/ArrayCache;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;IZLorg/tukaani/xz/ArrayCache;)V

    .line 265
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;IZLorg/tukaani/xz/ArrayCache;)V
    .registers 6
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "memoryLimit"    # I
    .param p3, "verifyCheck"    # Z
    .param p4, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 306
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/tukaani/xz/XZInputStream;->endReached:Z

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    .line 73
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/tukaani/xz/XZInputStream;->tempBuf:[B

    .line 307
    iput-object p4, p0, Lorg/tukaani/xz/XZInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    .line 308
    iput-object p1, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    .line 309
    iput p2, p0, Lorg/tukaani/xz/XZInputStream;->memoryLimit:I

    .line 310
    iput-boolean p3, p0, Lorg/tukaani/xz/XZInputStream;->verifyCheck:Z

    .line 311
    new-instance v0, Lorg/tukaani/xz/SingleXZInputStream;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/tukaani/xz/SingleXZInputStream;-><init>(Ljava/io/InputStream;IZLorg/tukaani/xz/ArrayCache;)V

    iput-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    .line 313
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
    .line 136
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;ILorg/tukaani/xz/ArrayCache;)V

    .line 137
    return-void
.end method

.method private prepareNextStream()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x3

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 420
    new-instance v7, Ljava/io/DataInputStream;

    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    invoke-direct {v7, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 421
    .local v7, "inData":Ljava/io/DataInputStream;
    const/16 v0, 0xc

    new-array v4, v0, [B

    .line 428
    .local v4, "buf":[B
    :cond_e
    invoke-virtual {v7, v4, v2, v1}, Ljava/io/DataInputStream;->read([BII)I

    move-result v8

    .line 429
    .local v8, "ret":I
    const/4 v0, -0x1

    if-ne v8, v0, :cond_18

    .line 430
    iput-boolean v1, p0, Lorg/tukaani/xz/XZInputStream;->endReached:Z

    .line 454
    :goto_17
    return-void

    .line 436
    :cond_18
    invoke-virtual {v7, v4, v1, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 438
    aget-byte v0, v4, v2

    if-nez v0, :cond_2c

    aget-byte v0, v4, v1

    if-nez v0, :cond_2c

    const/4 v0, 0x2

    aget-byte v0, v4, v0

    if-nez v0, :cond_2c

    aget-byte v0, v4, v3

    if-eqz v0, :cond_e

    .line 443
    :cond_2c
    const/4 v0, 0x4

    const/16 v1, 0x8

    invoke-virtual {v7, v4, v0, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 446
    :try_start_32
    new-instance v0, Lorg/tukaani/xz/SingleXZInputStream;

    iget-object v1, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    iget v2, p0, Lorg/tukaani/xz/XZInputStream;->memoryLimit:I

    iget-boolean v3, p0, Lorg/tukaani/xz/XZInputStream;->verifyCheck:Z

    iget-object v5, p0, Lorg/tukaani/xz/XZInputStream;->arrayCache:Lorg/tukaani/xz/ArrayCache;

    invoke-direct/range {v0 .. v5}, Lorg/tukaani/xz/SingleXZInputStream;-><init>(Ljava/io/InputStream;IZ[BLorg/tukaani/xz/ArrayCache;)V

    iput-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;
    :try_end_41
    .catch Lorg/tukaani/xz/XZFormatException; {:try_start_32 .. :try_end_41} :catch_42

    goto :goto_17

    .line 448
    :catch_42
    move-exception v6

    .line 451
    .local v6, "e":Lorg/tukaani/xz/XZFormatException;
    new-instance v0, Lorg/tukaani/xz/CorruptedInputException;

    const-string v1, "Garbage after a valid XZ Stream"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v0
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
    .line 468
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    if-nez v0, :cond_c

    .line 469
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 471
    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    if-eqz v0, :cond_13

    .line 472
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    throw v0

    .line 474
    :cond_13
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    if-nez v0, :cond_19

    const/4 v0, 0x0

    :goto_18
    return v0

    :cond_19
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    invoke-virtual {v0}, Lorg/tukaani/xz/SingleXZInputStream;->available()I

    move-result v0

    goto :goto_18
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 486
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/tukaani/xz/XZInputStream;->close(Z)V

    .line 487
    return-void
.end method

.method public close(Z)V
    .registers 5
    .param p1, "closeInput"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 513
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_1a

    .line 514
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    if-eqz v0, :cond_11

    .line 515
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/tukaani/xz/SingleXZInputStream;->close(Z)V

    .line 516
    iput-object v2, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    .line 520
    :cond_11
    if-eqz p1, :cond_18

    .line 521
    :try_start_13
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_1b

    .line 523
    :cond_18
    iput-object v2, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    .line 526
    :cond_1a
    return-void

    .line 523
    :catchall_1b
    move-exception v0

    iput-object v2, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    .line 524
    throw v0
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

    .line 337
    iget-object v1, p0, Lorg/tukaani/xz/XZInputStream;->tempBuf:[B

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v3, v2}, Lorg/tukaani/xz/XZInputStream;->read([BII)I

    move-result v1

    if-ne v1, v0, :cond_c

    :goto_b
    return v0

    :cond_c
    iget-object v0, p0, Lorg/tukaani/xz/XZInputStream;->tempBuf:[B

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    goto :goto_b
.end method

.method public read([BII)I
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
    const/4 v3, -0x1

    .line 375
    if-ltz p2, :cond_e

    if-ltz p3, :cond_e

    add-int v4, p2, p3

    if-ltz v4, :cond_e

    add-int v4, p2, p3

    array-length v5, p1

    if-le v4, v5, :cond_14

    .line 376
    :cond_e
    new-instance v3, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v3}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v3

    .line 378
    :cond_14
    if-nez p3, :cond_18

    .line 379
    const/4 v2, 0x0

    .line 416
    :cond_17
    :goto_17
    return v2

    .line 381
    :cond_18
    iget-object v4, p0, Lorg/tukaani/xz/XZInputStream;->in:Ljava/io/InputStream;

    if-nez v4, :cond_24

    .line 382
    new-instance v3, Lorg/tukaani/xz/XZIOException;

    const-string v4, "Stream closed"

    invoke-direct {v3, v4}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 384
    :cond_24
    iget-object v4, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    if-eqz v4, :cond_2b

    .line 385
    iget-object v3, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    throw v3

    .line 387
    :cond_2b
    iget-boolean v4, p0, Lorg/tukaani/xz/XZInputStream;->endReached:Z

    if-eqz v4, :cond_31

    move v2, v3

    .line 388
    goto :goto_17

    .line 390
    :cond_31
    const/4 v2, 0x0

    .line 393
    .local v2, "size":I
    :cond_32
    :goto_32
    if-lez p3, :cond_17

    .line 394
    :try_start_34
    iget-object v4, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    if-nez v4, :cond_43

    .line 395
    invoke-direct {p0}, Lorg/tukaani/xz/XZInputStream;->prepareNextStream()V

    .line 396
    iget-boolean v4, p0, Lorg/tukaani/xz/XZInputStream;->endReached:Z

    if-eqz v4, :cond_43

    .line 397
    if-nez v2, :cond_17

    move v2, v3

    goto :goto_17

    .line 400
    :cond_43
    iget-object v4, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;

    invoke-virtual {v4, p1, p2, p3}, Lorg/tukaani/xz/SingleXZInputStream;->read([BII)I

    move-result v1

    .line 402
    .local v1, "ret":I
    if-lez v1, :cond_4f

    .line 403
    add-int/2addr v2, v1

    .line 404
    add-int/2addr p2, v1

    .line 405
    sub-int/2addr p3, v1

    goto :goto_32

    .line 406
    :cond_4f
    if-ne v1, v3, :cond_32

    .line 407
    const/4 v4, 0x0

    iput-object v4, p0, Lorg/tukaani/xz/XZInputStream;->xzIn:Lorg/tukaani/xz/SingleXZInputStream;
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_54} :catch_55

    goto :goto_32

    .line 410
    .end local v1    # "ret":I
    :catch_55
    move-exception v0

    .line 411
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Lorg/tukaani/xz/XZInputStream;->exception:Ljava/io/IOException;

    .line 412
    if-nez v2, :cond_17

    .line 413
    throw v0
.end method
