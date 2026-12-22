.class Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;
.super Lorg/tukaani/xz/lzma/LZMACoder$LiteralCoder$LiteralSubcoder;
.source "LZMAEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LiteralSubencoder"
.end annotation


# instance fields
.field final synthetic this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;


# direct methods
.method private constructor <init>(Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;)V
    .registers 2

    .prologue
    .line 579
    iput-object p1, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    invoke-direct {p0, p1}, Lorg/tukaani/xz/lzma/LZMACoder$LiteralCoder$LiteralSubcoder;-><init>(Lorg/tukaani/xz/lzma/LZMACoder$LiteralCoder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;Lorg/tukaani/xz/lzma/LZMAEncoder$1;)V
    .registers 3
    .param p1, "x0"    # Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;
    .param p2, "x1"    # Lorg/tukaani/xz/lzma/LZMAEncoder$1;

    .prologue
    .line 579
    invoke-direct {p0, p1}, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;-><init>(Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;)V

    return-void
.end method


# virtual methods
.method encode()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/high16 v9, 0x10000

    .line 581
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    iget-object v7, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v7, v7, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget v7, v7, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    invoke-virtual {v6, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v6

    or-int/lit16 v5, v6, 0x100

    .line 583
    .local v5, "symbol":I
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v6}, Lorg/tukaani/xz/lzma/State;->isLiteral()Z

    move-result v6

    if-eqz v6, :cond_41

    .line 588
    :cond_20
    ushr-int/lit8 v4, v5, 0x8

    .line 589
    .local v4, "subencoderIndex":I
    ushr-int/lit8 v6, v5, 0x7

    and-int/lit8 v0, v6, 0x1

    .line 590
    .local v0, "bit":I
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    # getter for: Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;
    invoke-static {v6}, Lorg/tukaani/xz/lzma/LZMAEncoder;->access$100(Lorg/tukaani/xz/lzma/LZMAEncoder;)Lorg/tukaani/xz/rangecoder/RangeEncoder;

    move-result-object v6

    iget-object v7, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->probs:[S

    invoke-virtual {v6, v7, v4, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 591
    shl-int/lit8 v5, v5, 0x1

    .line 592
    if-lt v5, v9, :cond_20

    .line 612
    :goto_37
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder;->state:Lorg/tukaani/xz/lzma/State;

    invoke-virtual {v6}, Lorg/tukaani/xz/lzma/State;->updateLiteral()V

    .line 613
    return-void

    .line 595
    .end local v0    # "bit":I
    .end local v4    # "subencoderIndex":I
    :cond_41
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder;->lz:Lorg/tukaani/xz/lz/LZEncoder;

    iget-object v7, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v7, v7, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget-object v7, v7, Lorg/tukaani/xz/lzma/LZMAEncoder;->reps:[I

    const/4 v8, 0x0

    aget v7, v7, v8

    add-int/lit8 v7, v7, 0x1

    iget-object v8, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v8, v8, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    iget v8, v8, Lorg/tukaani/xz/lzma/LZMAEncoder;->readAhead:I

    add-int/2addr v7, v8

    invoke-virtual {v6, v7}, Lorg/tukaani/xz/lz/LZEncoder;->getByte(I)I

    move-result v2

    .line 596
    .local v2, "matchByte":I
    const/16 v3, 0x100

    .line 602
    .local v3, "offset":I
    :cond_5f
    shl-int/lit8 v2, v2, 0x1

    .line 603
    and-int v1, v2, v3

    .line 604
    .local v1, "matchBit":I
    add-int v6, v3, v1

    ushr-int/lit8 v7, v5, 0x8

    add-int v4, v6, v7

    .line 605
    .restart local v4    # "subencoderIndex":I
    ushr-int/lit8 v6, v5, 0x7

    and-int/lit8 v0, v6, 0x1

    .line 606
    .restart local v0    # "bit":I
    iget-object v6, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->this$1:Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;

    iget-object v6, v6, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder;->this$0:Lorg/tukaani/xz/lzma/LZMAEncoder;

    # getter for: Lorg/tukaani/xz/lzma/LZMAEncoder;->rc:Lorg/tukaani/xz/rangecoder/RangeEncoder;
    invoke-static {v6}, Lorg/tukaani/xz/lzma/LZMAEncoder;->access$100(Lorg/tukaani/xz/lzma/LZMAEncoder;)Lorg/tukaani/xz/rangecoder/RangeEncoder;

    move-result-object v6

    iget-object v7, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->probs:[S

    invoke-virtual {v6, v7, v4, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->encodeBit([SII)V

    .line 607
    shl-int/lit8 v5, v5, 0x1

    .line 608
    xor-int v6, v2, v5

    xor-int/lit8 v6, v6, -0x1

    and-int/2addr v3, v6

    .line 609
    if-lt v5, v9, :cond_5f

    goto :goto_37
.end method

.method getMatchedPrice(II)I
    .registers 10
    .param p1, "symbol"    # I
    .param p2, "matchByte"    # I

    .prologue
    .line 634
    const/4 v3, 0x0

    .line 635
    .local v3, "price":I
    const/16 v2, 0x100

    .line 640
    .local v2, "offset":I
    or-int/lit16 p1, p1, 0x100

    .line 643
    :cond_5
    shl-int/lit8 p2, p2, 0x1

    .line 644
    and-int v1, p2, v2

    .line 645
    .local v1, "matchBit":I
    add-int v5, v2, v1

    ushr-int/lit8 v6, p1, 0x8

    add-int v4, v5, v6

    .line 646
    .local v4, "subencoderIndex":I
    ushr-int/lit8 v5, p1, 0x7

    and-int/lit8 v0, v5, 0x1

    .line 647
    .local v0, "bit":I
    iget-object v5, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->probs:[S

    aget-short v5, v5, v4

    invoke-static {v5, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v5

    add-int/2addr v3, v5

    .line 649
    shl-int/lit8 p1, p1, 0x1

    .line 650
    xor-int v5, p2, p1

    xor-int/lit8 v5, v5, -0x1

    and-int/2addr v2, v5

    .line 651
    const/high16 v5, 0x10000

    if-lt p1, v5, :cond_5

    .line 653
    return v3
.end method

.method getNormalPrice(I)I
    .registers 6
    .param p1, "symbol"    # I

    .prologue
    .line 616
    const/4 v1, 0x0

    .line 620
    .local v1, "price":I
    or-int/lit16 p1, p1, 0x100

    .line 623
    :cond_3
    ushr-int/lit8 v2, p1, 0x8

    .line 624
    .local v2, "subencoderIndex":I
    ushr-int/lit8 v3, p1, 0x7

    and-int/lit8 v0, v3, 0x1

    .line 625
    .local v0, "bit":I
    iget-object v3, p0, Lorg/tukaani/xz/lzma/LZMAEncoder$LiteralEncoder$LiteralSubencoder;->probs:[S

    aget-short v3, v3, v2

    invoke-static {v3, v0}, Lorg/tukaani/xz/rangecoder/RangeEncoder;->getBitPrice(II)I

    move-result v3

    add-int/2addr v1, v3

    .line 627
    shl-int/lit8 p1, p1, 0x1

    .line 628
    const/high16 v3, 0x10000

    if-lt p1, v3, :cond_3

    .line 630
    return v1
.end method
