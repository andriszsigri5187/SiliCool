.class Lhu/sajat/osb/SevenZ$Seg;
.super Ljava/io/InputStream;
.source "SevenZ.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/SevenZ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Seg"
.end annotation


# instance fields
.field private left:J

.field private pos:J

.field final synthetic this$0:Lhu/sajat/osb/SevenZ;


# direct methods
.method constructor <init>(Lhu/sajat/osb/SevenZ;JJ)V
    .registers 6

    .prologue
    .line 373
    iput-object p1, p0, Lhu/sajat/osb/SevenZ$Seg;->this$0:Lhu/sajat/osb/SevenZ;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 374
    iput-wide p2, p0, Lhu/sajat/osb/SevenZ$Seg;->pos:J

    .line 375
    iput-wide p4, p0, Lhu/sajat/osb/SevenZ$Seg;->left:J

    .line 376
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

    .line 379
    new-array v0, v1, [B

    .line 380
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/SevenZ$Seg;->read([BII)I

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
    .line 384
    iget-wide v0, p0, Lhu/sajat/osb/SevenZ$Seg;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_a

    const/4 v0, -0x1

    .line 392
    :cond_9
    :goto_9
    return v0

    .line 385
    :cond_a
    int-to-long v0, p3

    iget-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->left:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p1, p2, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 386
    iget-object v1, p0, Lhu/sajat/osb/SevenZ$Seg;->this$0:Lhu/sajat/osb/SevenZ;

    # getter for: Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;
    invoke-static {v1}, Lhu/sajat/osb/SevenZ;->access$100(Lhu/sajat/osb/SevenZ;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v1

    iget-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->pos:J

    invoke-interface {v1, v2, v3}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 387
    iget-object v1, p0, Lhu/sajat/osb/SevenZ$Seg;->this$0:Lhu/sajat/osb/SevenZ;

    # getter for: Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;
    invoke-static {v1}, Lhu/sajat/osb/SevenZ;->access$100(Lhu/sajat/osb/SevenZ;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 388
    if-lez v0, :cond_9

    .line 389
    iget-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->pos:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->pos:J

    .line 390
    iget-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->left:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/SevenZ$Seg;->left:J

    goto :goto_9
.end method
