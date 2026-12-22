.class public final Lorg/tukaani/xz/lz/LZDecoder;
.super Ljava/lang/Object;
.source "LZDecoder.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final buf:[B

.field private final bufSize:I

.field private full:I

.field private limit:I

.field private pendingDist:I

.field private pendingLen:I

.field private pos:I

.field private start:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 18
    const-class v0, Lorg/tukaani/xz/lz/LZDecoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/lz/LZDecoder;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public constructor <init>(I[BLorg/tukaani/xz/ArrayCache;)V
    .registers 8
    .param p1, "dictSize"    # I
    .param p2, "presetDict"    # [B
    .param p3, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    const/4 v3, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    .line 22
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 23
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    .line 24
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    .line 25
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingLen:I

    .line 26
    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingDist:I

    .line 29
    iput p1, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    .line 30
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    invoke-virtual {p3, v0, v3}, Lorg/tukaani/xz/ArrayCache;->getByteArray(IZ)[B

    move-result-object v0

    iput-object v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    .line 32
    if-eqz p2, :cond_36

    .line 33
    array-length v0, p2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 34
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    .line 35
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    .line 36
    array-length v0, p2

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    invoke-static {p2, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    :cond_36
    return-void
.end method


# virtual methods
.method public copyUncompressed(Ljava/io/DataInputStream;I)V
    .registers 6
    .param p1, "inData"    # Ljava/io/DataInputStream;
    .param p2, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 144
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v1, v2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 145
    .local v0, "copySize":I
    iget-object v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    invoke-virtual {p1, v1, v2, v0}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 146
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 148
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    if-ge v1, v2, :cond_1f

    .line 149
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    .line 150
    :cond_1f
    return-void
.end method

.method public flush([BI)I
    .registers 6
    .param p1, "out"    # [B
    .param p2, "outOff"    # I

    .prologue
    .line 153
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    sub-int v0, v1, v2

    .line 154
    .local v0, "copySize":I
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    if-ne v1, v2, :cond_f

    .line 155
    const/4 v1, 0x0

    iput v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 157
    :cond_f
    iget-object v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 158
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    .line 160
    return v0
.end method

.method public getByte(I)I
    .registers 4
    .param p1, "dist"    # I

    .prologue
    .line 72
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v1, p1

    add-int/lit8 v0, v1, -0x1

    .line 73
    .local v0, "offset":I
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    if-lt p1, v1, :cond_c

    .line 74
    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    add-int/2addr v0, v1

    .line 76
    :cond_c
    iget-object v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    return v1
.end method

.method public getPos()I
    .registers 2

    .prologue
    .line 68
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    return v0
.end method

.method public hasPending()Z
    .registers 2

    .prologue
    .line 64
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingLen:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public hasSpace()Z
    .registers 3

    .prologue
    .line 60
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V
    .registers 3
    .param p1, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 41
    iget-object v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    invoke-virtual {p1, v0}, Lorg/tukaani/xz/ArrayCache;->putArray([B)V

    .line 42
    return-void
.end method

.method public putByte(B)V
    .registers 5
    .param p1, "b"    # B

    .prologue
    .line 80
    iget-object v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    aput-byte p1, v0, v1

    .line 82
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    if-ge v0, v1, :cond_14

    .line 83
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    .line 84
    :cond_14
    return-void
.end method

.method public repeat(II)V
    .registers 9
    .param p1, "dist"    # I
    .param p2, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 87
    if-ltz p1, :cond_6

    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    if-lt p1, v3, :cond_c

    .line 88
    :cond_6
    new-instance v3, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v3}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    throw v3

    .line 90
    :cond_c
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    iget v4, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v3, v4

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 91
    .local v2, "left":I
    sub-int v3, p2, v2

    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingLen:I

    .line 92
    iput p1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingDist:I

    .line 94
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v3, p1

    add-int/lit8 v0, v3, -0x1

    .line 95
    .local v0, "back":I
    if-gez v0, :cond_5d

    .line 98
    sget-boolean v3, Lorg/tukaani/xz/lz/LZDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_32

    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    iget v4, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    if-eq v3, v4, :cond_32

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 99
    :cond_32
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    add-int/2addr v0, v3

    .line 104
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    sub-int/2addr v3, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 105
    .local v1, "copySize":I
    sget-boolean v3, Lorg/tukaani/xz/lz/LZDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_4a

    add-int/lit8 v3, p1, 0x1

    if-le v1, v3, :cond_4a

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 107
    :cond_4a
    iget-object v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget-object v4, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v5, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    invoke-static {v3, v0, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 109
    const/4 v0, 0x0

    .line 110
    sub-int/2addr v2, v1

    .line 112
    if-nez v2, :cond_5d

    .line 135
    :cond_5c
    :goto_5c
    return-void

    .line 116
    .end local v1    # "copySize":I
    :cond_5d
    sget-boolean v3, Lorg/tukaani/xz/lz/LZDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_6b

    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    if-lt v0, v3, :cond_6b

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 117
    :cond_6b
    sget-boolean v3, Lorg/tukaani/xz/lz/LZDecoder;->$assertionsDisabled:Z

    if-nez v3, :cond_77

    if-gtz v2, :cond_77

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 127
    :cond_77
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 128
    .restart local v1    # "copySize":I
    iget-object v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget-object v4, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v5, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    invoke-static {v3, v0, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 130
    sub-int/2addr v2, v1

    .line 131
    if-gtz v2, :cond_77

    .line 133
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    iget v4, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    if-ge v3, v4, :cond_5c

    .line 134
    iget v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    iput v3, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    goto :goto_5c
.end method

.method public repeatPending()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 138
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingLen:I

    if-lez v0, :cond_b

    .line 139
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingDist:I

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pendingLen:I

    invoke-virtual {p0, v0, v1}, Lorg/tukaani/xz/lz/LZDecoder;->repeat(II)V

    .line 140
    :cond_b
    return-void
.end method

.method public reset()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 45
    iput v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->start:I

    .line 46
    iput v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    .line 47
    iput v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->full:I

    .line 48
    iput v2, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    .line 49
    iget-object v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->buf:[B

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    add-int/lit8 v1, v1, -0x1

    aput-byte v2, v0, v1

    .line 50
    return-void
.end method

.method public setLimit(I)V
    .registers 4
    .param p1, "outMax"    # I

    .prologue
    .line 53
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    iget v1, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt v0, p1, :cond_c

    .line 54
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->bufSize:I

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    .line 57
    :goto_b
    return-void

    .line 56
    :cond_c
    iget v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/tukaani/xz/lz/LZDecoder;->limit:I

    goto :goto_b
.end method
