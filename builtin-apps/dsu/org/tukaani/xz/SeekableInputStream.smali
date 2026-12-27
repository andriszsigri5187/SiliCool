.class public abstract Lorg/tukaani/xz/SeekableInputStream;
.super Ljava/io/InputStream;
.source "SeekableInputStream.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract length()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract position()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seek(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public skip(J)J
    .registers 12
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v6, 0x0

    .line 42
    cmp-long v8, p1, v6

    if-gtz v8, :cond_8

    move-wide v0, p1

    .line 54
    .end local p1    # "n":J
    .local v0, "n":J
    :goto_7
    return-wide v6

    .line 45
    .end local v0    # "n":J
    .restart local p1    # "n":J
    :cond_8
    invoke-virtual {p0}, Lorg/tukaani/xz/SeekableInputStream;->length()J

    move-result-wide v4

    .line 46
    .local v4, "size":J
    invoke-virtual {p0}, Lorg/tukaani/xz/SeekableInputStream;->position()J

    move-result-wide v2

    .line 47
    .local v2, "pos":J
    cmp-long v8, v2, v4

    if-ltz v8, :cond_16

    move-wide v0, p1

    .line 48
    .end local p1    # "n":J
    .restart local v0    # "n":J
    goto :goto_7

    .line 50
    .end local v0    # "n":J
    .restart local p1    # "n":J
    :cond_16
    sub-long v6, v4, v2

    cmp-long v6, v6, p1

    if-gez v6, :cond_1e

    .line 51
    sub-long p1, v4, v2

    .line 53
    :cond_1e
    add-long v6, v2, p1

    invoke-virtual {p0, v6, v7}, Lorg/tukaani/xz/SeekableInputStream;->seek(J)V

    move-wide v0, p1

    .end local p1    # "n":J
    .restart local v0    # "n":J
    move-wide v6, p1

    .line 54
    goto :goto_7
.end method
