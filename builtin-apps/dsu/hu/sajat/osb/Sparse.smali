.class Lhu/sajat/osb/Sparse;
.super Ljava/io/InputStream;
.source "Sparse.java"


# instance fields
.field private final block:J

.field private final chunkHeader:I

.field private chunks:J

.field private final in:Ljava/io/InputStream;

.field private left:J

.field private final pattern:[B

.field private phase:I

.field private type:I


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v6, 0x0

    const/16 v5, 0x1c

    const/16 v4, 0xc

    .line 17
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 14
    const/4 v0, 0x4

    new-array v0, v0, [B

    iput-object v0, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    .line 18
    iput-object p1, p0, Lhu/sajat/osb/Sparse;->in:Ljava/io/InputStream;

    .line 19
    invoke-direct {p0, v5}, Lhu/sajat/osb/Sparse;->take(I)[B

    move-result-object v0

    .line 20
    const/16 v1, 0x8

    invoke-static {v0, v1}, Lhu/sajat/osb/Sparse;->u16([BI)I

    move-result v1

    .line 21
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lhu/sajat/osb/Sparse;->u16([BI)I

    move-result v2

    iput v2, p0, Lhu/sajat/osb/Sparse;->chunkHeader:I

    .line 22
    invoke-static {v0, v4}, Lhu/sajat/osb/Sparse;->u32([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->block:J

    .line 23
    const/16 v2, 0x14

    invoke-static {v0, v2}, Lhu/sajat/osb/Sparse;->u32([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->chunks:J

    .line 24
    if-lt v1, v5, :cond_45

    iget v0, p0, Lhu/sajat/osb/Sparse;->chunkHeader:I

    if-lt v0, v4, :cond_45

    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->block:J

    cmp-long v0, v2, v6

    if-eqz v0, :cond_45

    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->block:J

    const-wide/16 v4, 0x4

    rem-long/2addr v2, v4

    cmp-long v0, v2, v6

    if-eqz v0, :cond_51

    :cond_45
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt sparse k\u00e9p."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_51
    add-int/lit8 v0, v1, -0x1c

    invoke-direct {p0, v0}, Lhu/sajat/osb/Sparse;->take(I)[B

    .line 26
    return-void
.end method

.method private take(I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 29
    new-array v1, p1, [B

    .line 30
    const/4 v0, 0x0

    :goto_3
    if-ge v0, p1, :cond_1d

    .line 31
    iget-object v2, p0, Lhu/sajat/osb/Sparse;->in:Ljava/io/InputStream;

    sub-int v3, p1, v0

    invoke-virtual {v2, v1, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 32
    if-gez v2, :cond_1b

    new-instance v0, Ljava/io/EOFException;

    const-string v1, "A sparse k\u00e9p csonka."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_1b
    add-int/2addr v0, v2

    .line 34
    goto :goto_3

    .line 35
    :cond_1d
    return-object v1
.end method

.method private static u16([BI)I
    .registers 4

    .prologue
    .line 38
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private static u32([BI)J
    .registers 7

    .prologue
    .line 39
    invoke-static {p0, p1}, Lhu/sajat/osb/Sparse;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p1, 0x2

    invoke-static {p0, v2}, Lhu/sajat/osb/Sparse;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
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

    .line 43
    new-array v0, v1, [B

    .line 44
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/Sparse;->read([BII)I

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
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const v9, 0xcac1

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x4

    const/4 v1, 0x0

    .line 49
    :goto_7
    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_75

    .line 50
    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->chunks:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_19

    const/4 v0, -0x1

    .line 79
    :goto_18
    return v0

    .line 51
    :cond_19
    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->chunks:J

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->chunks:J

    .line 52
    iget v0, p0, Lhu/sajat/osb/Sparse;->chunkHeader:I

    invoke-direct {p0, v0}, Lhu/sajat/osb/Sparse;->take(I)[B

    move-result-object v0

    .line 53
    invoke-static {v0, v1}, Lhu/sajat/osb/Sparse;->u16([BI)I

    move-result v2

    iput v2, p0, Lhu/sajat/osb/Sparse;->type:I

    .line 54
    invoke-static {v0, v6}, Lhu/sajat/osb/Sparse;->u32([BI)J

    move-result-wide v2

    iget-wide v4, p0, Lhu/sajat/osb/Sparse;->block:J

    mul-long/2addr v2, v4

    .line 55
    iget v0, p0, Lhu/sajat/osb/Sparse;->type:I

    if-ne v0, v9, :cond_3a

    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    goto :goto_7

    .line 56
    :cond_3a
    iget v0, p0, Lhu/sajat/osb/Sparse;->type:I

    const v4, 0xcac2

    if-ne v0, v4, :cond_4f

    .line 57
    invoke-direct {p0, v6}, Lhu/sajat/osb/Sparse;->take(I)[B

    move-result-object v0

    iget-object v4, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    invoke-static {v0, v1, v4, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 58
    iput v1, p0, Lhu/sajat/osb/Sparse;->phase:I

    .line 59
    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    goto :goto_7

    .line 60
    :cond_4f
    iget v0, p0, Lhu/sajat/osb/Sparse;->type:I

    const v4, 0xcac3

    if-ne v0, v4, :cond_5e

    .line 61
    iget-object v0, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 62
    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    goto :goto_7

    .line 63
    :cond_5e
    iget v0, p0, Lhu/sajat/osb/Sparse;->type:I

    const v2, 0xcac4

    if-ne v0, v2, :cond_69

    invoke-direct {p0, v6}, Lhu/sajat/osb/Sparse;->take(I)[B

    goto :goto_7

    .line 64
    :cond_69
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt sparse k\u00e9p."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_75
    int-to-long v2, p3

    iget-wide v4, p0, Lhu/sajat/osb/Sparse;->left:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    .line 67
    iget v2, p0, Lhu/sajat/osb/Sparse;->type:I

    if-ne v2, v9, :cond_95

    .line 68
    iget-object v1, p0, Lhu/sajat/osb/Sparse;->in:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    .line 69
    if-gez v0, :cond_bd

    new-instance v0, Ljava/io/EOFException;

    const-string v1, "A sparse k\u00e9p csonka."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :cond_95
    iget-object v2, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v2, v2, v1

    iget-object v3, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v3, v3, v7

    if-ne v2, v3, :cond_c5

    iget-object v2, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v2, v2, v7

    iget-object v3, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v3, v3, v8

    if-ne v2, v3, :cond_c5

    iget-object v2, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v2, v2, v8

    iget-object v3, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    const/4 v4, 0x3

    aget-byte v3, v3, v4

    if-ne v2, v3, :cond_c5

    .line 72
    add-int v2, p2, v0

    iget-object v3, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    aget-byte v1, v3, v1

    invoke-static {p1, p2, v2, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 78
    :cond_bd
    iget-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Sparse;->left:J

    goto/16 :goto_18

    .line 73
    :cond_c5
    :goto_c5
    if-ge v1, v0, :cond_bd

    .line 74
    add-int v2, p2, v1

    iget-object v3, p0, Lhu/sajat/osb/Sparse;->pattern:[B

    iget v4, p0, Lhu/sajat/osb/Sparse;->phase:I

    aget-byte v3, v3, v4

    aput-byte v3, p1, v2

    .line 75
    iget v2, p0, Lhu/sajat/osb/Sparse;->phase:I

    add-int/lit8 v2, v2, 0x1

    and-int/lit8 v2, v2, 0x3

    iput v2, p0, Lhu/sajat/osb/Sparse;->phase:I

    .line 73
    add-int/lit8 v1, v1, 0x1

    goto :goto_c5
.end method
