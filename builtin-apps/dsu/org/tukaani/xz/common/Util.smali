.class public Lorg/tukaani/xz/common/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field public static final BACKWARD_SIZE_MAX:J = 0x400000000L

.field public static final BLOCK_HEADER_SIZE_MAX:I = 0x400

.field public static final STREAM_HEADER_SIZE:I = 0xc

.field public static final VLI_MAX:J = 0x7fffffffffffffffL

.field public static final VLI_SIZE_MAX:I = 0x9


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getVLISize(J)I
    .registers 6
    .param p0, "num"    # J

    .prologue
    .line 20
    const/4 v0, 0x0

    .line 22
    .local v0, "size":I
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 23
    const/4 v1, 0x7

    shr-long/2addr p0, v1

    .line 24
    const-wide/16 v2, 0x0

    cmp-long v1, p0, v2

    if-nez v1, :cond_1

    .line 26
    return v0
.end method
