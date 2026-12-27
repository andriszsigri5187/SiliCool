.class public abstract Lorg/tukaani/xz/rangecoder/RangeEncoder;
.super Lorg/tukaani/xz/rangecoder/RangeCoder;
.source "RangeEncoder.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final BIT_PRICE_SHIFT_BITS:I = 0x4

.field private static final MOVE_REDUCING_BITS:I = 0x4

.field private static final prices:[I


# instance fields
.field private cache:B

.field cacheSize:J

.field private low:J

.field private range:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    .line 15
    const-class v4, Lorg/tukaani/xz/rangecoder/RangeEncoder;

    invoke-virtual {v4}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v4

    if-nez v4, :cond_2a

    const/4 v4, 0x1

    :goto_9
    sput-boolean v4, Lorg/tukaani/xz/rangecoder/RangeEncoder;->$assertionsDisabled:Z

    .line 19
    const/16 v4, 0x80

    new-array v4, v4, [I

    sput-object v4, Lorg/tukaani/xz/rangecoder/RangeEncoder;->prices:[I

    .line 33
    const/16 v1, 0x8

    .local v1, "i":I
    :goto_13
    const/16 v4, 0x800

    if-ge v1, v4, :cond_3a

    .line 35
    move v3, v1

    .line 36
    .local v3, "w":I
    const/4 v0, 0x0

    .line 38
    .local v0, "bitCount":I
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1a
    const/4 v4, 0x4

    if-ge v2, v4, :cond_2f

    .line 39
    mul-int/2addr v3, v3

    .line 40
    shl-int/lit8 v0, v0, 0x1

    .line 42
    :goto_20
    const/high16 v4, -0x10000

    and-int/2addr v4, v3

    if-eqz v4, :cond_2c

    .line 43
    ushr-int/lit8 v3, v3, 0x1

    .line 44
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 15
    .end local v0    # "bitCount":I
    .end local v1    # "i":I
    .end local v2    # "j":I
    .end local v3    # "w":I
    :cond_2a
    const/4 v4, 0x0

    goto :goto_9

    .line 38
    .restart local v0    # "bitCount":I
    .restart local v1    # "i":I
    .restart local v2    # "j":I
    .restart local v3    # "w":I
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 48
    :cond_2f
    sget-object v4, Lorg/tukaani/xz/rangecoder/RangeEncoder;->prices:[I

    shr-int/lit8 v5, v1, 0x4

    rsub-int v6, v0, 0xa1

    aput v6, v4, v5

    .line 34
    add-int/lit8 v1, v1, 0x10

    goto :goto_13

    .line 52
    .end local v0    # "bitCount":I
    .end local v2    # "j":I
    .end local v3    # "w":I
    :cond_3a
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Lorg/tukaani/xz/rangecoder/RangeCoder;-><init>()V

    return-void
.end method

.method public static getBitPrice(II)I
    .registers 4
    .param p0, "prob"    # I
    .param p1, "bit"    # I

    .prologue
    .line 123
    sget-boolean v0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_f

    if-eqz p1, :cond_f

    const/4 v0, 0x1

    if-eq p1, v0, :cond_f

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 124
    :cond_f
    sget-object v0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->prices:[I

    neg-int v1, p1

    and-int/lit16 v1, v1, 0x7ff

    xor-int/2addr v1, p0

    ushr-int/lit8 v1, v1, 0x4

    aget v0, v0, v1

    return v0
.end method

.method public static getBitTreePrice([SI)I
    .registers 5
    .param p0, "probs"    # [S
    .param p1, "symbol"    # I

    .prologue
    .line 145
    const/4 v1, 0x0

    .line 146
    .local v1, "price":I
    array-length v2, p0

    or-int/2addr p1, v2

    .line 149
    :cond_3
    and-int/lit8 v0, p1, 0x1

    .line 150
    .local v0, "bit":I
    ushr-int/lit8 p1, p1, 0x1

    .line 151
    aget-short v2, p0, p1

    invoke-static {v2, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v2

    add-int/2addr v1, v2

    .line 152
    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    .line 154
    return v1
.end method

.method public static getDirectBitsPrice(I)I
    .registers 2
    .param p0, "count"    # I

    .prologue
    .line 198
    shl-int/lit8 v0, p0, 0x4

    return v0
.end method

.method public static getReverseBitTreePrice([SI)I
    .registers 6
    .param p0, "probs"    # [S
    .param p1, "symbol"    # I

    .prologue
    .line 171
    const/4 v2, 0x0

    .line 172
    .local v2, "price":I
    const/4 v1, 0x1

    .line 173
    .local v1, "index":I
    array-length v3, p0

    or-int/2addr p1, v3

    .line 176
    :cond_4
    and-int/lit8 v0, p1, 0x1

    .line 177
    .local v0, "bit":I
    ushr-int/lit8 p1, p1, 0x1

    .line 178
    aget-short v3, p0, v1

    invoke-static {v3, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 179
    shl-int/lit8 v3, v1, 0x1

    or-int v1, v3, v0

    .line 180
    const/4 v3, 0x1

    if-ne p1, v3, :cond_4

    .line 182
    return v2
.end method

.method private shiftLow()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v6, 0x1

    .line 82
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    const/16 v4, 0x20

    ushr-long/2addr v2, v4

    long-to-int v0, v2

    .line 84
    .local v0, "lowHi":I
    if-nez v0, :cond_15

    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    const-wide v4, 0xff000000L

    cmp-long v2, v2, v4

    if-gez v2, :cond_32

    .line 85
    :cond_15
    iget-byte v1, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cache:B

    .line 88
    .local v1, "temp":I
    :cond_17
    add-int v2, v1, v0

    invoke-virtual {p0, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->writeByte(I)V

    .line 89
    const/16 v1, 0xff

    .line 90
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cacheSize:J

    sub-long/2addr v2, v6

    iput-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cacheSize:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_17

    .line 92
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    const/16 v4, 0x18

    ushr-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    iput-byte v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cache:B

    .line 95
    .end local v1    # "temp":I
    :cond_32
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cacheSize:J

    add-long/2addr v2, v6

    iput-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cacheSize:J

    .line 96
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    const-wide/32 v4, 0xffffff

    and-long/2addr v2, v4

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    iput-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    .line 97
    return-void
.end method


# virtual methods
.method public encodeBit([SII)V
    .registers 12
    .param p1, "probs"    # [S
    .param p2, "index"    # I
    .param p3, "bit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 101
    aget-short v1, p1, p2

    .line 102
    .local v1, "prob":I
    iget v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    ushr-int/lit8 v2, v2, 0xb

    mul-int v0, v2, v1

    .line 105
    .local v0, "bound":I
    if-nez p3, :cond_25

    .line 106
    iput v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 107
    rsub-int v2, v1, 0x800

    ushr-int/lit8 v2, v2, 0x5

    add-int/2addr v2, v1

    int-to-short v2, v2

    aput-short v2, p1, p2

    .line 115
    :goto_14
    iget v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    if-nez v2, :cond_24

    .line 116
    iget v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 117
    invoke-direct {p0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->shiftLow()V

    .line 119
    :cond_24
    return-void

    .line 110
    :cond_25
    iget-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    int-to-long v4, v0

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    .line 111
    iget v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 112
    ushr-int/lit8 v2, v1, 0x5

    sub-int v2, v1, v2

    int-to-short v2, v2

    aput-short v2, p1, p2

    goto :goto_14
.end method

.method public encodeBitTree([SI)V
    .registers 7
    .param p1, "probs"    # [S
    .param p2, "symbol"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 129
    const/4 v1, 0x1

    .line 130
    .local v1, "index":I
    array-length v2, p1

    .line 133
    .local v2, "mask":I
    :cond_2
    ushr-int/lit8 v2, v2, 0x1

    .line 134
    and-int v0, p2, v2

    .line 135
    .local v0, "bit":I
    invoke-virtual {p0, p1, v1, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 137
    shl-int/lit8 v1, v1, 0x1

    .line 138
    if-eqz v0, :cond_f

    .line 139
    or-int/lit8 v1, v1, 0x1

    .line 141
    :cond_f
    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 142
    return-void
.end method

.method public encodeDirectBits(II)V
    .registers 7
    .param p1, "value"    # I
    .param p2, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 187
    :cond_0
    iget v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    ushr-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 188
    iget-wide v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    iget v2, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    add-int/lit8 p2, p2, -0x1

    ushr-int v3, p1, p2

    and-int/lit8 v3, v3, 0x1

    rsub-int/lit8 v3, v3, 0x0

    and-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    .line 190
    iget v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    const/high16 v1, -0x1000000

    and-int/2addr v0, v1

    if-nez v0, :cond_27

    .line 191
    iget v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 192
    invoke-direct {p0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->shiftLow()V

    .line 194
    :cond_27
    if-nez p2, :cond_0

    .line 195
    return-void
.end method

.method public encodeReverseBitTree([SI)V
    .registers 6
    .param p1, "probs"    # [S
    .param p2, "symbol"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 159
    const/4 v1, 0x1

    .line 160
    .local v1, "index":I
    array-length v2, p1

    or-int/2addr p2, v2

    .line 163
    :cond_3
    and-int/lit8 v0, p2, 0x1

    .line 164
    .local v0, "bit":I
    ushr-int/lit8 p2, p2, 0x1

    .line 165
    invoke-virtual {p0, p1, v1, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 166
    shl-int/lit8 v2, v1, 0x1

    or-int v1, v2, v0

    .line 167
    const/4 v2, 0x1

    if-ne p2, v2, :cond_3

    .line 168
    return-void
.end method

.method public finish()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 69
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/4 v1, 0x5

    if-ge v0, v1, :cond_a

    .line 70
    invoke-direct {p0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->shiftLow()V

    .line 69
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 76
    :cond_a
    const/4 v1, -0x1

    return v1
.end method

.method public getPendingSize()I
    .registers 2

    .prologue
    .line 65
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public reset()V
    .registers 3

    .prologue
    .line 55
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->low:J

    .line 56
    const/4 v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->range:I

    .line 57
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cache:B

    .line 58
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lorg/tukaani/xz/rangecoder/RangeEncoder;->cacheSize:J

    .line 59
    return-void
.end method

.method abstract writeByte(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
