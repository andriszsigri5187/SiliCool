.class public Lorg/tukaani/xz/index/BlockInfo;
.super Ljava/lang/Object;
.source "BlockInfo.java"


# instance fields
.field public blockNumber:I

.field public compressedOffset:J

.field index:Lorg/tukaani/xz/index/IndexDecoder;

.field public uncompressedOffset:J

.field public uncompressedSize:J

.field public unpaddedSize:J


# direct methods
.method public constructor <init>(Lorg/tukaani/xz/index/IndexDecoder;)V
    .registers 6
    .param p1, "indexOfFirstStream"    # Lorg/tukaani/xz/index/IndexDecoder;

    .prologue
    const-wide/16 v2, -0x1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, -0x1

    iput v0, p0, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    .line 16
    iput-wide v2, p0, Lorg/tukaani/xz/index/BlockInfo;->compressedOffset:J

    .line 17
    iput-wide v2, p0, Lorg/tukaani/xz/index/BlockInfo;->uncompressedOffset:J

    .line 18
    iput-wide v2, p0, Lorg/tukaani/xz/index/BlockInfo;->unpaddedSize:J

    .line 19
    iput-wide v2, p0, Lorg/tukaani/xz/index/BlockInfo;->uncompressedSize:J

    .line 24
    iput-object p1, p0, Lorg/tukaani/xz/index/BlockInfo;->index:Lorg/tukaani/xz/index/IndexDecoder;

    .line 25
    return-void
.end method


# virtual methods
.method public getCheckType()I
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lorg/tukaani/xz/index/BlockInfo;->index:Lorg/tukaani/xz/index/IndexDecoder;

    invoke-virtual {v0}, Lorg/tukaani/xz/index/IndexDecoder;->getStreamFlags()Lorg/tukaani/xz/common/StreamFlags;

    move-result-object v0

    iget v0, v0, Lorg/tukaani/xz/common/StreamFlags;->checkType:I

    return v0
.end method

.method public hasNext()Z
    .registers 3

    .prologue
    .line 32
    iget-object v0, p0, Lorg/tukaani/xz/index/BlockInfo;->index:Lorg/tukaani/xz/index/IndexDecoder;

    iget v1, p0, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lorg/tukaani/xz/index/IndexDecoder;->hasRecord(I)Z

    move-result v0

    return v0
.end method

.method public setNext()V
    .registers 3

    .prologue
    .line 36
    iget-object v0, p0, Lorg/tukaani/xz/index/BlockInfo;->index:Lorg/tukaani/xz/index/IndexDecoder;

    iget v1, p0, Lorg/tukaani/xz/index/BlockInfo;->blockNumber:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p0, v1}, Lorg/tukaani/xz/index/IndexDecoder;->setBlockInfo(Lorg/tukaani/xz/index/BlockInfo;I)V

    .line 37
    return-void
.end method
