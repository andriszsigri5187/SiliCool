.class final Lorg/tukaani/xz/lzma/LZMAEncoderNormal;
.super Lorg/tukaani/xz/lzma/LZMAEncoder;
.source "LZMAEncoderNormal.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final EXTRA_SIZE_AFTER:I = 0x1000

.field private static final EXTRA_SIZE_BEFORE:I = 0x1000

.field private static final OPTS:I = 0x1000


# instance fields
.field private matches:Lorg/tukaani/xz/lz/Matches;

.field private final nextState:Lorg/tukaani/xz/lzma/State;

.field private optCur:I

.field private optEnd:I

.field private final opts:[Lorg/tukaani/xz/lzma/Optimum;

.field private final repLens:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 18
    const-class v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method constructor <init>(Lorg/tukaani/xz/rangecoder/RangeEncoder;IIIIIIIILorg/tukaani/xz/ArrayCache;)V
    .registers 20
    .param p1, "rc"    # Lorg/tukaani/xz/rangecoder/RangeEncoder;
    .param p2, "lc"    # I
    .param p3, "lp"    # I
    .param p4, "pb"    # I
    .param p5, "dictSize"    # I
    .param p6, "extraSizeBefore"    # I
    .param p7, "niceLen"    # I
    .param p8, "mf"    # I
    .param p9, "depthLimit"    # I
    .param p10, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 46
    const/16 v0, 0x1000

    .line 47
    invoke-static {p6, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x1000

    const/16 v4, 0x111

    move v0, p5

    move/from16 v3, p7

    move/from16 v5, p8

    move/from16 v6, p9

    move-object/from16 v7, p10

    .line 46
    invoke-static/range {v0 .. v7}, Lorg/tukaani/xz/lz/LZEncoder;->getInstance(IIIIIIILorg/tukaani/xz/ArrayCache;)Lorg/tukaani/xz/lz/LZEncoder;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lorg/tukaani/xz/lzma/LZMAEncoder;-><init>(Lorg/tukaani/xz/rangecoder/RangeEncoder;Lorg/tukaani/xz/lz/LZEncoder;IIIII)V

    .line 24
    const/16 v0, 0x1000

    new-array v0, v0, [Lorg/tukaani/xz/lzma/Optimum;

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    .line 25
    const/4 v0, 0x0

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 26
    const/4 v0, 0x0

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    .line 32
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    .line 33
    new-instance v0, Lorg/tukaani/xz/lzma/State;

    invoke-direct {v0}, Lorg/tukaani/xz/lzma/State;-><init>()V

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    .line 54
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_3b
    const/16 v0, 0x1000

    if-ge v8, v0, :cond_4b

    .line 55
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    new-instance v1, Lorg/tukaani/xz/lzma/Optimum;

    invoke-direct {v1}, Lorg/tukaani/xz/lzma/Optimum;-><init>()V

    aput-object v1, v0, v8

    .line 54
    add-int/lit8 v8, v8, 0x1

    goto :goto_3b

    .line 56
    :cond_4b
    return-void
.end method

.method private calc1BytePrices(IIII)V
    .registers 23
    .param p1, "pos"    # I
    .param p2, "posState"    # I
    .param p3, "avail"    # I
    .param p4, "anyRepPrice"    # I

    .prologue
    .line 376
    const/4 v13, 0x0

    .line 378
    .local v13, "nextIsByte":Z
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v4

    .line 379
    .local v4, "curByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v6, v6, v7

    iget-object v6, v6, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v5

    .line 382
    .local v5, "matchByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v6

    iget v0, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x1

    .line 383
    invoke-virtual {v6, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v7, v7, v8

    iget-object v8, v7, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move/from16 v7, p1

    invoke-virtual/range {v3 .. v8}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->getPrice(IIIILorg/tukaani/xz/lzma/State;)I

    move-result v3

    add-int v12, v17, v3

    .line 385
    .local v12, "literalPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    if-ge v12, v3, :cond_77

    .line 386
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    const/4 v7, -0x1

    invoke-virtual {v3, v12, v6, v7}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 387
    const/4 v13, 0x1

    .line 391
    :cond_77
    if-ne v5, v4, :cond_dc

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    if-eq v3, v6, :cond_9d

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    if-eqz v3, :cond_dc

    .line 393
    :cond_9d
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v6

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p2

    invoke-virtual {v0, v1, v3, v2}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getShortRepPrice(ILorg/tukaani/xz/lzma/State;I)I

    move-result v16

    .line 396
    .local v16, "shortRepPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v0, v16

    if-gt v0, v3, :cond_dc

    .line 397
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v6, v6, 0x1

    aget-object v3, v3, v6

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    const/4 v7, 0x0

    move/from16 v0, v16

    invoke-virtual {v3, v0, v6, v7}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 398
    const/4 v13, 0x1

    .line 404
    .end local v16    # "shortRepPrice":I
    :cond_dc
    if-nez v13, :cond_173

    if-eq v5, v4, :cond_173

    const/4 v3, 0x2

    move/from16 v0, p3

    if-le v0, v3, :cond_173

    .line 405
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    add-int/lit8 v6, p3, -0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 406
    .local v11, "lenLimit":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v7, v7, v8

    iget-object v7, v7, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    const/4 v8, 0x0

    aget v7, v7, v8

    invoke-virtual {v3, v6, v7, v11}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(III)I

    move-result v10

    .line 408
    .local v10, "len":I
    const/4 v3, 0x2

    if-lt v10, v3, :cond_173

    .line 409
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v6, v6, v7

    iget-object v6, v6, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v6}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    .line 410
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    .line 411
    add-int/lit8 v3, p1, 0x1

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->posMask:I

    and-int v14, v3, v6

    .line 412
    .local v14, "nextPosState":I
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    .line 413
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v10, v6, v14}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getLongRepAndLenPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v3

    add-int v15, v12, v3

    .line 416
    .local v15, "price":I
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v3, v3, 0x1

    add-int v9, v3, v10

    .line 417
    .local v9, "i":I
    :goto_141
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-ge v3, v9, :cond_15b

    .line 418
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    iput v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    aget-object v3, v3, v6

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    goto :goto_141

    .line 420
    :cond_15b
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v9

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    if-ge v15, v3, :cond_173

    .line 421
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v9

    move-object/from16 v0, p0

    iget v6, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    const/4 v7, 0x0

    invoke-virtual {v3, v15, v6, v7}, Lorg/tukaani/xz/lzma/Optimum;->set2(III)V

    .line 424
    .end local v9    # "i":I
    .end local v10    # "len":I
    .end local v11    # "lenLimit":I
    .end local v14    # "nextPosState":I
    .end local v15    # "price":I
    :cond_173
    return-void
.end method

.method private calcLongRepPrices(IIII)I
    .registers 26
    .param p1, "pos"    # I
    .param p2, "posState"    # I
    .param p3, "avail"    # I
    .param p4, "anyRepPrice"    # I

    .prologue
    .line 431
    const/16 v20, 0x2

    .line 432
    .local v20, "startLen":I
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    move/from16 v0, p3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 434
    .local v16, "lenLimit":I
    const/4 v10, 0x0

    .local v10, "rep":I
    :goto_d
    const/4 v3, 0x4

    if-ge v10, v3, :cond_16f

    .line 435
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v7, v7, v9

    iget-object v7, v7, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    aget v7, v7, v10

    move/from16 v0, v16

    invoke-virtual {v3, v7, v0}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(II)I

    move-result v11

    .line 436
    .local v11, "len":I
    const/4 v3, 0x2

    if-ge v11, v3, :cond_2e

    .line 434
    :cond_2b
    :goto_2b
    add-int/lit8 v10, v10, 0x1

    goto :goto_d

    .line 439
    :cond_2e
    :goto_2e
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v7, v11

    if-ge v3, v7, :cond_4d

    .line 440
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    iput v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    aget-object v3, v3, v7

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    goto :goto_2e

    .line 442
    :cond_4d
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v7

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p2

    invoke-virtual {v0, v1, v10, v3, v2}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getLongRepPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v17

    .line 445
    .local v17, "longRepPrice":I
    move v13, v11

    .local v13, "i":I
    :goto_64
    const/4 v3, 0x2

    if-lt v13, v3, :cond_97

    .line 446
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    .line 447
    move/from16 v0, p2

    invoke-virtual {v3, v13, v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->getPrice(II)I

    move-result v3

    add-int v8, v17, v3

    .line 448
    .local v8, "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v7, v13

    aget-object v3, v3, v7

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    if-ge v8, v3, :cond_94

    .line 449
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v7, v13

    aget-object v3, v3, v7

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    invoke-virtual {v3, v8, v7, v10}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 445
    :cond_94
    add-int/lit8 v13, v13, -0x1

    goto :goto_64

    .line 452
    .end local v8    # "price":I
    :cond_97
    if-nez v10, :cond_9b

    .line 453
    add-int/lit8 v20, v11, 0x1

    .line 455
    :cond_9b
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    sub-int v7, p3, v11

    add-int/lit8 v7, v7, -0x1

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 456
    .local v15, "len2Limit":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    add-int/lit8 v7, v11, 0x1

    move-object/from16 v0, p0

    iget-object v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v12, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v9, v9, v12

    iget-object v9, v9, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    aget v9, v9, v10

    invoke-virtual {v3, v7, v9, v15}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(III)I

    move-result v14

    .line 459
    .local v14, "len2":I
    const/4 v3, 0x2

    if-lt v14, v3, :cond_2b

    .line 461
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    .line 462
    move/from16 v0, p2

    invoke-virtual {v3, v11, v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->getPrice(II)I

    move-result v3

    add-int v19, v17, v3

    .line 463
    .local v19, "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v7, v7, v9

    iget-object v7, v7, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v7}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    .line 464
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLongRep()V

    .line 467
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x0

    invoke-virtual {v3, v11, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(II)I

    move-result v4

    .line 468
    .local v4, "curByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v5

    .line 469
    .local v5, "matchByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x1

    invoke-virtual {v3, v11, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(II)I

    move-result v6

    .line 470
    .local v6, "prevByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    add-int v7, p1, v11

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual/range {v3 .. v8}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->getPrice(IIIILorg/tukaani/xz/lzma/State;)I

    move-result v3

    add-int v8, v19, v3

    .line 472
    .end local v19    # "price":I
    .restart local v8    # "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    .line 475
    add-int v3, p1, v11

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->posMask:I

    and-int v18, v3, v7

    .line 476
    .local v18, "nextPosState":I
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-virtual {v0, v3, v14, v7, v1}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getLongRepAndLenPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v3

    add-int/2addr v8, v3

    .line 479
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v3, v11

    add-int/lit8 v3, v3, 0x1

    add-int v13, v3, v14

    .line 480
    :goto_13b
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-ge v3, v13, :cond_155

    .line 481
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    iput v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    aget-object v3, v3, v7

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    goto :goto_13b

    .line 483
    :cond_155
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v13

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    if-ge v8, v3, :cond_2b

    .line 484
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v7, v3, v13

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v12}, Lorg/tukaani/xz/lzma/Optimum;->set3(IIIII)V

    goto/16 :goto_2b

    .line 488
    .end local v4    # "curByte":I
    .end local v5    # "matchByte":I
    .end local v6    # "prevByte":I
    .end local v8    # "price":I
    .end local v11    # "len":I
    .end local v13    # "i":I
    .end local v14    # "len2":I
    .end local v15    # "len2Limit":I
    .end local v17    # "longRepPrice":I
    .end local v18    # "nextPosState":I
    :cond_16f
    return v20
.end method

.method private calcNormalMatchPrices(IIIII)V
    .registers 27
    .param p1, "pos"    # I
    .param p2, "posState"    # I
    .param p3, "avail"    # I
    .param p4, "anyMatchPrice"    # I
    .param p5, "startLen"    # I

    .prologue
    .line 498
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v7, v7, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v7, v7, -0x1

    aget v3, v3, v7

    move/from16 v0, p3

    if-le v3, v0, :cond_4a

    .line 499
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    const/4 v7, 0x0

    iput v7, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    .line 500
    :goto_1b
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v7, v7, Lorg/tukaani/xz/lz/Matches;->count:I

    aget v3, v3, v7

    move/from16 v0, p3

    if-ge v3, v0, :cond_38

    .line 501
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v7, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    goto :goto_1b

    .line 503
    :cond_38
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v9, v7, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v7, Lorg/tukaani/xz/lz/Matches;->count:I

    aput p3, v3, v9

    .line 506
    :cond_4a
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v7, v7, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v7, v7, -0x1

    aget v3, v3, v7

    move/from16 v0, p5

    if-ge v3, v0, :cond_5f

    .line 567
    :goto_5e
    return-void

    .line 509
    :cond_5f
    :goto_5f
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    move-object/from16 v0, p0

    iget-object v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v9, v9, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v10, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v10, v10, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v10, v10, -0x1

    aget v9, v9, v10

    add-int/2addr v7, v9

    if-ge v3, v7, :cond_8e

    .line 510
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    iput v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    aget-object v3, v3, v7

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    goto :goto_5f

    .line 512
    :cond_8e
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v7

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, p4

    invoke-virtual {v0, v1, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getNormalMatchPrice(ILorg/tukaani/xz/lzma/State;)I

    move-result v20

    .line 515
    .local v20, "normalMatchPrice":I
    const/16 v17, 0x0

    .line 516
    .local v17, "match":I
    :goto_a4
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    aget v3, v3, v17

    move/from16 v0, p5

    if-le v0, v3, :cond_b3

    .line 517
    add-int/lit8 v17, v17, 0x1

    goto :goto_a4

    .line 519
    :cond_b3
    move/from16 v11, p5

    .line 520
    .local v11, "len":I
    :goto_b5
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->dist:[I

    aget v13, v3, v17

    .line 524
    .local v13, "dist":I
    move-object/from16 v0, p0

    move/from16 v1, v20

    move/from16 v2, p2

    invoke-virtual {v0, v1, v13, v11, v2}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getMatchAndLenPrice(IIII)I

    move-result v18

    .line 526
    .local v18, "matchAndLenPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v7, v11

    aget-object v3, v3, v7

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v0, v18

    if-ge v0, v3, :cond_ee

    .line 527
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v7, v11

    aget-object v3, v3, v7

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v9, v13, 0x4

    move/from16 v0, v18

    invoke-virtual {v3, v0, v7, v9}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 530
    :cond_ee
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    aget v3, v3, v17

    if-eq v11, v3, :cond_fb

    .line 519
    :cond_f8
    add-int/lit8 v11, v11, 0x1

    goto :goto_b5

    .line 534
    :cond_fb
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    sub-int v7, p3, v11

    add-int/lit8 v7, v7, -0x1

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 535
    .local v16, "len2Limit":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    add-int/lit8 v7, v11, 0x1

    move/from16 v0, v16

    invoke-virtual {v3, v7, v13, v0}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(III)I

    move-result v15

    .line 537
    .local v15, "len2":I
    const/4 v3, 0x2

    if-lt v15, v3, :cond_1b7

    .line 538
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v7, v7, v9

    iget-object v7, v7, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v7}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    .line 539
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateMatch()V

    .line 542
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x0

    invoke-virtual {v3, v11, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(II)I

    move-result v4

    .line 543
    .local v4, "curByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v5

    .line 544
    .local v5, "matchByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v7, 0x1

    invoke-virtual {v3, v11, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(II)I

    move-result v6

    .line 545
    .local v6, "prevByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    add-int v7, p1, v11

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    .line 546
    invoke-virtual/range {v3 .. v8}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->getPrice(IIIILorg/tukaani/xz/lzma/State;)I

    move-result v3

    add-int v8, v18, v3

    .line 549
    .local v8, "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    .line 552
    add-int v3, p1, v11

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->posMask:I

    and-int v19, v3, v7

    .line 553
    .local v19, "nextPosState":I
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->nextState:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v3, v15, v7, v1}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getLongRepAndLenPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v3

    add-int/2addr v8, v3

    .line 556
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/2addr v3, v11

    add-int/lit8 v3, v3, 0x1

    add-int v14, v3, v15

    .line 557
    .local v14, "i":I
    :goto_183
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-ge v3, v14, :cond_19d

    .line 558
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    iput v7, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    aget-object v3, v3, v7

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    goto :goto_183

    .line 560
    :cond_19d
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    if-ge v8, v3, :cond_1b7

    .line 561
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v7, v3, v14

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v10, v13, 0x4

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v12}, Lorg/tukaani/xz/lzma/Optimum;->set3(IIIII)V

    .line 564
    .end local v4    # "curByte":I
    .end local v5    # "matchByte":I
    .end local v6    # "prevByte":I
    .end local v8    # "price":I
    .end local v14    # "i":I
    .end local v19    # "nextPosState":I
    :cond_1b7
    add-int/lit8 v17, v17, 0x1

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v3, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    move/from16 v0, v17

    if-ne v0, v3, :cond_f8

    goto/16 :goto_5e
.end method

.method private convertOpts()I
    .registers 7

    .prologue
    .line 70
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    iput v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    .line 72
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v4, v4, v5

    iget v1, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 75
    .local v1, "optPrev":I
    :cond_c
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v0, v4, v5

    .line 77
    .local v0, "opt":Lorg/tukaani/xz/lzma/Optimum;
    iget-boolean v4, v0, Lorg/tukaani/xz/lzma/Optimum;->prev1IsLiteral:Z

    if-eqz v4, :cond_41

    .line 78
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    iput v5, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 79
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    const/4 v5, -0x1

    iput v5, v4, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    .line 80
    add-int/lit8 v2, v1, -0x1

    .end local v1    # "optPrev":I
    .local v2, "optPrev":I
    iput v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 82
    iget-boolean v4, v0, Lorg/tukaani/xz/lzma/Optimum;->hasPrev2:Z

    if-eqz v4, :cond_6c

    .line 83
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v2

    add-int/lit8 v5, v2, 0x1

    iput v5, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 84
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v2

    iget v5, v0, Lorg/tukaani/xz/lzma/Optimum;->backPrev2:I

    iput v5, v4, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    .line 85
    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 86
    iget v1, v0, Lorg/tukaani/xz/lzma/Optimum;->optPrev2:I

    .line 90
    .end local v2    # "optPrev":I
    .restart local v1    # "optPrev":I
    :cond_41
    :goto_41
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget v3, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 91
    .local v3, "temp":I
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    iput v5, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 92
    iput v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 93
    move v1, v3

    .line 94
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    if-gtz v4, :cond_c

    .line 96
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    iget v4, v4, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    iput v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 97
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v4, v4, v5

    iget v4, v4, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    iput v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 98
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    return v4

    .end local v1    # "optPrev":I
    .end local v3    # "temp":I
    .restart local v2    # "optPrev":I
    :cond_6c
    move v1, v2

    .end local v2    # "optPrev":I
    .restart local v1    # "optPrev":I
    goto :goto_41
.end method

.method static getMemoryUsage(III)I
    .registers 6
    .param p0, "dictSize"    # I
    .param p1, "extraSizeBefore"    # I
    .param p2, "mf"    # I

    .prologue
    const/16 v2, 0x1000

    .line 36
    .line 37
    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x111

    .line 36
    invoke-static {p0, v0, v2, v1, p2}, Lorg/tukaani/xz/lz/LZEncoder;->getMemoryUsage(IIIII)I

    move-result v0

    add-int/lit16 v0, v0, 0x100

    return v0
.end method

.method private updateOptStateAndReps()V
    .registers 10

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x0

    .line 307
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v1, v3, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    .line 308
    .local v1, "optPrev":I
    sget-boolean v3, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->$assertionsDisabled:Z

    if-nez v3, :cond_18

    iget v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    if-lt v1, v3, :cond_18

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 310
    :cond_18
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-boolean v3, v3, Lorg/tukaani/xz/lzma/Optimum;->prev1IsLiteral:Z

    if-eqz v3, :cond_aa

    .line 311
    add-int/lit8 v1, v1, -0x1

    .line 313
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-boolean v3, v3, Lorg/tukaani/xz/lzma/Optimum;->hasPrev2:Z

    if-eqz v3, :cond_98

    .line 314
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v5, v5, v6

    iget v5, v5, Lorg/tukaani/xz/lzma/Optimum;->optPrev2:I

    aget-object v4, v4, v5

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v4}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    .line 315
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev2:I

    if-ge v3, v8, :cond_8c

    .line 316
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLongRep()V

    .line 323
    :goto_5c
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    .line 328
    :goto_67
    iget v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v3, v3, -0x1

    if-ne v1, v3, :cond_ef

    .line 330
    sget-boolean v3, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->$assertionsDisabled:Z

    if-nez v3, :cond_bc

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    if-eqz v3, :cond_bc

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_bc

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 318
    :cond_8c
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateMatch()V

    goto :goto_5c

    .line 320
    :cond_98
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v4}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    goto :goto_5c

    .line 325
    :cond_aa
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v4}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    goto :goto_67

    .line 332
    :cond_bc
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    if-nez v3, :cond_e3

    .line 333
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateShortRep()V

    .line 337
    :goto_d1
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v1

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v4, v4, v5

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    invoke-static {v3, v7, v4, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 368
    :cond_e2
    :goto_e2
    return-void

    .line 335
    :cond_e3
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    goto :goto_d1

    .line 341
    :cond_ef
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-boolean v3, v3, Lorg/tukaani/xz/lzma/Optimum;->prev1IsLiteral:Z

    if-eqz v3, :cond_14c

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-boolean v3, v3, Lorg/tukaani/xz/lzma/Optimum;->hasPrev2:Z

    if-eqz v3, :cond_14c

    .line 342
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v1, v3, Lorg/tukaani/xz/lzma/Optimum;->optPrev2:I

    .line 343
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v0, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev2:I

    .line 344
    .local v0, "back":I
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLongRep()V

    .line 353
    :goto_11e
    if-ge v0, v8, :cond_185

    .line 354
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    aget v4, v4, v0

    aput v4, v3, v7

    .line 357
    const/4 v2, 0x1

    .local v2, "rep":I
    :goto_133
    if-gt v2, v0, :cond_16e

    .line 358
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    add-int/lit8 v5, v2, -0x1

    aget v4, v4, v5

    aput v4, v3, v2

    .line 357
    add-int/lit8 v2, v2, 0x1

    goto :goto_133

    .line 346
    .end local v0    # "back":I
    .end local v2    # "rep":I
    :cond_14c
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget v0, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    .line 347
    .restart local v0    # "back":I
    if-ge v0, v8, :cond_162

    .line 348
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateLongRep()V

    goto :goto_11e

    .line 350
    :cond_162
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->updateMatch()V

    goto :goto_11e

    .line 360
    .restart local v2    # "rep":I
    :cond_16e
    :goto_16e
    if-ge v2, v8, :cond_e2

    .line 361
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v4, v4, v1

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    aget v4, v4, v2

    aput v4, v3, v2

    .line 360
    add-int/lit8 v2, v2, 0x1

    goto :goto_16e

    .line 363
    .end local v2    # "rep":I
    :cond_185
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    add-int/lit8 v4, v0, -0x4

    aput v4, v3, v7

    .line 364
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v1

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v4, v4, v5

    iget-object v4, v4, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    const/4 v5, 0x1

    const/4 v6, 0x3

    invoke-static {v3, v7, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_e2
.end method


# virtual methods
.method getNextSymbol()I
    .registers 31

    .prologue
    .line 104
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-ge v3, v8, :cond_3d

    .line 105
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    sub-int v17, v3, v8

    .line 106
    .local v17, "len":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->optPrev:I

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 107
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 300
    .end local v17    # "len":I
    :goto_3c
    return v17

    .line 111
    :cond_3d
    sget-boolean v3, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->$assertionsDisabled:Z

    if-nez v3, :cond_51

    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-eq v3, v8, :cond_51

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 112
    :cond_51
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 113
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    .line 114
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 116
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->readAhead:I

    const/4 v8, -0x1

    if-ne v3, v8, :cond_6f

    .line 117
    invoke-virtual/range {p0 .. p0}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getMatches()Lorg/tukaani/xz/lz/Matches;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    .line 123
    :cond_6f
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v3}, Lorg/tukaani/xz/lz/LZEncoder;->getAvail()I

    move-result v3

    const/16 v8, 0x111

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 124
    .local v11, "avail":I
    const/4 v3, 0x2

    if-ge v11, v3, :cond_83

    .line 125
    const/16 v17, 0x1

    goto :goto_3c

    .line 128
    :cond_83
    const/16 v25, 0x0

    .line 129
    .local v25, "repBest":I
    const/16 v24, 0x0

    .local v24, "rep":I
    :goto_87
    const/4 v3, 0x4

    move/from16 v0, v24

    if-ge v0, v3, :cond_c4

    .line 130
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    move-object/from16 v0, p0

    iget-object v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->reps:[I

    aget v9, v9, v24

    invoke-virtual {v8, v9, v11}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(II)I

    move-result v8

    aput v8, v3, v24

    .line 132
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v24

    const/4 v8, 0x2

    if-ge v3, v8, :cond_b3

    .line 133
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    const/4 v8, 0x0

    aput v8, v3, v24

    .line 129
    :cond_b0
    :goto_b0
    add-int/lit8 v24, v24, 0x1

    goto :goto_87

    .line 137
    :cond_b3
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v24

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v8, v8, v25

    if-le v3, v8, :cond_b0

    .line 138
    move/from16 v25, v24

    goto :goto_b0

    .line 142
    :cond_c4
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v25

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    if-lt v3, v8, :cond_eb

    .line 143
    move/from16 v0, v25

    move-object/from16 v1, p0

    iput v0, v1, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 144
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v25

    add-int/lit8 v3, v3, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->skip(I)V

    .line 145
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v17, v3, v25

    goto/16 :goto_3c

    .line 150
    :cond_eb
    const/16 v21, 0x0

    .line 151
    .local v21, "mainLen":I
    const/16 v20, 0x0

    .line 152
    .local v20, "mainDist":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v3, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    if-lez v3, :cond_130

    .line 153
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v8, v8, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v8, v8, -0x1

    aget v21, v3, v8

    .line 154
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->dist:[I

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v8, v8, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v8, v8, -0x1

    aget v20, v3, v8

    .line 157
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    move/from16 v0, v21

    if-lt v0, v3, :cond_130

    .line 158
    add-int/lit8 v3, v20, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 159
    add-int/lit8 v3, v21, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->skip(I)V

    move/from16 v17, v21

    .line 160
    goto/16 :goto_3c

    .line 164
    :cond_130
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v4

    .line 165
    .local v4, "curByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->reps:[I

    const/4 v9, 0x0

    aget v8, v8, v9

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v3, v8}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v5

    .line 170
    .local v5, "matchByte":I
    const/4 v3, 0x2

    move/from16 v0, v21

    if-ge v0, v3, :cond_15e

    if-eq v4, v5, :cond_15e

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v25

    const/4 v8, 0x2

    if-ge v3, v8, :cond_15e

    .line 172
    const/16 v17, 0x1

    goto/16 :goto_3c

    .line 175
    :cond_15e
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v3}, Lorg/tukaani/xz/lz/LZEncoder;->getPos()I

    move-result v7

    .line 176
    .local v7, "pos":I
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->posMask:I

    and-int v10, v7, v3

    .line 180
    .local v10, "posState":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v6

    .line 181
    .local v6, "prevByte":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual/range {v3 .. v8}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->getPrice(IIIILorg/tukaani/xz/lzma/State;)I

    move-result v18

    .line 183
    .local v18, "literalPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v8, 0x1

    aget-object v3, v3, v8

    const/4 v8, 0x0

    const/4 v9, -0x1

    move/from16 v0, v18

    invoke-virtual {v3, v0, v8, v9}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 186
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getAnyMatchPrice(Lorg/tukaani/xz/lzma/State;I)I

    move-result v12

    .line 187
    .local v12, "anyMatchPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getAnyRepPrice(ILorg/tukaani/xz/lzma/State;)I

    move-result v14

    .line 191
    .local v14, "anyRepPrice":I
    if-ne v5, v4, :cond_1ca

    .line 192
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v3, v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getShortRepPrice(ILorg/tukaani/xz/lzma/State;I)I

    move-result v27

    .line 194
    .local v27, "shortRepPrice":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v8, 0x1

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v0, v27

    if-ge v0, v3, :cond_1ca

    .line 195
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v8, 0x1

    aget-object v3, v3, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    move/from16 v0, v27

    invoke-virtual {v3, v0, v8, v9}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 200
    .end local v27    # "shortRepPrice":I
    :cond_1ca
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v3, v3, v25

    move/from16 v0, v21

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    .line 201
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    const/4 v8, 0x2

    if-ge v3, v8, :cond_206

    .line 202
    sget-boolean v3, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->$assertionsDisabled:Z

    if-nez v3, :cond_1f5

    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-eqz v3, :cond_1f5

    new-instance v3, Ljava/lang/AssertionError;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    invoke-direct {v3, v8}, Ljava/lang/AssertionError;-><init>(I)V

    throw v3

    .line 203
    :cond_1f5
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v8, 0x1

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->backPrev:I

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->back:I

    .line 204
    const/16 v17, 0x1

    goto/16 :goto_3c

    .line 211
    :cond_206
    invoke-virtual/range {p0 .. p0}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->updatePrices()V

    .line 216
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/4 v8, 0x0

    aget-object v3, v3, v8

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3, v8}, Lorg/tukaani/xz/lzma/State;->set(Lorg/tukaani/xz/lzma/State;)V

    .line 217
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->reps:[I

    const/4 v8, 0x0

    move-object/from16 v0, p0

    iget-object v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    const/16 v28, 0x0

    aget-object v9, v9, v28

    iget-object v9, v9, Lorg/tukaani/xz/lzma/Optimum;->reps:[I

    const/16 v28, 0x0

    const/16 v29, 0x4

    move/from16 v0, v28

    move/from16 v1, v29

    invoke-static {v3, v8, v9, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 220
    move-object/from16 v0, p0

    iget v0, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    move/from16 v16, v0

    .local v16, "i":I
    :goto_239
    const/4 v3, 0x2

    move/from16 v0, v16

    if-lt v0, v3, :cond_24a

    .line 221
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v16

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/Optimum;->reset()V

    .line 220
    add-int/lit8 v16, v16, -0x1

    goto :goto_239

    .line 224
    :cond_24a
    const/16 v24, 0x0

    :goto_24c
    const/4 v3, 0x4

    move/from16 v0, v24

    if-ge v0, v3, :cond_299

    .line 225
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    aget v26, v3, v24

    .line 226
    .local v26, "repLen":I
    const/4 v3, 0x2

    move/from16 v0, v26

    if-ge v0, v3, :cond_25f

    .line 224
    :goto_25c
    add-int/lit8 v24, v24, 0x1

    goto :goto_24c

    .line 229
    :cond_25f
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    move/from16 v1, v24

    invoke-virtual {v0, v14, v1, v3, v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getLongRepPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v19

    .line 232
    .local v19, "longRepPrice":I
    :cond_26b
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    move/from16 v0, v26

    invoke-virtual {v3, v0, v10}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->getPrice(II)I

    move-result v3

    add-int v23, v19, v3

    .line 234
    .local v23, "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v26

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v0, v23

    if-ge v0, v3, :cond_291

    .line 235
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v26

    const/4 v8, 0x0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v3, v0, v8, v1}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 236
    :cond_291
    add-int/lit8 v26, v26, -0x1

    const/4 v3, 0x2

    move/from16 v0, v26

    if-ge v0, v3, :cond_26b

    goto :goto_25c

    .line 241
    .end local v19    # "longRepPrice":I
    .end local v23    # "price":I
    .end local v26    # "repLen":I
    :cond_299
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->repLens:[I

    const/4 v8, 0x0

    aget v3, v3, v8

    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x2

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 242
    .restart local v17    # "len":I
    move/from16 v0, v17

    move/from16 v1, v21

    if-gt v0, v1, :cond_30e

    .line 243
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getNormalMatchPrice(ILorg/tukaani/xz/lzma/State;)I

    move-result v22

    .line 248
    .local v22, "normalMatchPrice":I
    const/16 v16, 0x0

    .line 249
    :goto_2b9
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    aget v3, v3, v16

    move/from16 v0, v17

    if-le v0, v3, :cond_2ca

    .line 250
    add-int/lit8 v16, v16, 0x1

    goto :goto_2b9

    .line 263
    .local v15, "dist":I
    .restart local v23    # "price":I
    :cond_2c8
    add-int/lit8 v17, v17, 0x1

    .line 253
    .end local v15    # "dist":I
    .end local v23    # "price":I
    :cond_2ca
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->dist:[I

    aget v15, v3, v16

    .line 254
    .restart local v15    # "dist":I
    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v17

    invoke-virtual {v0, v1, v15, v2, v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getMatchAndLenPrice(IIII)I

    move-result v23

    .line 256
    .restart local v23    # "price":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v17

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move/from16 v0, v23

    if-ge v0, v3, :cond_2f6

    .line 257
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    aget-object v3, v3, v17

    const/4 v8, 0x0

    add-int/lit8 v9, v15, 0x4

    move/from16 v0, v23

    invoke-virtual {v3, v0, v8, v9}, Lorg/tukaani/xz/lzma/Optimum;->set1(III)V

    .line 259
    :cond_2f6
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    aget v3, v3, v16

    move/from16 v0, v17

    if-ne v0, v3, :cond_2c8

    .line 260
    add-int/lit8 v16, v16, 0x1

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v3, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    move/from16 v0, v16

    if-ne v0, v3, :cond_2c8

    .line 269
    .end local v15    # "dist":I
    .end local v22    # "normalMatchPrice":I
    .end local v23    # "price":I
    :cond_30e
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v3}, Lorg/tukaani/xz/lz/LZEncoder;->getAvail()I

    move-result v3

    const/16 v8, 0xfff

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 274
    :cond_31c
    :goto_31c
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    if-ge v3, v8, :cond_352

    .line 275
    invoke-virtual/range {p0 .. p0}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getMatches()Lorg/tukaani/xz/lz/Matches;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    .line 276
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v3, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    if-lez v3, :cond_358

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget-object v3, v3, Lorg/tukaani/xz/lz/Matches;->len:[I

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v8, v8, Lorg/tukaani/xz/lz/Matches;->count:I

    add-int/lit8 v8, v8, -0x1

    aget v3, v3, v8

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->niceLen:I

    if-lt v3, v8, :cond_358

    .line 300
    :cond_352
    invoke-direct/range {p0 .. p0}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->convertOpts()I

    move-result v17

    goto/16 :goto_3c

    .line 280
    :cond_358
    add-int/lit8 v11, v11, -0x1

    .line 281
    add-int/lit8 v7, v7, 0x1

    .line 282
    move-object/from16 v0, p0

    iget v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->posMask:I

    and-int v10, v7, v3

    .line 284
    invoke-direct/range {p0 .. p0}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->updateOptStateAndReps()V

    .line 285
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v8

    iget v3, v3, Lorg/tukaani/xz/lzma/Optimum;->price:I

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v9, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v8, v8, v9

    iget-object v8, v8, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    .line 286
    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getAnyMatchPrice(Lorg/tukaani/xz/lzma/State;I)I

    move-result v8

    add-int v12, v3, v8

    .line 287
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->opts:[Lorg/tukaani/xz/lzma/Optimum;

    move-object/from16 v0, p0

    iget v8, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    aget-object v3, v3, v8

    iget-object v3, v3, Lorg/tukaani/xz/lzma/Optimum;->state:Lorg/tukaani/xz/lzma/State;

    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getAnyRepPrice(ILorg/tukaani/xz/lzma/State;)I

    move-result v14

    .line 289
    move-object/from16 v0, p0

    invoke-direct {v0, v7, v10, v11, v14}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->calc1BytePrices(IIII)V

    .line 291
    const/4 v3, 0x2

    if-lt v11, v3, :cond_31c

    .line 292
    move-object/from16 v0, p0

    invoke-direct {v0, v7, v10, v11, v14}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->calcLongRepPrices(IIII)I

    move-result v13

    .line 294
    .local v13, "startLen":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->matches:Lorg/tukaani/xz/lz/Matches;

    iget v3, v3, Lorg/tukaani/xz/lz/Matches;->count:I

    if-lez v3, :cond_31c

    move-object/from16 v8, p0

    move v9, v7

    .line 295
    invoke-direct/range {v8 .. v13}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->calcNormalMatchPrices(IIIII)V

    goto/16 :goto_31c
.end method

.method public reset()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optCur:I

    .line 60
    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->optEnd:I

    .line 61
    invoke-super {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->reset()V

    .line 62
    return-void
.end method
