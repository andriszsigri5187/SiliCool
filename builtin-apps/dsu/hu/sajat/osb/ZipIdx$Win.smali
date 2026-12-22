.class Lhu/sajat/osb/ZipIdx$Win;
.super Ljava/io/InputStream;
.source "ZipIdx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/ZipIdx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Win"
.end annotation


# instance fields
.field private final ch:Ljava/nio/channels/SeekableByteChannel;

.field private left:J

.field private pos:J


# direct methods
.method constructor <init>(Ljava/nio/channels/SeekableByteChannel;JJ)V
    .registers 6

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 25
    iput-object p1, p0, Lhu/sajat/osb/ZipIdx$Win;->ch:Ljava/nio/channels/SeekableByteChannel;

    .line 26
    iput-wide p2, p0, Lhu/sajat/osb/ZipIdx$Win;->pos:J

    .line 27
    iput-wide p4, p0, Lhu/sajat/osb/ZipIdx$Win;->left:J

    .line 28
    return-void
.end method


# virtual methods
.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 32
    new-array v0, v1, [B

    .line 33
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/ZipIdx$Win;->read([BII)I

    move-result v1

    if-gez v1, :cond_c

    const/4 v0, -0x1

    :goto_b
    return v0

    :cond_c
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    goto :goto_b
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 38
    iget-wide v0, p0, Lhu/sajat/osb/ZipIdx$Win;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_a

    const/4 v0, -0x1

    .line 47
    :cond_9
    :goto_9
    return v0

    .line 39
    :cond_a
    if-nez p3, :cond_e

    const/4 v0, 0x0

    goto :goto_9

    .line 40
    :cond_e
    int-to-long v0, p3

    iget-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->left:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p1, p2, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 41
    iget-object v1, p0, Lhu/sajat/osb/ZipIdx$Win;->ch:Ljava/nio/channels/SeekableByteChannel;

    iget-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->pos:J

    invoke-interface {v1, v2, v3}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 42
    iget-object v1, p0, Lhu/sajat/osb/ZipIdx$Win;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v1, v0}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 43
    if-lez v0, :cond_9

    .line 44
    iget-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->pos:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->pos:J

    .line 45
    iget-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->left:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/ZipIdx$Win;->left:J

    goto :goto_9
.end method
