.class Lhu/sajat/osb/Payload$Stream;
.super Ljava/io/InputStream;
.source "Payload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Payload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Stream"
.end annotation


# instance fields
.field private cacheAt:I

.field private cur:Ljava/io/InputStream;

.field private curOp:Lhu/sajat/osb/Payload$Op;

.field private cursor:J

.field private dry:Z

.field private fromCache:[B

.field private gap:J

.field private left:J

.field private next:I

.field private final pieces:[Lhu/sajat/osb/Payload$Piece;

.field final synthetic this$0:Lhu/sajat/osb/Payload;

.field private final total:J

.field private zero:Z


# direct methods
.method constructor <init>(Lhu/sajat/osb/Payload;Lhu/sajat/osb/Payload$Part;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 196
    iput-object p1, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 197
    iget-wide v0, p2, Lhu/sajat/osb/Payload$Part;->size:J

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->total:J

    .line 198
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 199
    iget-object v0, p2, Lhu/sajat/osb/Payload$Part;->ops:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/Payload$Op;

    move v1, v2

    .line 200
    :goto_22
    iget-object v5, v0, Lhu/sajat/osb/Payload$Op;->start:[J

    array-length v5, v5

    if-ge v1, v5, :cond_15

    .line 201
    new-instance v5, Lhu/sajat/osb/Payload$Piece;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lhu/sajat/osb/Payload$Piece;-><init>(Lhu/sajat/osb/Payload$1;)V

    .line 202
    iget-object v6, v0, Lhu/sajat/osb/Payload$Op;->start:[J

    aget-wide v6, v6, v1

    iput-wide v6, v5, Lhu/sajat/osb/Payload$Piece;->start:J

    .line 203
    iget-object v6, v0, Lhu/sajat/osb/Payload$Op;->count:[J

    aget-wide v6, v6, v1

    iput-wide v6, v5, Lhu/sajat/osb/Payload$Piece;->count:J

    .line 204
    iput-object v0, v5, Lhu/sajat/osb/Payload$Piece;->op:Lhu/sajat/osb/Payload$Op;

    .line 205
    iput v1, v5, Lhu/sajat/osb/Payload$Piece;->ext:I

    .line 206
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 208
    :cond_43
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 209
    new-array v0, v2, [Lhu/sajat/osb/Payload$Piece;

    invoke-interface {v3, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lhu/sajat/osb/Payload$Piece;

    iput-object v0, p0, Lhu/sajat/osb/Payload$Stream;->pieces:[Lhu/sajat/osb/Payload$Piece;

    .line 210
    return-void
.end method

.method private zeros([BIIZ)I
    .registers 9

    .prologue
    .line 284
    add-int v0, p2, p3

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 285
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    .line 286
    if-eqz p4, :cond_15

    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    int-to-long v2, p3

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    .line 288
    :goto_14
    return p3

    .line 287
    :cond_15
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    int-to-long v2, p3

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    goto :goto_14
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
    .line 293
    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 294
    :cond_9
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

    .line 214
    new-array v0, v1, [B

    .line 215
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/Payload$Stream;->read([BII)I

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
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 220
    if-nez p3, :cond_1a

    const/4 v0, 0x0

    .line 279
    :goto_3
    return v0

    .line 224
    :cond_4
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_af

    .line 225
    iget v0, p0, Lhu/sajat/osb/Payload$Stream;->next:I

    iget-object v1, p0, Lhu/sajat/osb/Payload$Stream;->pieces:[Lhu/sajat/osb/Payload$Piece;

    array-length v1, v1

    if-lt v0, v1, :cond_3a

    .line 226
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->total:J

    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    .line 222
    :cond_1a
    :goto_1a
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->total:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_24

    const/4 v0, -0x1

    goto :goto_3

    .line 223
    :cond_24
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_4

    int-to-long v0, p3

    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lhu/sajat/osb/Payload$Stream;->zeros([BIIZ)I

    move-result v0

    goto :goto_3

    .line 229
    :cond_3a
    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->pieces:[Lhu/sajat/osb/Payload$Piece;

    iget v1, p0, Lhu/sajat/osb/Payload$Stream;->next:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/Payload$Stream;->next:I

    aget-object v1, v0, v1

    .line 230
    iget-wide v2, v1, Lhu/sajat/osb/Payload$Piece;->start:J

    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # getter for: Lhu/sajat/osb/Payload;->blockSize:I
    invoke-static {v0}, Lhu/sajat/osb/Payload;->access$100(Lhu/sajat/osb/Payload;)I

    move-result v0

    int-to-long v4, v0

    mul-long/2addr v2, v4

    .line 231
    iget-wide v4, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_60

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt payload (\u00e1tfed\u0151 blokkok)."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_60
    iget-wide v4, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_73

    .line 233
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    sub-long v0, v2, v0

    iput-wide v0, p0, Lhu/sajat/osb/Payload$Stream;->gap:J

    .line 234
    iget v0, p0, Lhu/sajat/osb/Payload$Stream;->next:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lhu/sajat/osb/Payload$Stream;->next:I

    goto :goto_1a

    .line 237
    :cond_73
    iget-wide v2, v1, Lhu/sajat/osb/Payload$Piece;->count:J

    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # getter for: Lhu/sajat/osb/Payload;->blockSize:I
    invoke-static {v0}, Lhu/sajat/osb/Payload;->access$100(Lhu/sajat/osb/Payload;)I

    move-result v0

    int-to-long v4, v0

    mul-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    .line 238
    iget-object v4, v1, Lhu/sajat/osb/Payload$Piece;->op:Lhu/sajat/osb/Payload$Op;

    .line 239
    iget v0, v4, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v2, 0x6

    if-eq v0, v2, :cond_8b

    iget v0, v4, Lhu/sajat/osb/Payload$Op;->type:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_c6

    :cond_8b
    const/4 v0, 0x1

    :goto_8c
    iput-boolean v0, p0, Lhu/sajat/osb/Payload$Stream;->zero:Z

    .line 240
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/Payload$Stream;->dry:Z

    .line 241
    const/4 v0, 0x0

    iput-object v0, p0, Lhu/sajat/osb/Payload$Stream;->fromCache:[B

    .line 242
    iget-boolean v0, p0, Lhu/sajat/osb/Payload$Stream;->zero:Z

    if-nez v0, :cond_af

    .line 243
    iget-object v0, v4, Lhu/sajat/osb/Payload$Op;->start:[J

    array-length v0, v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_c8

    .line 244
    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    if-eqz v0, :cond_a7

    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 245
    :cond_a7
    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # invokes: Lhu/sajat/osb/Payload;->decode(Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;
    invoke-static {v0, v4}, Lhu/sajat/osb/Payload;->access$200(Lhu/sajat/osb/Payload;Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    .line 263
    :cond_af
    :goto_af
    int-to-long v0, p3

    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 264
    iget-boolean v1, p0, Lhu/sajat/osb/Payload$Stream;->zero:Z

    if-nez v1, :cond_bf

    iget-boolean v1, p0, Lhu/sajat/osb/Payload$Stream;->dry:Z

    if-eqz v1, :cond_123

    :cond_bf
    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lhu/sajat/osb/Payload$Stream;->zeros([BIIZ)I

    move-result v0

    goto/16 :goto_3

    .line 239
    :cond_c6
    const/4 v0, 0x0

    goto :goto_8c

    .line 247
    :cond_c8
    iget-object v0, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    if-nez v0, :cond_104

    .line 248
    const-wide/16 v2, 0x0

    .line 249
    iget-object v5, v4, Lhu/sajat/osb/Payload$Op;->count:[J

    array-length v6, v5

    const/4 v0, 0x0

    :goto_d2
    if-ge v0, v6, :cond_e2

    aget-wide v8, v5, v0

    iget-object v7, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # getter for: Lhu/sajat/osb/Payload;->blockSize:I
    invoke-static {v7}, Lhu/sajat/osb/Payload;->access$100(Lhu/sajat/osb/Payload;)I

    move-result v7

    int-to-long v10, v7

    mul-long/2addr v8, v10

    add-long/2addr v2, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_d2

    .line 250
    :cond_e2
    long-to-int v0, v2

    new-array v0, v0, [B

    iput-object v0, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    .line 251
    iget-object v0, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # invokes: Lhu/sajat/osb/Payload;->decode(Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;
    invoke-static {v0, v4}, Lhu/sajat/osb/Payload;->access$200(Lhu/sajat/osb/Payload;Lhu/sajat/osb/Payload$Op;)Ljava/io/InputStream;

    move-result-object v2

    .line 252
    const/4 v0, 0x0

    .line 253
    :goto_ee
    iget-object v3, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    array-length v3, v3

    if-ge v0, v3, :cond_101

    iget-object v3, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    iget-object v5, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    array-length v5, v5

    sub-int/2addr v5, v0

    invoke-virtual {v2, v3, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_101

    add-int/2addr v0, v3

    goto :goto_ee

    .line 254
    :cond_101
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 256
    :cond_104
    const-wide/16 v2, 0x0

    .line 257
    const/4 v0, 0x0

    :goto_107
    iget v5, v1, Lhu/sajat/osb/Payload$Piece;->ext:I

    if-ge v0, v5, :cond_11b

    iget-object v5, v4, Lhu/sajat/osb/Payload$Op;->count:[J

    aget-wide v6, v5, v0

    iget-object v5, p0, Lhu/sajat/osb/Payload$Stream;->this$0:Lhu/sajat/osb/Payload;

    # getter for: Lhu/sajat/osb/Payload;->blockSize:I
    invoke-static {v5}, Lhu/sajat/osb/Payload;->access$100(Lhu/sajat/osb/Payload;)I

    move-result v5

    int-to-long v8, v5

    mul-long/2addr v6, v8

    add-long/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_107

    .line 258
    :cond_11b
    iget-object v0, v4, Lhu/sajat/osb/Payload$Op;->cache:[B

    iput-object v0, p0, Lhu/sajat/osb/Payload$Stream;->fromCache:[B

    .line 259
    long-to-int v0, v2

    iput v0, p0, Lhu/sajat/osb/Payload$Stream;->cacheAt:I

    goto :goto_af

    .line 265
    :cond_123
    iget-object v1, p0, Lhu/sajat/osb/Payload$Stream;->fromCache:[B

    if-eqz v1, :cond_141

    .line 266
    iget-object v1, p0, Lhu/sajat/osb/Payload$Stream;->fromCache:[B

    iget v2, p0, Lhu/sajat/osb/Payload$Stream;->cacheAt:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 267
    iget v1, p0, Lhu/sajat/osb/Payload$Stream;->cacheAt:I

    add-int/2addr v1, v0

    iput v1, p0, Lhu/sajat/osb/Payload$Stream;->cacheAt:I

    .line 268
    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    .line 269
    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    goto/16 :goto_3

    .line 272
    :cond_141
    iget-object v1, p0, Lhu/sajat/osb/Payload$Stream;->cur:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    .line 273
    if-gez v0, :cond_14e

    .line 274
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/osb/Payload$Stream;->dry:Z

    goto/16 :goto_1a

    .line 277
    :cond_14e
    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->cursor:J

    .line 278
    iget-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/Payload$Stream;->left:J

    goto/16 :goto_3
.end method
