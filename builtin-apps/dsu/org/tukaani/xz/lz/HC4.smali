.class final Lorg/tukaani/xz/lz/HC4;
.super Lorg/tukaani/xz/lz/LZEncoder;
.source "HC4.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final chain:[I

.field private cyclicPos:I

.field private final cyclicSize:I

.field private final depthLimit:I

.field private final hash:Lorg/tukaani/xz/lz/Hash234;

.field private lzPos:I

.field private final matches:Lorg/tukaani/xz/lz/Matches;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 15
    const-class v0, Lorg/tukaani/xz/lz/HC4;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/lz/HC4;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method constructor <init>(IIIIIILorg/tukaani/xz/ArrayCache;)V
    .registers 15
    .param p1, "dictSize"    # I
    .param p2, "beforeSizeMin"    # I
    .param p3, "readAheadMax"    # I
    .param p4, "niceLen"    # I
    .param p5, "matchLenMax"    # I
    .param p6, "depthLimit"    # I
    .param p7, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 39
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lorg/tukaani/xz/lz/LZEncoder;-><init>(IIIIILorg/tukaani/xz/ArrayCache;)V

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    .line 42
    new-instance v0, Lorg/tukaani/xz/lz/Hash234;

    invoke-direct {v0, p1, p7}, Lorg/tukaani/xz/lz/Hash234;-><init>(ILorg/tukaani/xz/ArrayCache;)V

    iput-object v0, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    .line 45
    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    .line 46
    iget v0, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    const/4 v1, 0x0

    invoke-virtual {p7, v0, v1}, Lorg/tukaani/xz/ArrayCache;->getIntArray(IZ)[I

    move-result-object v0

    iput-object v0, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    .line 47
    iget v0, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    iput v0, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    .line 52
    new-instance v0, Lorg/tukaani/xz/lz/Matches;

    add-int/lit8 v1, p4, -0x1

    invoke-direct {v0, v1}, Lorg/tukaani/xz/lz/Matches;-><init>(I)V

    iput-object v0, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    .line 57
    if-lez p6, :cond_33

    .end local p6    # "depthLimit":I
    :goto_30
    iput p6, p0, Lorg/tukaani/xz/lz/HC4;->depthLimit:I

    .line 58
    return-void

    .line 57
    .restart local p6    # "depthLimit":I
    :cond_33
    div-int/lit8 v0, p4, 0x4

    add-int/lit8 p6, v0, 0x4

    goto :goto_30
.end method

.method static getMemoryUsage(I)I
    .registers 3
    .param p0, "dictSize"    # I

    .prologue
    .line 29
    invoke-static {p0}, Lorg/tukaani/xz/lz/Hash234;->getMemoryUsage(I)I

    move-result v0

    div-int/lit16 v1, p0, 0x100

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    return v0
.end method

.method private movePos()I
    .registers 5

    .prologue
    const v3, 0x7fffffff

    const/4 v2, 0x4

    .line 73
    invoke-virtual {p0, v2, v2}, Lorg/tukaani/xz/lz/HC4;->movePos(II)I

    move-result v0

    .line 75
    .local v0, "avail":I
    if-eqz v0, :cond_34

    .line 76
    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    if-ne v2, v3, :cond_27

    .line 77
    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    sub-int v1, v3, v2

    .line 78
    .local v1, "normalizationOffset":I
    iget-object v2, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v2, v1}, Lorg/tukaani/xz/lz/Hash234;->normalize(I)V

    .line 79
    iget-object v2, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    iget v3, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    invoke-static {v2, v3, v1}, Lorg/tukaani/xz/lz/HC4;->normalize([III)V

    .line 80
    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    .line 83
    .end local v1    # "normalizationOffset":I
    :cond_27
    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    iget v3, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    if-ne v2, v3, :cond_34

    .line 84
    const/4 v2, 0x0

    iput v2, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    .line 87
    :cond_34
    return v0
.end method


# virtual methods
.method public getMatches()Lorg/tukaani/xz/lz/Matches;
    .registers 16

    .prologue
    .line 91
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    const/4 v12, 0x0

    iput v12, v11, Lorg/tukaani/xz/lz/Matches;->count:I

    .line 92
    iget v9, p0, Lorg/tukaani/xz/lz/HC4;->matchLenMax:I

    .line 93
    .local v9, "matchLenLimit":I
    iget v10, p0, Lorg/tukaani/xz/lz/HC4;->niceLen:I

    .line 94
    .local v10, "niceLenLimit":I
    invoke-direct {p0}, Lorg/tukaani/xz/lz/HC4;->movePos()I

    move-result v0

    .line 96
    .local v0, "avail":I
    if-ge v0, v9, :cond_18

    .line 97
    if-nez v0, :cond_14

    .line 98
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    .line 192
    :goto_13
    return-object v11

    .line 100
    :cond_14
    move v9, v0

    .line 101
    if-le v10, v0, :cond_18

    .line 102
    move v10, v0

    .line 105
    :cond_18
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    invoke-virtual {v11, v12, v13}, Lorg/tukaani/xz/lz/Hash234;->calcHashes([BI)V

    .line 106
    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v12}, Lorg/tukaani/xz/lz/Hash234;->getHash2Pos()I

    move-result v12

    sub-int v3, v11, v12

    .line 107
    .local v3, "delta2":I
    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v12}, Lorg/tukaani/xz/lz/Hash234;->getHash3Pos()I

    move-result v12

    sub-int v4, v11, v12

    .line 108
    .local v4, "delta3":I
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v11}, Lorg/tukaani/xz/lz/Hash234;->getHash4Pos()I

    move-result v1

    .line 109
    .local v1, "currentMatch":I
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    invoke-virtual {v11, v12}, Lorg/tukaani/xz/lz/Hash234;->updateTables(I)V

    .line 111
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    aput v1, v11, v12

    .line 113
    const/4 v8, 0x0

    .line 119
    .local v8, "lenBest":I
    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    if-ge v3, v11, :cond_73

    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    sub-int/2addr v12, v3

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    aget-byte v12, v12, v13

    if-ne v11, v12, :cond_73

    .line 120
    const/4 v8, 0x2

    .line 121
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->len:[I

    const/4 v12, 0x0

    const/4 v13, 0x2

    aput v13, v11, v12

    .line 122
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->dist:[I

    const/4 v12, 0x0

    add-int/lit8 v13, v3, -0x1

    aput v13, v11, v12

    .line 123
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    const/4 v12, 0x1

    iput v12, v11, Lorg/tukaani/xz/lz/Matches;->count:I

    .line 130
    :cond_73
    if-eq v3, v4, :cond_9a

    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    if-ge v4, v11, :cond_9a

    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    sub-int/2addr v12, v4

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    aget-byte v12, v12, v13

    if-ne v11, v12, :cond_9a

    .line 132
    const/4 v8, 0x3

    .line 133
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->dist:[I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v13, v12, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v14, v13, 0x1

    iput v14, v12, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v12, v4, -0x1

    aput v12, v11, v13

    .line 134
    move v3, v4

    .line 138
    :cond_9a
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v11, v11, Lorg/tukaani/xz/lz/Matches;->count:I

    if-lez v11, :cond_c8

    .line 139
    :goto_a0
    if-ge v8, v9, :cond_b6

    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v12, v8

    sub-int/2addr v12, v3

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v13, v8

    aget-byte v12, v12, v13

    if-ne v11, v12, :cond_b6

    .line 141
    add-int/lit8 v8, v8, 0x1

    goto :goto_a0

    .line 143
    :cond_b6
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->len:[I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v12, v12, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v12, v12, -0x1

    aput v8, v11, v12

    .line 147
    if-lt v8, v10, :cond_c8

    .line 148
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    goto/16 :goto_13

    .line 153
    :cond_c8
    const/4 v11, 0x3

    if-ge v8, v11, :cond_cc

    .line 154
    const/4 v8, 0x3

    .line 156
    :cond_cc
    iget v5, p0, Lorg/tukaani/xz/lz/HC4;->depthLimit:I

    .line 159
    .local v5, "depth":I
    :goto_ce
    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    sub-int v2, v11, v1

    .line 164
    .local v2, "delta":I
    add-int/lit8 v6, v5, -0x1

    .end local v5    # "depth":I
    .local v6, "depth":I
    if-eqz v5, :cond_da

    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    if-lt v2, v11, :cond_de

    .line 165
    :cond_da
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    goto/16 :goto_13

    .line 167
    :cond_de
    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    sub-int v13, v11, v2

    .line 168
    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    if-le v2, v11, :cond_14a

    iget v11, p0, Lorg/tukaani/xz/lz/HC4;->cyclicSize:I

    :goto_ea
    add-int/2addr v11, v13

    aget v1, v12, v11

    .line 173
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v12, v8

    sub-int/2addr v12, v2

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v13, v8

    aget-byte v12, v12, v13

    if-ne v11, v12, :cond_14c

    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    sub-int/2addr v12, v2

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    aget-byte v12, v12, v13

    if-ne v11, v12, :cond_14c

    .line 176
    const/4 v7, 0x0

    .line 177
    .local v7, "len":I
    :cond_10e
    add-int/lit8 v7, v7, 0x1

    if-ge v7, v9, :cond_123

    .line 178
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v12, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v12, v7

    sub-int/2addr v12, v2

    aget-byte v11, v11, v12

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v13, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    add-int/2addr v13, v7

    aget-byte v12, v12, v13

    if-eq v11, v12, :cond_10e

    .line 183
    :cond_123
    if-le v7, v8, :cond_14c

    .line 184
    move v8, v7

    .line 185
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->len:[I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v12, v12, Lorg/tukaani/xz/lz/Matches;->count:I

    aput v7, v11, v12

    .line 186
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v11, v11, Lorg/tukaani/xz/lz/Matches;->dist:[I

    iget-object v12, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v12, v12, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v13, v2, -0x1

    aput v13, v11, v12

    .line 187
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v12, v11, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v12, v12, 0x1

    iput v12, v11, Lorg/tukaani/xz/lz/Matches;->count:I

    .line 191
    if-lt v7, v10, :cond_14c

    .line 192
    iget-object v11, p0, Lorg/tukaani/xz/lz/HC4;->matches:Lorg/tukaani/xz/lz/Matches;

    goto/16 :goto_13

    .line 168
    .end local v7    # "len":I
    :cond_14a
    const/4 v11, 0x0

    goto :goto_ea

    :cond_14c
    move v5, v6

    .line 195
    .end local v6    # "depth":I
    .restart local v5    # "depth":I
    goto :goto_ce
.end method

.method public putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V
    .registers 3
    .param p1, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 61
    iget-object v0, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    invoke-virtual {p1, v0}, Lorg/tukaani/xz/ArrayCache;->putArray([I)V

    .line 62
    iget-object v0, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v0, p1}, Lorg/tukaani/xz/lz/Hash234;->putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V

    .line 63
    invoke-super {p0, p1}, Lorg/tukaani/xz/lz/LZEncoder;->putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V

    .line 64
    return-void
.end method

.method public skip(I)V
    .registers 6
    .param p1, "len"    # I

    .prologue
    .line 199
    sget-boolean v1, Lorg/tukaani/xz/lz/HC4;->$assertionsDisabled:Z

    if-nez v1, :cond_35

    if-gez p1, :cond_35

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 201
    .end local p1    # "len":I
    .local v0, "len":I
    :goto_c
    add-int/lit8 p1, v0, -0x1

    .end local v0    # "len":I
    .restart local p1    # "len":I
    if-lez v0, :cond_34

    .line 202
    invoke-direct {p0}, Lorg/tukaani/xz/lz/HC4;->movePos()I

    move-result v1

    if-eqz v1, :cond_35

    .line 204
    iget-object v1, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    iget-object v2, p0, Lorg/tukaani/xz/lz/HC4;->buf:[B

    iget v3, p0, Lorg/tukaani/xz/lz/HC4;->readPos:I

    invoke-virtual {v1, v2, v3}, Lorg/tukaani/xz/lz/Hash234;->calcHashes([BI)V

    .line 205
    iget-object v1, p0, Lorg/tukaani/xz/lz/HC4;->chain:[I

    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->cyclicPos:I

    iget-object v3, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    invoke-virtual {v3}, Lorg/tukaani/xz/lz/Hash234;->getHash4Pos()I

    move-result v3

    aput v3, v1, v2

    .line 206
    iget-object v1, p0, Lorg/tukaani/xz/lz/HC4;->hash:Lorg/tukaani/xz/lz/Hash234;

    iget v2, p0, Lorg/tukaani/xz/lz/HC4;->lzPos:I

    invoke-virtual {v1, v2}, Lorg/tukaani/xz/lz/Hash234;->updateTables(I)V

    move v0, p1

    .end local p1    # "len":I
    .restart local v0    # "len":I
    goto :goto_c

    .line 209
    .end local v0    # "len":I
    .restart local p1    # "len":I
    :cond_34
    return-void

    :cond_35
    move v0, p1

    .end local p1    # "len":I
    .restart local v0    # "len":I
    goto :goto_c
.end method
