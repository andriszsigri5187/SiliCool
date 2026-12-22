.class final Lhu/sajat/osb/Payload;
.super Ljava/lang/Object;
.source "Payload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/Payload$Op;,
        Lhu/sajat/osb/Payload$Pb;,
        Lhu/sajat/osb/Payload$Part;,
        Lhu/sajat/osb/Payload$Stream;,
        Lhu/sajat/osb/Payload$Piece;
    }
.end annotation


# static fields
.field private static final DISCARD:I = 0x7

.field private static final REPLACE:I = 0x0

.field private static final REPLACE_BZ:I = 0x1

.field private static final REPLACE_XZ:I = 0x8

.field private static final ZERO:I = 0x6


# instance fields
.field private blockSize:I

.field private final ch:Ljava/nio/channels/SeekableByteChannel;

.field private final dataStart:J

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lhu/sajat/osb/Payload$Part;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/nio/channels/SeekableByteChannel;J)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v8, 0x18

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/16 v0, 0x1000

    iput v0, p0, Lhu/sajat/osb/Payload;->blockSize:I

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lhu/sajat/osb/Payload;->parts:Ljava/util/List;

    .line 77
    iput-object p1, p0, Lhu/sajat/osb/Payload;->ch:Ljava/nio/channels/SeekableByteChannel;

    .line 78
    const/16 v0, 0x18

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 79
    invoke-interface {p1, p2, p3}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 80
    :cond_1b
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p1, v0}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    if-gez v1, :cond_1b

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Csonka payload."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_2f
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 82
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v2, 0x43724155

    if-eq v1, v2, :cond_48

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez nem payload.bin."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_48
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v2

    const-wide/16 v4, 0x2

    cmp-long v1, v2, v4

    if-eqz v1, :cond_5f

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez a payload verzi\u00f3 nem t\u00e1mogatott."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 84
    :cond_5f
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v2

    .line 85
    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    .line 86
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_7f

    const-wide/32 v4, 0x4000000

    cmp-long v4, v2, v4

    if-lez v4, :cond_8b

    :cond_7f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt payload."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_8b
    long-to-int v4, v2

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 88
    add-long v6, p2, v8

    invoke-interface {p1, v6, v7}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 89
    :cond_95
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v5

    if-eqz v5, :cond_a9

    invoke-interface {p1, v4}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v5

    if-gez v5, :cond_95

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Csonka payload."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    :cond_a9
    add-long v6, p2, v8

    add-long/2addr v2, v6

    add-long/2addr v0, v2

    iput-wide v0, p0, Lhu/sajat/osb/Payload;->dataStart:J

    .line 91
    new-instance v0, Lhu/sajat/osb/Payload$Pb;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lhu/sajat/osb/Payload$Pb;-><init>([B)V

    .line 92
    :goto_b8
    invoke-virtual {v0}, Lhu/sajat/osb/Payload$Pb;->more()Z

    move-result v1

    if-eqz v1, :cond_ed

    .line 93
    invoke-virtual {v0}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v2

    long-to-int v1, v2

    .line 94
    ushr-int/lit8 v2, v1, 0x3

    and-int/lit8 v1, v1, 0x7

    .line 95
    const/4 v3, 0x3

    if-ne v2, v3, :cond_d4

    if-nez v1, :cond_d4

    invoke-virtual {v0}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v2

    long-to-int v1, v2

    iput v1, p0, Lhu/sajat/osb/Payload;->blockSize:I

    goto :goto_b8

    .line 96
    :cond_d4
    const/16 v3, 0xd

    if-ne v2, v3, :cond_e9

    const/4 v2, 0x2

    if-ne v1, v2, :cond_e9

    iget-object v1, p0, Lhu/sajat/osb/Payload;->parts:Ljava/util/List;

    invoke-virtual {v0}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    move-result-object v2

    invoke-direct {p0, v2}, Lhu/sajat/osb/Payload;->part([B)Lhu/sajat/osb/Payload$Part;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    .line 97
    :cond_e9
    invoke-virtual {v0, v1}, Lhu/sajat/osb/Payload$Pb;->skip(I)V

    goto :goto_b8

    .line 99
    :cond_ed
    return-void
.end method

.method static synthetic access$100(Lhu/sajat/osb/Payload;)I
    .registers 2

    .prologue
    .line 13
    iget v0, p0, Lhu/sajat/osb/Payload;->blockSize:I

    return v0
.end method

.method static synthetic access$200(Lhu/sajat/osb/Payload;Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 13
    invoke-direct {p0, p1}, Lhu/sajat/osb/Payload;->decode(Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method private decode(Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 179
    new-instance v6, Ljava/io/BufferedInputStream;

    new-instance v0, Lhu/sajat/osb/ZipIdx$Win;

    iget-object v1, p0, Lhu/sajat/osb/Payload;->ch:Ljava/nio/channels/SeekableByteChannel;

    iget-wide v2, p0, Lhu/sajat/osb/Payload;->dataStart:J

    iget-wide v4, p1, Lhu/sajat/osb/Payload$Op;->off:J

    add-long/2addr v2, v4

    iget-wide v4, p1, Lhu/sajat/osb/Payload$Op;->len:J

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/ZipIdx$Win;-><init>(Ljava/nio/channels/SeekableByteChannel;JJ)V

    const/high16 v1, 0x10000

    invoke-direct {v6, v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 180
    iget v0, p1, Lhu/sajat/osb/Payload$Op;->type:I

    if-nez v0, :cond_1b

    move-object v0, v6

    .line 182
    :goto_1a
    return-object v0

    .line 181
    :cond_1b
    iget v0, p1, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_26

    new-instance v0, Lhu/sajat/osb/Bzip2;

    invoke-direct {v0, v6}, Lhu/sajat/osb/Bzip2;-><init>(Ljava/io/InputStream;)V

    goto :goto_1a

    .line 182
    :cond_26
    new-instance v0, Lorg/tukaani/xz/XZInputStream;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-static {}, Lorg/tukaani/xz/BasicArrayCache;->getInstance()Lorg/tukaani/xz/BasicArrayCache;

    move-result-object v3

    invoke-direct {v0, v6, v1, v2, v3}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;IZLorg/tukaani/xz/ArrayCache;)V

    goto :goto_1a
.end method

.method private op([B)Lhu/sajat/osb/Payload$Op;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 122
    new-instance v4, Lhu/sajat/osb/Payload$Op;

    invoke-direct {v4}, Lhu/sajat/osb/Payload$Op;-><init>()V

    .line 123
    new-instance v5, Lhu/sajat/osb/Payload$Pb;

    invoke-direct {v5, p1}, Lhu/sajat/osb/Payload$Pb;-><init>([B)V

    .line 124
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 125
    :goto_f
    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->more()Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 126
    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    long-to-int v0, v0

    .line 127
    ushr-int/lit8 v1, v0, 0x3

    and-int/lit8 v0, v0, 0x7

    .line 128
    const/4 v2, 0x1

    if-ne v1, v2, :cond_2b

    if-nez v0, :cond_2b

    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, v4, Lhu/sajat/osb/Payload$Op;->type:I

    goto :goto_f

    .line 129
    :cond_2b
    const/4 v2, 0x2

    if-ne v1, v2, :cond_37

    if-nez v0, :cond_37

    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    iput-wide v0, v4, Lhu/sajat/osb/Payload$Op;->off:J

    goto :goto_f

    .line 130
    :cond_37
    const/4 v2, 0x3

    if-ne v1, v2, :cond_43

    if-nez v0, :cond_43

    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    iput-wide v0, v4, Lhu/sajat/osb/Payload$Op;->len:J

    goto :goto_f

    .line 131
    :cond_43
    const/4 v2, 0x4

    if-ne v1, v2, :cond_50

    const/4 v2, 0x2

    if-ne v0, v2, :cond_50

    .line 132
    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, v4, Lhu/sajat/osb/Payload$Op;->src:Z

    goto :goto_f

    .line 134
    :cond_50
    const/4 v2, 0x6

    if-ne v1, v2, :cond_9e

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9e

    .line 135
    new-instance v7, Lhu/sajat/osb/Payload$Pb;

    invoke-virtual {v5}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    move-result-object v0

    invoke-direct {v7, v0}, Lhu/sajat/osb/Payload$Pb;-><init>([B)V

    .line 136
    const-wide/16 v2, 0x0

    const-wide/16 v0, 0x0

    .line 137
    :goto_63
    invoke-virtual {v7}, Lhu/sajat/osb/Payload$Pb;->more()Z

    move-result v8

    if-eqz v8, :cond_90

    .line 138
    invoke-virtual {v7}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v8

    long-to-int v8, v8

    .line 139
    ushr-int/lit8 v9, v8, 0x3

    const/4 v10, 0x1

    if-ne v9, v10, :cond_7c

    and-int/lit8 v9, v8, 0x7

    if-nez v9, :cond_7c

    invoke-virtual {v7}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v2

    goto :goto_63

    .line 140
    :cond_7c
    ushr-int/lit8 v9, v8, 0x3

    const/4 v10, 0x2

    if-ne v9, v10, :cond_8a

    and-int/lit8 v9, v8, 0x7

    if-nez v9, :cond_8a

    invoke-virtual {v7}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    goto :goto_63

    .line 141
    :cond_8a
    and-int/lit8 v8, v8, 0x7

    invoke-virtual {v7, v8}, Lhu/sajat/osb/Payload$Pb;->skip(I)V

    goto :goto_63

    .line 143
    :cond_90
    const/4 v7, 0x2

    new-array v7, v7, [J

    const/4 v8, 0x0

    aput-wide v2, v7, v8

    const/4 v2, 0x1

    aput-wide v0, v7, v2

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f

    .line 144
    :cond_9e
    invoke-virtual {v5, v0}, Lhu/sajat/osb/Payload$Pb;->skip(I)V

    goto/16 :goto_f

    .line 146
    :cond_a3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, v4, Lhu/sajat/osb/Payload$Op;->start:[J

    .line 147
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, v4, Lhu/sajat/osb/Payload$Op;->count:[J

    .line 148
    const/4 v0, 0x0

    move v1, v0

    :goto_b5
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_d9

    .line 149
    iget-object v2, v4, Lhu/sajat/osb/Payload$Op;->start:[J

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v3, 0x0

    aget-wide v8, v0, v3

    aput-wide v8, v2, v1

    .line 150
    iget-object v2, v4, Lhu/sajat/osb/Payload$Op;->count:[J

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v3, 0x1

    aget-wide v8, v0, v3

    aput-wide v8, v2, v1

    .line 148
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_b5

    .line 152
    :cond_d9
    return-object v4
.end method

.method private part([B)Lhu/sajat/osb/Payload$Part;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x2

    .line 102
    new-instance v0, Lhu/sajat/osb/Payload$Part;

    invoke-direct {v0}, Lhu/sajat/osb/Payload$Part;-><init>()V

    .line 103
    new-instance v1, Lhu/sajat/osb/Payload$Pb;

    invoke-direct {v1, p1}, Lhu/sajat/osb/Payload$Pb;-><init>([B)V

    .line 104
    :cond_c
    :goto_c
    invoke-virtual {v1}, Lhu/sajat/osb/Payload$Pb;->more()Z

    move-result v2

    if-eqz v2, :cond_73

    .line 105
    invoke-virtual {v1}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v2

    long-to-int v2, v2

    .line 106
    ushr-int/lit8 v3, v2, 0x3

    and-int/lit8 v2, v2, 0x7

    .line 107
    if-ne v3, v7, :cond_2d

    if-ne v2, v6, :cond_2d

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v2, v0, Lhu/sajat/osb/Payload$Part;->name:Ljava/lang/String;

    goto :goto_c

    .line 108
    :cond_2d
    const/4 v4, 0x7

    if-ne v3, v4, :cond_5b

    if-ne v2, v6, :cond_5b

    .line 109
    new-instance v2, Lhu/sajat/osb/Payload$Pb;

    invoke-virtual {v1}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lhu/sajat/osb/Payload$Pb;-><init>([B)V

    .line 110
    :goto_3b
    invoke-virtual {v2}, Lhu/sajat/osb/Payload$Pb;->more()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 111
    invoke-virtual {v2}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v4

    long-to-int v3, v4

    .line 112
    ushr-int/lit8 v4, v3, 0x3

    if-ne v4, v7, :cond_55

    and-int/lit8 v4, v3, 0x7

    if-nez v4, :cond_55

    invoke-virtual {v2}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v4

    iput-wide v4, v0, Lhu/sajat/osb/Payload$Part;->size:J

    goto :goto_3b

    .line 113
    :cond_55
    and-int/lit8 v3, v3, 0x7

    invoke-virtual {v2, v3}, Lhu/sajat/osb/Payload$Pb;->skip(I)V

    goto :goto_3b

    .line 115
    :cond_5b
    const/16 v4, 0x8

    if-ne v3, v4, :cond_6f

    if-ne v2, v6, :cond_6f

    iget-object v2, v0, Lhu/sajat/osb/Payload$Part;->ops:Ljava/util/List;

    invoke-virtual {v1}, Lhu/sajat/osb/Payload$Pb;->bytes()[B

    move-result-object v3

    invoke-direct {p0, v3}, Lhu/sajat/osb/Payload;->op([B)Lhu/sajat/osb/Payload$Op;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 116
    :cond_6f
    invoke-virtual {v1, v2}, Lhu/sajat/osb/Payload$Pb;->skip(I)V

    goto :goto_c

    .line 118
    :cond_73
    return-object v0
.end method


# virtual methods
.method find(Ljava/lang/String;)Lhu/sajat/osb/Payload$Part;
    .registers 5

    .prologue
    .line 156
    iget-object v0, p0, Lhu/sajat/osb/Payload;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/Payload$Part;

    iget-object v2, v0, Lhu/sajat/osb/Payload$Part;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 157
    :goto_1a
    return-object v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method open(Lhu/sajat/osb/Payload$Part;)Ljava/io/InputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 162
    iget-object v0, p1, Lhu/sajat/osb/Payload$Part;->ops:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/Payload$Op;

    .line 163
    iget-boolean v2, v0, Lhu/sajat/osb/Payload$Op;->src:Z

    if-nez v2, :cond_2f

    iget v2, v0, Lhu/sajat/osb/Payload$Op;->type:I

    if-eqz v2, :cond_6

    iget v2, v0, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_6

    iget v2, v0, Lhu/sajat/osb/Payload$Op;->type:I

    const/16 v3, 0x8

    if-eq v2, v3, :cond_6

    iget v2, v0, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v3, 0x6

    if-eq v2, v3, :cond_6

    iget v2, v0, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v3, 0x7

    if-eq v2, v3, :cond_6

    .line 164
    :cond_2f
    iget v0, v0, Lhu/sajat/osb/Payload$Op;->type:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_41

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez az OTA ZSTD t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit m\u00e9g nem ismerek."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_41
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez nem teljes OTA (k\u00fcl\u00f6nbs\u00e9gi friss\u00edt\u00e9s). Teljes csomag kell."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :cond_4d
    new-instance v0, Lhu/sajat/osb/Payload$Stream;

    invoke-direct {v0, p0, p1}, Lhu/sajat/osb/Payload$Stream;-><init>(Lhu/sajat/osb/Payload;Lhu/sajat/osb/Payload$Part;)V

    return-object v0
.end method
