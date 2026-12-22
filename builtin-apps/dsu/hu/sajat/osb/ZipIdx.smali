.class final Lhu/sajat/osb/ZipIdx;
.super Ljava/lang/Object;
.source "ZipIdx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/ZipIdx$E;,
        Lhu/sajat/osb/ZipIdx$Win;
    }
.end annotation


# instance fields
.field private final ch:Ljava/nio/channels/SeekableByteChannel;

.field final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lhu/sajat/osb/ZipIdx$E;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/nio/channels/SeekableByteChannel;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lhu/sajat/osb/ZipIdx;->list:Ljava/util/List;

    .line 63
    iput-object p1, p0, Lhu/sajat/osb/ZipIdx;->ch:Ljava/nio/channels/SeekableByteChannel;

    .line 64
    invoke-interface {p1}, Ljava/nio/channels/SeekableByteChannel;->size()J

    move-result-wide v6

    .line 65
    const-wide/32 v0, 0x11170

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v5, v0

    .line 66
    int-to-long v0, v5

    sub-long v0, v6, v0

    invoke-direct {p0, v0, v1, v5}, Lhu/sajat/osb/ZipIdx;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 67
    const/4 v1, -0x1

    .line 68
    add-int/lit8 v0, v5, -0x16

    :goto_22
    if-ltz v0, :cond_1b6

    .line 69
    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    const v3, 0x6054b50

    if-ne v2, v3, :cond_38

    move v4, v0

    .line 74
    :goto_2e
    if-gez v4, :cond_3b

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez nem zip f\u00e1jl."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_38
    add-int/lit8 v0, v0, -0x1

    goto :goto_22

    .line 75
    :cond_3b
    add-int/lit8 v0, v4, 0xa

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-long v10, v0

    add-int/lit8 v0, v4, 0xc

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v2, v0

    add-int/lit8 v0, v4, 0x10

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v8, 0xffffffffL

    and-long/2addr v0, v8

    .line 76
    const-wide v8, 0xffffffffL

    cmp-long v8, v0, v8

    if-eqz v8, :cond_79

    const-wide v8, 0xffffffffL

    cmp-long v8, v2, v8

    if-eqz v8, :cond_79

    const-wide/32 v8, 0xffff

    cmp-long v8, v10, v8

    if-nez v8, :cond_ad

    .line 77
    :cond_79
    int-to-long v8, v5

    sub-long/2addr v6, v8

    int-to-long v4, v4

    add-long/2addr v4, v6

    const-wide/16 v6, 0x14

    sub-long/2addr v4, v6

    const/16 v6, 0x14

    invoke-direct {p0, v4, v5, v6}, Lhu/sajat/osb/ZipIdx;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 78
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    const v6, 0x7064b50

    if-ne v5, v6, :cond_ad

    .line 79
    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    const/16 v2, 0x38

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/ZipIdx;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 80
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    .line 81
    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v2

    .line 82
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    .line 85
    :cond_ad
    const-wide/32 v4, 0x20000000

    cmp-long v4, v2, v4

    if-lez v4, :cond_bc

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt zip."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_bc
    long-to-int v2, v2

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/ZipIdx;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 87
    const/4 v0, 0x0

    .line 88
    :goto_c2
    add-int/lit8 v1, v0, 0x2e

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    if-gt v1, v2, :cond_1b5

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v2, 0x2014b50

    if-ne v1, v2, :cond_1b5

    .line 89
    new-instance v4, Lhu/sajat/osb/ZipIdx$E;

    invoke-direct {v4}, Lhu/sajat/osb/ZipIdx$E;-><init>()V

    .line 90
    add-int/lit8 v1, v0, 0xa

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    iput v1, v4, Lhu/sajat/osb/ZipIdx$E;->method:I

    .line 91
    add-int/lit8 v1, v0, 0x14

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v6, v1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    iput-wide v6, v4, Lhu/sajat/osb/ZipIdx$E;->csize:J

    .line 92
    add-int/lit8 v1, v0, 0x18

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v6, v1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    iput-wide v6, v4, Lhu/sajat/osb/ZipIdx$E;->size:J

    .line 93
    add-int/lit8 v1, v0, 0x1c

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int v5, v1, v2

    add-int/lit8 v1, v0, 0x1e

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int v6, v1, v2

    add-int/lit8 v1, v0, 0x20

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int v7, v1, v2

    .line 94
    add-int/lit8 v1, v0, 0x2a

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v8, v1

    const-wide v10, 0xffffffffL

    and-long/2addr v8, v10

    iput-wide v8, v4, Lhu/sajat/osb/ZipIdx$E;->local:J

    .line 95
    new-array v2, v5, [B

    .line 96
    const/4 v1, 0x0

    :goto_135
    if-ge v1, v5, :cond_143

    add-int/lit8 v8, v0, 0x2e

    add-int/2addr v8, v1

    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_135

    .line 97
    :cond_143
    new-instance v1, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v1, v2, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v1, v4, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    .line 98
    add-int/lit8 v1, v0, 0x2e

    add-int/2addr v1, v5

    add-int v8, v1, v6

    move v2, v1

    .line 99
    :goto_152
    add-int/lit8 v1, v2, 0x4

    if-gt v1, v8, :cond_1a9

    .line 100
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v9, 0xffff

    and-int/2addr v1, v9

    add-int/lit8 v9, v2, 0x2

    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    const v10, 0xffff

    and-int/2addr v9, v10

    .line 101
    const/4 v10, 0x1

    if-ne v1, v10, :cond_1a4

    .line 102
    add-int/lit8 v1, v2, 0x4

    .line 103
    iget-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->size:J

    const-wide v12, 0xffffffffL

    cmp-long v10, v10, v12

    if-nez v10, :cond_180

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v10

    iput-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->size:J

    add-int/lit8 v1, v1, 0x8

    .line 104
    :cond_180
    iget-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->csize:J

    const-wide v12, 0xffffffffL

    cmp-long v10, v10, v12

    if-nez v10, :cond_193

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v10

    iput-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->csize:J

    add-int/lit8 v1, v1, 0x8

    .line 105
    :cond_193
    iget-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->local:J

    const-wide v12, 0xffffffffL

    cmp-long v10, v10, v12

    if-nez v10, :cond_1a4

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v10

    iput-wide v10, v4, Lhu/sajat/osb/ZipIdx$E;->local:J

    .line 107
    :cond_1a4
    add-int/lit8 v1, v9, 0x4

    add-int/2addr v1, v2

    move v2, v1

    .line 108
    goto :goto_152

    .line 109
    :cond_1a9
    iget-object v1, p0, Lhu/sajat/osb/ZipIdx;->list:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    add-int/lit8 v1, v5, 0x2e

    add-int/2addr v1, v6

    add-int/2addr v1, v7

    add-int/2addr v0, v1

    .line 111
    goto/16 :goto_c2

    .line 112
    :cond_1b5
    return-void

    :cond_1b6
    move v4, v1

    goto/16 :goto_2e
.end method

.method private read(JI)Ljava/nio/ByteBuffer;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 55
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 56
    iget-object v1, p0, Lhu/sajat/osb/ZipIdx;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v1, p1, p2}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 57
    :cond_f
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, p0, Lhu/sajat/osb/ZipIdx;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v1, v0}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    if-gez v1, :cond_f

    new-instance v0, Ljava/io/IOException;

    const-string v1, "A zip f\u00e1jl csonka."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_25
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 59
    return-object v0
