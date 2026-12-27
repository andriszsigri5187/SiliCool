.class public abstract Lorg/tukaani/xz/lzma/LZMAEncoder;
.super Lorg/tukaani/xz/lzma/LZMACoder;
.source "LZMAEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;,
        Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final ALIGN_PRICE_UPDATE_INTERVAL:I = 0x10

.field private static final DIST_PRICE_UPDATE_INTERVAL:I = 0x80

.field private static final LZMA2_COMPRESSED_LIMIT:I = 0xffe6

.field private static final LZMA2_UNCOMPRESSED_LIMIT:I = 0x1ffeef

.field public static final MODE_FAST:I = 0x1

.field public static final MODE_NORMAL:I = 0x2


# instance fields
.field private alignPriceCount:I

.field private final alignPrices:[I

.field back:I

.field private distPriceCount:I

.field private final distSlotPrices:[[I

.field private final distSlotPricesSize:I

.field private final fullDistPrices:[[I

.field final literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

.field final lz:Lorg/tukaani/xz/lz/LZEncoder;

.field final matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

.field final niceLen:I

.field private final rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

.field readAhead:I

.field final repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

.field private uncompressedSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 19
    const-class v0, Lorg/tukaani/xz/lzma/LZMAEncoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method constructor <init>(Lorg/tukaani/xz/rangecoder/RangeEncoder;Lorg/tukaani/xz/lz/LZEncoder;IIIII)V
    .registers 12
    .param p1, "rc"    # Lorg/tukaani/xz/rangecoder/RangeEncoder;
    .param p2, "lz"    # Lorg/tukaani/xz/lz/LZEncoder;
    .param p3, "lc"    # I
    .param p4, "lp"    # I
    .param p5, "pb"    # I
    .param p6, "dictSize"    # I
    .param p7, "niceLen"    # I

    .prologue
    const/4 v3, 0x4

    const/4 v2, 0x0

    .line 177
    invoke-direct {p0, p5}, Lorg/tukaani/xz/lzma/LZMACoder;-><init>(I)V

    .line 57
    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    .line 58
    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    .line 62
    const/16 v0, 0x80

    filled-new-array {v3, v0}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->fullDistPrices:[[I

    .line 64
    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPrices:[I

    .line 66
    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    .line 67
    const/4 v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 68
    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    .line 178
    iput-object p1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    .line 179
    iput-object p2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    .line 180
    iput p7, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->niceLen:I

    .line 182
    new-instance v0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    invoke-direct {v0, p0, p3, p4}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;-><init>(Lorg/tukaani/xz/lzma/LZMAEncoder;II)V

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    .line 183
    new-instance v0, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-direct {v0, p0, p5, p7}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;-><init>(Lorg/tukaani/xz/lzma/LZMAEncoder;II)V

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    .line 184
    new-instance v0, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-direct {v0, p0, p5, p7}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;-><init>(Lorg/tukaani/xz/lzma/LZMAEncoder;II)V

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    .line 186
    add-int/lit8 v0, p6, -0x1

    invoke-static {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getDistSlot(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPricesSize:I

    .line 187
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPricesSize:I

    filled-new-array {v3, v0}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    .line 189
    invoke-virtual {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->reset()V

    .line 190
    return-void
.end method

.method static synthetic access$100(Lorg/tukaani/xz/lzma/LZMAEncoder;)Lorg/tukaani/xz/rangecoder/RangeEncoder;
    .registers 2
    .param p0, "x0"    # Lorg/tukaani/xz/lzma/LZMAEncoder;

    .prologue
    .line 19
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    return-object v0
.end method

.method private encodeInit()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v5, -0x1

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 262
    sget-boolean v2, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v2, :cond_11

    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    if-eq v2, v5, :cond_11

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 263
    :cond_11
    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v2, v0}, Lorg/tukaani/xz/lz/LZEncoder;->hasEnoughData(I)Z

    move-result v2

    if-nez v2, :cond_1a

    .line 279
    :goto_19
    return v0

    .line 269
    :cond_1a
    invoke-virtual {p0, v1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->skip(I)V

    .line 270
    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isMatch:[[S

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v4}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3, v0, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 271
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->encodeInit()V

    .line 273
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 274
    sget-boolean v0, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_45

    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    if-eq v0, v5, :cond_45

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 276
    :cond_45
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    .line 277
    sget-boolean v0, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_59

    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    if-eq v0, v1, :cond_59

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_59
    move v0, v1

    .line 279
    goto :goto_19
.end method

.method private encodeMatch(III)V
    .registers 14
    .param p1, "dist"    # I
    .param p2, "len"    # I
    .param p3, "posState"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 321
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v4}, Lorg/tukaani/xz/lzma/State;->updateMatch()V

    .line 322
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v4, p2, p3}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->encode(II)V

    .line 324
    invoke-static {p1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getDistSlot(I)I

    move-result v2

    .line 325
    .local v2, "distSlot":I
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlots:[[S

    invoke-static {p2}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getDistState(I)I

    move-result v6

    aget-object v5, v5, v6

    invoke-virtual {v4, v5, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBitTree([SI)V

    .line 327
    const/4 v4, 0x4

    if-lt v2, v4, :cond_3c

    .line 328
    ushr-int/lit8 v4, v2, 0x1

    add-int/lit8 v3, v4, -0x1

    .line 329
    .local v3, "footerBits":I
    and-int/lit8 v4, v2, 0x1

    or-int/lit8 v4, v4, 0x2

    shl-int v0, v4, v3

    .line 330
    .local v0, "base":I
    sub-int v1, p1, v0

    .line 332
    .local v1, "distReduced":I
    const/16 v4, 0xe

    if-ge v2, v4, :cond_60

    .line 333
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSpecial:[[S

    add-int/lit8 v6, v2, -0x4

    aget-object v5, v5, v6

    invoke-virtual {v4, v5, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeReverseBitTree([SI)V

    .line 344
    .end local v0    # "base":I
    .end local v1    # "distReduced":I
    .end local v3    # "footerBits":I
    :cond_3c
    :goto_3c
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    const/4 v5, 0x3

    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v6, v6, v9

    aput v6, v4, v5

    .line 345
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v5, v5, v8

    aput v5, v4, v9

    .line 346
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v5, v5, v7

    aput v5, v4, v8

    .line 347
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aput p1, v4, v7

    .line 349
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    .line 350
    return-void

    .line 337
    .restart local v0    # "base":I
    .restart local v1    # "distReduced":I
    .restart local v3    # "footerBits":I
    :cond_60
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    ushr-int/lit8 v5, v1, 0x4

    add-int/lit8 v6, v3, -0x4

    invoke-virtual {v4, v5, v6}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeDirectBits(II)V

    .line 339
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distAlign:[S

    and-int/lit8 v6, v1, 0xf

    invoke-virtual {v4, v5, v6}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeReverseBitTree([SI)V

    .line 340
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    goto :goto_3c
.end method

.method private encodeRepMatch(III)V
    .registers 13
    .param p1, "rep"    # I
    .param p2, "len"    # I
    .param p3, "posState"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 354
    if-nez p1, :cond_2e

    .line 355
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    invoke-virtual {v3, v4, v5, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 356
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0Long:[[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    aget-object v4, v4, v5

    if-ne p2, v2, :cond_2c

    :goto_21
    invoke-virtual {v3, v4, p3, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 377
    :goto_24
    if-ne p2, v2, :cond_8a

    .line 378
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v1}, Lorg/tukaani/xz/lzma/State;->updateShortRep()V

    .line 383
    :goto_2b
    return-void

    :cond_2c
    move v1, v2

    .line 356
    goto :goto_21

    .line 358
    :cond_2e
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v0, v3, p1

    .line 359
    .local v0, "dist":I
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 361
    if-ne p1, v2, :cond_5b

    .line 362
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep1:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    invoke-virtual {v3, v4, v5, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 373
    :goto_4e
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v4, v4, v1

    aput v4, v3, v2

    .line 374
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aput v0, v3, v1

    goto :goto_24

    .line 364
    :cond_5b
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep1:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 365
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep2:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    add-int/lit8 v6, p1, -0x2

    invoke-virtual {v3, v4, v5, v6}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 367
    if-ne p1, v8, :cond_81

    .line 368
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v4, v4, v7

    aput v4, v3, v8

    .line 370
    :cond_81
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    aget v4, v4, v2

    aput v4, v3, v7

    goto :goto_4e

    .line 380
    .end local v0    # "dist":I
    :cond_8a
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v1, p2, p3}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->encode(II)V

    .line 381
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v1}, Lorg/tukaani/xz/lzma/State;->updateLongRep()V

    goto :goto_2b
.end method

.method private encodeSymbol()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 283
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Lorg/tukaani/xz/lz/LZEncoder;->hasEnoughData(I)Z

    move-result v4

    if-nez v4, :cond_f

    .line 316
    :goto_e
    return v2

    .line 286
    :cond_f
    invoke-virtual {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getNextSymbol()I

    move-result v0

    .line 288
    .local v0, "len":I
    sget-boolean v4, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v4, :cond_21

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    if-gez v4, :cond_21

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 289
    :cond_21
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v4}, Lorg/tukaani/xz/lz/LZEncoder;->getPos()I

    move-result v4

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    sub-int/2addr v4, v5

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->posMask:I

    and-int v1, v4, v5

    .line 291
    .local v1, "posState":I
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_5f

    .line 293
    sget-boolean v4, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v4, :cond_3f

    if-eq v0, v3, :cond_3f

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 294
    :cond_3f
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isMatch:[[S

    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v6}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v6

    aget-object v5, v5, v6

    invoke-virtual {v4, v5, v1, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 295
    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    invoke-virtual {v2}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->encode()V

    .line 313
    :goto_53
    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 314
    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    move v2, v3

    .line 316
    goto :goto_e

    .line 298
    :cond_5f
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isMatch:[[S

    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v6}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v6

    aget-object v5, v5, v6

    invoke-virtual {v4, v5, v1, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 299
    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    const/4 v5, 0x4

    if-ge v4, v5, :cond_a1

    .line 302
    sget-boolean v2, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v2, :cond_8e

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    iget v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    neg-int v4, v4

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    iget v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    aget v5, v5, v6

    invoke-virtual {v2, v4, v5, v0}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(III)I

    move-result v2

    if-eq v2, v0, :cond_8e

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 303
    :cond_8e
    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep:[S

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v5}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 304
    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    invoke-direct {p0, v2, v0, v1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeRepMatch(III)V

    goto :goto_53

    .line 307
    :cond_a1
    sget-boolean v4, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v4, :cond_ba

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    iget v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    neg-int v5, v5

    iget v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v4, v5, v6, v0}, Lorg/tukaani/xz/lz/LZEncoder;->getMatchLen(III)I

    move-result v4

    if-eq v4, v0, :cond_ba

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 308
    :cond_ba
    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep:[S

    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v6}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v6

    invoke-virtual {v4, v5, v6, v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 309
    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->back:I

    add-int/lit8 v2, v2, -0x4

    invoke-direct {p0, v2, v0, v1}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeMatch(III)V

    goto :goto_53
.end method

.method public static getDistSlot(I)I
    .registers 5
    .param p0, "dist"    # I

    .prologue
    .line 124
    const/4 v2, 0x4

    if-gt p0, v2, :cond_6

    if-ltz p0, :cond_6

    .line 153
    .end local p0    # "dist":I
    :goto_5
    return p0

    .line 127
    .restart local p0    # "dist":I
    :cond_6
    move v1, p0

    .line 128
    .local v1, "n":I
    const/16 v0, 0x1f

    .line 130
    .local v0, "i":I
    const/high16 v2, -0x10000

    and-int/2addr v2, v1

    if-nez v2, :cond_12

    .line 131
    shl-int/lit8 v1, v1, 0x10

    .line 132
    const/16 v0, 0xf

    .line 135
    :cond_12
    const/high16 v2, -0x1000000

    and-int/2addr v2, v1

    if-nez v2, :cond_1b

    .line 136
    shl-int/lit8 v1, v1, 0x8

    .line 137
    add-int/lit8 v0, v0, -0x8

    .line 140
    :cond_1b
    const/high16 v2, -0x10000000

    and-int/2addr v2, v1

    if-nez v2, :cond_24

    .line 141
    shl-int/lit8 v1, v1, 0x4

    .line 142
    add-int/lit8 v0, v0, -0x4

    .line 145
    :cond_24
    const/high16 v2, -0x40000000    # -2.0f

    and-int/2addr v2, v1

    if-nez v2, :cond_2d

    .line 146
    shl-int/lit8 v1, v1, 0x2

    .line 147
    add-int/lit8 v0, v0, -0x2

    .line 150
    :cond_2d
    const/high16 v2, -0x80000000

    and-int/2addr v2, v1

    if-nez v2, :cond_34

    .line 151
    add-int/lit8 v0, v0, -0x1

    .line 153
    :cond_34
    shl-int/lit8 v2, v0, 0x1

    add-int/lit8 v3, v0, -0x1

    ushr-int v3, p0, v3

    and-int/lit8 v3, v3, 0x1

    add-int p0, v2, v3

    goto :goto_5
.end method

.method public static getInstance(Lorg/tukaani/xz/rangecoder/RangeEncoder;IIIIIIIIILorg/tukaani/xz/ArrayCache;)Lorg/tukaani/xz/lzma/LZMAEncoder;
    .registers 22
    .param p0, "rc"    # Lorg/tukaani/xz/rangecoder/RangeEncoder;
    .param p1, "lc"    # I
    .param p2, "lp"    # I
    .param p3, "pb"    # I
    .param p4, "mode"    # I
    .param p5, "dictSize"    # I
    .param p6, "extraSizeBefore"    # I
    .param p7, "niceLen"    # I
    .param p8, "mf"    # I
    .param p9, "depthLimit"    # I
    .param p10, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 97
    packed-switch p4, :pswitch_data_36

    .line 111
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 99
    :pswitch_9
    new-instance v0, Lorg/tukaani/xz/lzma/LZMAEncoderFast;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/tukaani/xz/lzma/LZMAEncoderFast;-><init>(Lorg/tukaani/xz/rangecoder/RangeEncoder;IIIIIIIILorg/tukaani/xz/ArrayCache;)V

    .line 105
    :goto_1e
    return-object v0

    :pswitch_1f
    new-instance v0, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;-><init>(Lorg/tukaani/xz/rangecoder/RangeEncoder;IIIIIIIILorg/tukaani/xz/ArrayCache;)V

    goto :goto_1e

    .line 97
    nop

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_9
        :pswitch_1f
    .end packed-switch
.end method

.method public static getMemoryUsage(IIII)I
    .registers 6
    .param p0, "mode"    # I
    .param p1, "dictSize"    # I
    .param p2, "extraSizeBefore"    # I
    .param p3, "mf"    # I

    .prologue
    .line 72
    const/16 v0, 0x50

    .line 74
    .local v0, "m":I
    packed-switch p0, :pswitch_data_18

    .line 86
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    .line 76
    :pswitch_b
    invoke-static {p1, p2, p3}, Lorg/tukaani/xz/lzma/LZMAEncoderFast;->getMemoryUsage(III)I

    move-result v1

    add-int/2addr v0, v1

    .line 89
    :goto_10
    return v0

    .line 81
    :pswitch_11
    invoke-static {p1, p2, p3}, Lorg/tukaani/xz/lzma/LZMAEncoderNormal;->getMemoryUsage(III)I

    move-result v1

    add-int/2addr v0, v1

    .line 83
    goto :goto_10

    .line 74
    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_b
        :pswitch_11
    .end packed-switch
.end method

.method private updateAlignPrices()V
    .registers 5

    .prologue
    const/16 v3, 0x10

    .line 511
    iput v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    .line 513
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    if-ge v0, v3, :cond_14

    .line 514
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPrices:[I

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distAlign:[S

    invoke-static {v2, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getReverseBitTreePrice([SI)I

    move-result v2

    aput v2, v1, v0

    .line 513
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 516
    :cond_14
    return-void
.end method

.method private updateDistPrices()V
    .registers 16

    .prologue
    const/16 v14, 0x80

    const/4 v13, 0x4

    .line 466
    iput v14, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    .line 468
    const/4 v5, 0x0

    .local v5, "distState":I
    :goto_6
    if-ge v5, v13, :cond_4f

    .line 469
    const/4 v4, 0x0

    .local v4, "distSlot":I
    :goto_9
    iget v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPricesSize:I

    if-ge v4, v10, :cond_1e

    .line 470
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    aget-object v10, v10, v5

    iget-object v11, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlots:[[S

    aget-object v11, v11, v5

    .line 471
    invoke-static {v11, v4}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitTreePrice([SI)I

    move-result v11

    aput v11, v10, v4

    .line 469
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 474
    :cond_1e
    const/16 v4, 0xe

    :goto_20
    iget v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPricesSize:I

    if-ge v4, v10, :cond_3a

    .line 476
    ushr-int/lit8 v10, v4, 0x1

    add-int/lit8 v10, v10, -0x1

    add-int/lit8 v1, v10, -0x4

    .line 477
    .local v1, "count":I
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    aget-object v10, v10, v5

    aget v11, v10, v4

    .line 478
    invoke-static {v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getDirectBitsPrice(I)I

    move-result v12

    add-int/2addr v11, v12

    aput v11, v10, v4

    .line 475
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 481
    .end local v1    # "count":I
    :cond_3a
    const/4 v2, 0x0

    .local v2, "dist":I
    :goto_3b
    if-ge v2, v13, :cond_4c

    .line 482
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->fullDistPrices:[[I

    aget-object v10, v10, v5

    iget-object v11, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    aget-object v11, v11, v5

    aget v11, v11, v2

    aput v11, v10, v2

    .line 481
    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    .line 468
    :cond_4c
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 486
    .end local v2    # "dist":I
    .end local v4    # "distSlot":I
    :cond_4f
    const/4 v2, 0x4

    .line 487
    .restart local v2    # "dist":I
    const/4 v4, 0x4

    .restart local v4    # "distSlot":I
    :goto_51
    const/16 v10, 0xe

    if-ge v4, v10, :cond_90

    .line 489
    ushr-int/lit8 v10, v4, 0x1

    add-int/lit8 v6, v10, -0x1

    .line 490
    .local v6, "footerBits":I
    and-int/lit8 v10, v4, 0x1

    or-int/lit8 v10, v10, 0x2

    shl-int v0, v10, v6

    .line 492
    .local v0, "base":I
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSpecial:[[S

    add-int/lit8 v11, v4, -0x4

    aget-object v10, v10, v11

    array-length v8, v10

    .line 493
    .local v8, "limit":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_67
    if-ge v7, v8, :cond_8d

    .line 494
    sub-int v3, v2, v0

    .line 495
    .local v3, "distReduced":I
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSpecial:[[S

    add-int/lit8 v11, v4, -0x4

    aget-object v10, v10, v11

    invoke-static {v10, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getReverseBitTreePrice([SI)I

    move-result v9

    .line 499
    .local v9, "price":I
    const/4 v5, 0x0

    :goto_76
    if-ge v5, v13, :cond_88

    .line 500
    iget-object v10, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->fullDistPrices:[[I

    aget-object v10, v10, v5

    iget-object v11, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    aget-object v11, v11, v5

    aget v11, v11, v4

    add-int/2addr v11, v9

    aput v11, v10, v2

    .line 499
    add-int/lit8 v5, v5, 0x1

    goto :goto_76

    .line 503
    :cond_88
    add-int/lit8 v2, v2, 0x1

    .line 493
    add-int/lit8 v7, v7, 0x1

    goto :goto_67

    .line 488
    .end local v3    # "distReduced":I
    .end local v9    # "price":I
    :cond_8d
    add-int/lit8 v4, v4, 0x1

    goto :goto_51

    .line 507
    .end local v0    # "base":I
    .end local v6    # "footerBits":I
    .end local v7    # "i":I
    .end local v8    # "limit":I
    :cond_90
    sget-boolean v10, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v10, :cond_9c

    if-eq v2, v14, :cond_9c

    new-instance v10, Ljava/lang/AssertionError;

    invoke-direct {v10}, Ljava/lang/AssertionError;-><init>()V

    throw v10

    .line 508
    :cond_9c
    return-void
.end method


# virtual methods
.method public encodeForLZMA1()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 220
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lz/LZEncoder;->isStarted()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeInit()Z

    move-result v0

    if-nez v0, :cond_f

    .line 224
    :cond_e
    return-void

    .line 223
    :cond_f
    :goto_f
    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeSymbol()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_f
.end method

.method public encodeForLZMA2()Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 247
    :try_start_1
    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v2}, Lorg/tukaani/xz/lz/LZEncoder;->isStarted()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeInit()Z

    move-result v2

    if-nez v2, :cond_10

    .line 258
    :goto_f
    return v1

    .line 250
    :cond_10
    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    const v3, 0x1ffeef

    if-gt v2, v3, :cond_30

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    .line 251
    invoke-virtual {v2}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getPendingSize()I

    move-result v2

    const v3, 0xffe6

    if-gt v2, v3, :cond_30

    .line 252
    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeSymbol()Z
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_25} :catch_29

    move-result v2

    if-nez v2, :cond_10

    goto :goto_f

    .line 254
    :catch_29
    move-exception v0

    .line 255
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1}, Ljava/lang/Error;-><init>()V

    throw v1

    .line 258
    .end local v0    # "e":Ljava/io/IOException;
    :cond_30
    const/4 v1, 0x1

    goto :goto_f
.end method

.method public encodeLZMA1EndMarker()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 233
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v1}, Lorg/tukaani/xz/lz/LZEncoder;->getPos()I

    move-result v1

    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    sub-int/2addr v1, v2

    iget v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->posMask:I

    and-int v0, v1, v2

    .line 234
    .local v0, "posState":I
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isMatch:[[S

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v3

    aget-object v2, v2, v3

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 235
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep:[S

    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 236
    const/4 v1, -0x1

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2, v0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->encodeMatch(III)V

    .line 237
    return-void
.end method

.method getAnyMatchPrice(Lorg/tukaani/xz/lzma/State;I)I
    .registers 5
    .param p1, "state"    # Lorg/tukaani/xz/lzma/State;
    .param p2, "posState"    # I

    .prologue
    .line 398
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isMatch:[[S

    invoke-virtual {p1}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v1

    aget-object v0, v0, v1

    aget-short v0, v0, p2

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v0

    return v0
.end method

.method getAnyRepPrice(ILorg/tukaani/xz/lzma/State;)I
    .registers 5
    .param p1, "anyMatchPrice"    # I
    .param p2, "state"    # Lorg/tukaani/xz/lzma/State;

    .prologue
    .line 407
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep:[S

    .line 408
    invoke-virtual {p2}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v1

    aget-short v0, v0, v1

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v0

    add-int/2addr v0, p1

    .line 407
    return v0
.end method

.method public getLZEncoder()Lorg/tukaani/xz/lz/LZEncoder;
    .registers 2

    .prologue
    .line 193
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    return-object v0
.end method

.method getLongRepAndLenPrice(IILorg/tukaani/xz/lzma/State;I)I
    .registers 9
    .param p1, "rep"    # I
    .param p2, "len"    # I
    .param p3, "state"    # Lorg/tukaani/xz/lzma/State;
    .param p4, "posState"    # I

    .prologue
    .line 440
    invoke-virtual {p0, p3, p4}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getAnyMatchPrice(Lorg/tukaani/xz/lzma/State;I)I

    move-result v0

    .line 441
    .local v0, "anyMatchPrice":I
    invoke-virtual {p0, v0, p3}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getAnyRepPrice(ILorg/tukaani/xz/lzma/State;)I

    move-result v1

    .line 442
    .local v1, "anyRepPrice":I
    invoke-virtual {p0, v1, p1, p3, p4}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getLongRepPrice(IILorg/tukaani/xz/lzma/State;I)I

    move-result v2

    .line 443
    .local v2, "longRepPrice":I
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v3, p2, p4}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->getPrice(II)I

    move-result v3

    add-int/2addr v3, v2

    return v3
.end method

.method getLongRepPrice(IILorg/tukaani/xz/lzma/State;I)I
    .registers 10
    .param p1, "anyRepPrice"    # I
    .param p2, "rep"    # I
    .param p3, "state"    # Lorg/tukaani/xz/lzma/State;
    .param p4, "posState"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 419
    move v0, p1

    .line 421
    .local v0, "price":I
    if-nez p2, :cond_22

    .line 422
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0:[S

    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v2

    aget-short v1, v1, v2

    invoke-static {v1, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v1

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0Long:[[S

    .line 424
    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v3

    aget-object v2, v2, v3

    aget-short v2, v2, p4

    .line 423
    invoke-static {v2, v4}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 436
    :goto_21
    return v0

    .line 426
    :cond_22
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0:[S

    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v2

    aget-short v1, v1, v2

    invoke-static {v1, v4}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 428
    if-ne p2, v4, :cond_3f

    .line 429
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep1:[S

    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v2

    aget-short v1, v1, v2

    invoke-static {v1, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_21

    .line 431
    :cond_3f
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep1:[S

    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v2

    aget-short v1, v1, v2

    invoke-static {v1, v4}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v1

    iget-object v2, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep2:[S

    .line 432
    invoke-virtual {p3}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v3

    aget-short v2, v2, v3

    add-int/lit8 v3, p2, -0x2

    invoke-static {v2, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_21
.end method

.method getMatchAndLenPrice(IIII)I
    .registers 11
    .param p1, "normalMatchPrice"    # I
    .param p2, "dist"    # I
    .param p3, "len"    # I
    .param p4, "posState"    # I

    .prologue
    .line 448
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    .line 449
    invoke-virtual {v3, p3, p4}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->getPrice(II)I

    move-result v3

    add-int v2, p1, v3

    .line 450
    .local v2, "price":I
    invoke-static {p3}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getDistState(I)I

    move-result v1

    .line 452
    .local v1, "distState":I
    const/16 v3, 0x80

    if-ge p2, v3, :cond_18

    .line 453
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->fullDistPrices:[[I

    aget-object v3, v3, v1

    aget v3, v3, p2

    add-int/2addr v2, v3

    .line 462
    :goto_17
    return v2

    .line 457
    :cond_18
    invoke-static {p2}, Lorg/tukaani/xz/lzma/LZMAEncoder;->getDistSlot(I)I

    move-result v0

    .line 458
    .local v0, "distSlot":I
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distSlotPrices:[[I

    aget-object v3, v3, v1

    aget v3, v3, v0

    iget-object v4, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPrices:[I

    and-int/lit8 v5, p2, 0xf

    aget v4, v4, v5

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    goto :goto_17
.end method

.method getMatches()Lorg/tukaani/xz/lz/Matches;
    .registers 3

    .prologue
    .line 386
    iget v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 387
    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v1}, Lorg/tukaani/xz/lz/LZEncoder;->getMatches()Lorg/tukaani/xz/lz/Matches;

    move-result-object v0

    .line 388
    .local v0, "matches":Lorg/tukaani/xz/lz/Matches;
    sget-boolean v1, Lorg/tukaani/xz/lzma/LZMAEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_1e

    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v1, v0}, Lorg/tukaani/xz/lz/LZEncoder;->verifyMatches(Lorg/tukaani/xz/lz/Matches;)Z

    move-result v1

    if-nez v1, :cond_1e

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 389
    :cond_1e
    return-object v0
.end method

.method abstract getNextSymbol()I
.end method

.method getNormalMatchPrice(ILorg/tukaani/xz/lzma/State;)I
    .registers 5
    .param p1, "anyMatchPrice"    # I
    .param p2, "state"    # Lorg/tukaani/xz/lzma/State;

    .prologue
    .line 402
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep:[S

    .line 403
    invoke-virtual {p2}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v1

    aget-short v0, v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v0

    add-int/2addr v0, p1

    .line 402
    return v0
.end method

.method getShortRepPrice(ILorg/tukaani/xz/lzma/State;I)I
    .registers 8
    .param p1, "anyRepPrice"    # I
    .param p2, "state"    # Lorg/tukaani/xz/lzma/State;
    .param p3, "posState"    # I

    .prologue
    const/4 v3, 0x0

    .line 412
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0:[S

    .line 413
    invoke-virtual {p2}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v1

    aget-short v0, v0, v1

    invoke-static {v0, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v0

    add-int/2addr v0, p1

    iget-object v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->isRep0Long:[[S

    .line 414
    invoke-virtual {p2}, Lorg/tukaani/xz/lzma/State;->get()I

    move-result v2

    aget-object v1, v1, v2

    aget-short v1, v1, p3

    invoke-static {v1, v3}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 412
    return v0
.end method

.method public getUncompressedSize()I
    .registers 2

    .prologue
    .line 209
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    return v0
.end method

.method public putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V
    .registers 3
    .param p1, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 115
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v0, p1}, Lorg/tukaani/xz/lz/LZEncoder;->putArraysToCache(Lorg/tukaani/xz/ArrayCache;)V

    .line 116
    return-void
.end method

.method public reset()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 197
    invoke-super {p0}, Lorg/tukaani/xz/lzma/LZMACoder;->reset()V

    .line 198
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->literalEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->reset()V

    .line 199
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->reset()V

    .line 200
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->reset()V

    .line 201
    iput v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    .line 202
    iput v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    .line 204
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    iget v1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    .line 205
    const/4 v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 206
    return-void
.end method

.method public resetUncompressedSize()V
    .registers 2

    .prologue
    .line 213
    const/4 v0, 0x0

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->uncompressedSize:I

    .line 214
    return-void
.end method

.method skip(I)V
    .registers 3
    .param p1, "len"    # I

    .prologue
    .line 393
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    .line 394
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    invoke-virtual {v0, p1}, Lorg/tukaani/xz/lz/LZEncoder;->skip(I)V

    .line 395
    return-void
.end method

.method updatePrices()V
    .registers 2

    .prologue
    .line 524
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->distPriceCount:I

    if-gtz v0, :cond_7

    .line 525
    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->updateDistPrices()V

    .line 527
    :cond_7
    iget v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->alignPriceCount:I

    if-gtz v0, :cond_e

    .line 528
    invoke-direct {p0}, Lorg/tukaani/xz/lzma/LZMAEncoder;->updateAlignPrices()V

    .line 530
    :cond_e
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->matchLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->updatePrices()V

    .line 531
    iget-object v0, p0, Lorg/tukaani/xz/lzma/LZMAEncoder;->repLenEncoder:Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/lzma/LZMAEncoder$LengthEncoder;->updatePrices()V

    .line 532
    return-void
.end method
