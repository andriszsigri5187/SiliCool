.class Lhu/sajat/osb/MainActivity$CountingInputStream;
.super Ljava/io/FilterInputStream;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CountingInputStream"
.end annotation


# instance fields
.field volatile count:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .registers 4

    .prologue
    .line 2039
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 2038
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J

    .line 2039
    return-void
.end method


# virtual methods
.method public read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 2041
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    .line 2042
    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    iget-wide v2, p0, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J

    .line 2043
    :cond_e
    return v0
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 2046
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v0

    .line 2047
    if-lez v0, :cond_c

    iget-wide v2, p0, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J

    .line 2048
    :cond_c
    return v0
.end method
