.class Lhu/sajat/osb/SevenZ$1;
.super Ljava/io/InputStream;
.source "SevenZ.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/SevenZ;->open(Lhu/sajat/osb/SevenZ$Entry;)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/SevenZ;

.field final synthetic val$in:Ljava/io/InputStream;

.field final synthetic val$left:[J


# direct methods
.method constructor <init>(Lhu/sajat/osb/SevenZ;[JLjava/io/InputStream;)V
    .registers 4

    .prologue
    .line 352
    iput-object p1, p0, Lhu/sajat/osb/SevenZ$1;->this$0:Lhu/sajat/osb/SevenZ;

    iput-object p2, p0, Lhu/sajat/osb/SevenZ$1;->val$left:[J

    iput-object p3, p0, Lhu/sajat/osb/SevenZ$1;->val$in:Ljava/io/InputStream;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 365
    iget-object v0, p0, Lhu/sajat/osb/SevenZ$1;->val$in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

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

    .line 354
    new-array v0, v1, [B

    .line 355
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/SevenZ$1;->read([BII)I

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
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 359
    iget-object v0, p0, Lhu/sajat/osb/SevenZ$1;->val$left:[J

    aget-wide v0, v0, v6

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_d

    const/4 v0, -0x1

    .line 362
    :cond_c
    :goto_c
    return v0

    .line 360
    :cond_d
    iget-object v0, p0, Lhu/sajat/osb/SevenZ$1;->val$in:Ljava/io/InputStream;

    int-to-long v2, p3

    iget-object v1, p0, Lhu/sajat/osb/SevenZ$1;->val$left:[J

    aget-wide v4, v1, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    invoke-virtual {v0, p1, p2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    .line 361
    if-lez v0, :cond_c

    iget-object v1, p0, Lhu/sajat/osb/SevenZ$1;->val$left:[J

    aget-wide v2, v1, v6

    int-to-long v4, v0

    sub-long/2addr v2, v4

    aput-wide v2, v1, v6

    goto :goto_c
.end method