.end method


# virtual methods
.method bytes(Lhu/sajat/osb/ZipIdx$E;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 140
    invoke-virtual {p0, p1}, Lhu/sajat/osb/ZipIdx;->stream(Lhu/sajat/osb/ZipIdx$E;)Ljava/io/InputStream;

    move-result-object v0

    .line 141
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 143
    :goto_d
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_18

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 144
    :cond_18
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 145
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method dataStart(Lhu/sajat/osb/ZipIdx$E;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const v6, 0xffff

    .line 121
    iget-wide v0, p1, Lhu/sajat/osb/ZipIdx$E;->local:J

    const/16 v2, 0x1e

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/ZipIdx;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 122
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v2, 0x4034b50

    if-eq v1, v2, :cond_1d

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt zip."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_1d
    iget-wide v2, p1, Lhu/sajat/osb/ZipIdx$E;->local:J

    const-wide/16 v4, 0x1e

    add-long/2addr v2, v4

    const/16 v1, 0x1a

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    and-int/2addr v1, v6

    int-to-long v4, v1

    add-long/2addr v2, v4

    const/16 v1, 0x1c

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    and-int/2addr v0, v6

    int-to-long v0, v0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method find(Ljava/lang/String;)Lhu/sajat/osb/ZipIdx$E;
    .registers 7

    .prologue
    .line 115
    iget-object v0, p0, Lhu/sajat/osb/ZipIdx;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/ZipIdx$E;

    iget-object v2, v0, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, v0, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 116
    :cond_35
    :goto_35
    return-object v0

    :cond_36
    const/4 v0, 0x0

    goto :goto_35
.end method

.method raw(Lhu/sajat/osb/ZipIdx$E;)Ljava/io/InputStream;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 128
    new-instance v0, Lhu/sajat/osb/ZipIdx$Win;

    iget-object v1, p0, Lhu/sajat/osb/ZipIdx;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-virtual {p0, p1}, Lhu/sajat/osb/ZipIdx;->dataStart(Lhu/sajat/osb/ZipIdx$E;)J

    move-result-wide v2

    iget-wide v4, p1, Lhu/sajat/osb/ZipIdx$E;->csize:J

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/ZipIdx$Win;-><init>(Ljava/nio/channels/SeekableByteChannel;JJ)V

    return-object v0
.end method

.method stream(Lhu/sajat/osb/ZipIdx$E;)Ljava/io/InputStream;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/high16 v4, 0x10000

    .line 133
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0, p1}, Lhu/sajat/osb/ZipIdx;->raw(Lhu/sajat/osb/ZipIdx$E;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 134
    iget v1, p1, Lhu/sajat/osb/ZipIdx$E;->method:I

    if-nez v1, :cond_10

    .line 135
    :goto_f
    return-object v0

    :cond_10
    iget v1, p1, Lhu/sajat/osb/ZipIdx$E;->method:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_23

    new-instance v1, Ljava/util/zip/InflaterInputStream;

    new-instance v2, Ljava/util/zip/Inflater;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v1, v0, v2, v4}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    move-object v0, v1

    goto :goto_f

    .line 136
    :cond_23
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez a zip olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
