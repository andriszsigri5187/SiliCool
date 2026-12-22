.class final Lhu/sajat/osb/Bzip2;
.super Ljava/io/InputStream;
.source "Bzip2.java"


# instance fields
.field private bitBuf:I

.field private bitCnt:I

.field private blockMax:I

.field private eof:Z

.field private final in:Ljava/io/InputStream;

.field private last:I

.field private left:I

.field private nblock:I

.field private origPtr:I

.field private repeat:I

.field private repeatCh:I

.field private run:I

.field private tPos:I

.field private tt:[I


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/16 v2, 0x8

    .line 17
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 15
    const/4 v0, -0x1

    iput v0, p0, Lhu/sajat/osb/Bzip2;->last:I

    .line 18
    iput-object p1, p0, Lhu/sajat/osb/Bzip2;->in:Ljava/io/InputStream;

    .line 19
    invoke-direct {p0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_22

    invoke-direct {p0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v0

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_22

    invoke-direct {p0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v0

    const/16 v1, 0x68

    if-eq v0, v1, :cond_2a

    :cond_22
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Hib\u00e1s bzip2 adat."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 20
    :cond_2a
    invoke-direct {p0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x30

    .line 21
    const/4 v1, 0x1

    if-lt v0, v1, :cond_37

    const/16 v1, 0x9

    if-le v0, v1, :cond_3f

    :cond_37
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Hib\u00e1s bzip2 adat."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_3f
    const v1, 0x186a0

    mul-int/2addr v0, v1

    iput v0, p0, Lhu/sajat/osb/Bzip2;->blockMax:I

    .line 23
    iget v0, p0, Lhu/sajat/osb/Bzip2;->blockMax:I

    new-array v0, v0, [I

    iput-object v0, p0, Lhu/sajat/osb/Bzip2;->tt:[I

    .line 24
    return-void
.end method

.method private bits(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 27
    :goto_1
    iget v0, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    if-ge v0, p1, :cond_23

    .line 28
    iget-object v0, p0, Lhu/sajat/osb/Bzip2;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 29
    if-gez v0, :cond_15

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Csonka bzip2 adat."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 30
    :cond_15
    iget v1, p0, Lhu/sajat/osb/Bzip2;->bitBuf:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lhu/sajat/osb/Bzip2;->bitBuf:I

    .line 31
    iget v0, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    goto :goto_1

    .line 33
    :cond_23
    iget v0, p0, Lhu/sajat/osb/Bzip2;->bitBuf:I

    iget v1, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    sub-int/2addr v1, p1

    shr-int/2addr v0, v1

    shl-int v1, v3, p1

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    .line 34
    iget v1, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    sub-int/2addr v1, p1

    iput v1, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    .line 35
    iget v1, p0, Lhu/sajat/osb/Bzip2;->bitBuf:I

    iget v2, p0, Lhu/sajat/osb/Bzip2;->bitCnt:I

    shl-int v2, v3, v2

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    iput v1, p0, Lhu/sajat/osb/Bzip2;->bitBuf:I

    .line 36
    return v0
.end method

.method private block()Z
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 40
    const/16 v2, 0x18

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v2

    const/16 v3, 0x18

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v3

    .line 41
    const v4, 0x177245

    if-ne v2, v4, :cond_21

    const v4, 0x385090

    if-ne v3, v4, :cond_21

    .line 42
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lhu/sajat/osb/Bzip2;->eof:Z

    .line 43
    const/4 v2, 0x0

    .line 183
    :goto_20
    return v2

    .line 45
    :cond_21
    const v4, 0x314159

    if-ne v2, v4, :cond_2b

    const v2, 0x265359

    if-eq v3, v2, :cond_33

    :cond_2b
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 46
    :cond_33
    const/16 v2, 0x10

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    .line 47
    const/16 v2, 0x10

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    .line 48
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v2

    if-eqz v2, :cond_52

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Nem t\u00e1mogatott bzip2 (randomised)."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 49
    :cond_52
    const/16 v2, 0x18

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->origPtr:I

    .line 50
    const/16 v2, 0x10

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v7

    const/4 v5, 0x0

    .line 51
    const/16 v2, 0x100

    new-array v13, v2, [I

    .line 52
    const/4 v2, 0x0

    move v6, v2

    :goto_6d
    const/16 v2, 0x10

    if-ge v6, v2, :cond_9f

    .line 53
    const v2, 0x8000

    shr-int/2addr v2, v6

    and-int/2addr v2, v7

    if-eqz v2, :cond_99

    .line 54
    const/16 v2, 0x10

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v8

    .line 55
    const/4 v2, 0x0

    move v4, v2

    move v3, v5

    :goto_83
    const/16 v2, 0x10

    if-ge v4, v2, :cond_9a

    const v2, 0x8000

    shr-int/2addr v2, v4

    and-int/2addr v2, v8

    if-eqz v2, :cond_3f3

    add-int/lit8 v2, v3, 0x1

    mul-int/lit8 v5, v6, 0x10

    add-int/2addr v5, v4

    aput v5, v13, v3

    :goto_95
    add-int/lit8 v4, v4, 0x1

    move v3, v2

    goto :goto_83

    :cond_99
    move v3, v5

    .line 52
    :cond_9a
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    move v5, v3

    goto :goto_6d

    .line 58
    :cond_9f
    if-nez v5, :cond_a9

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 59
    :cond_a9
    add-int/lit8 v14, v5, 0x2

    .line 60
    const/4 v2, 0x3

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v15

    const/16 v2, 0xf

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v16

    .line 61
    const/4 v2, 0x2

    if-lt v15, v2, :cond_c5

    const/4 v2, 0x6

    if-gt v15, v2, :cond_c5

    const/4 v2, 0x1

    move/from16 v0, v16

    if-ge v0, v2, :cond_cd

    :cond_c5
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 62
    :cond_cd
    move/from16 v0, v16

    new-array v0, v0, [I

    move-object/from16 v17, v0

    .line 63
    const/4 v2, 0x6

    new-array v4, v2, [I

    .line 64
    const/4 v2, 0x0

    :goto_d7
    if-ge v2, v15, :cond_de

    aput v2, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_d7

    .line 65
    :cond_de
    const/4 v2, 0x0

    move v3, v2

    :goto_e0
    move/from16 v0, v16

    if-ge v3, v0, :cond_111

    .line 66
    const/4 v2, 0x0

    .line 67
    :cond_e5
    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_fb

    add-int/lit8 v2, v2, 0x1

    if-lt v2, v15, :cond_e5

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_fb
    aget v6, v4, v2

    .line 69
    :goto_fd
    if-lez v2, :cond_108

    add-int/lit8 v7, v2, -0x1

    aget v7, v4, v7

    aput v7, v4, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_fd

    .line 70
    :cond_108
    const/4 v2, 0x0

    aput v6, v4, v2

    .line 71
    aput v6, v17, v3

    .line 65
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_e0

    .line 73
    :cond_111
    const/16 v2, 0x17

    filled-new-array {v15, v2}, [I

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    const/16 v3, 0x17

    filled-new-array {v15, v3}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    filled-new-array {v15, v14}, [I

    move-result-object v4

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    .line 74
    new-array v0, v15, [I

    move-object/from16 v18, v0

    .line 75
    const/4 v6, 0x0

    move v12, v6

    :goto_13f
    if-ge v12, v15, :cond_213

    .line 76
    new-array v0, v14, [I

    move-object/from16 v19, v0

    .line 77
    const/4 v6, 0x5

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    .line 78
    const/4 v7, 0x0

    move v8, v7

    :goto_14e
    if-ge v8, v14, :cond_17e

    move v7, v6

    .line 80
    :goto_151
    const/4 v6, 0x1

    if-lt v7, v6, :cond_158

    const/16 v6, 0x14

    if-le v7, v6, :cond_160

    :cond_158
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 81
    :cond_160
    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    if-nez v6, :cond_16f

    .line 84
    aput v7, v19, v8

    .line 78
    add-int/lit8 v8, v8, 0x1

    move v6, v7

    goto :goto_14e

    .line 82
    :cond_16f
    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    if-nez v6, :cond_17c

    const/4 v6, 0x1

    :goto_179
    add-int/2addr v6, v7

    move v7, v6

    goto :goto_151

    :cond_17c
    const/4 v6, -0x1

    goto :goto_179

    .line 86
    :cond_17e
    const/16 v7, 0x20

    const/4 v6, 0x0

    .line 87
    const/4 v8, 0x0

    :goto_182
    if-ge v8, v14, :cond_193

    .line 88
    aget v9, v19, v8

    if-le v9, v6, :cond_18a

    aget v6, v19, v8

    .line 89
    :cond_18a
    aget v9, v19, v8

    if-ge v9, v7, :cond_190

    aget v7, v19, v8

    .line 87
    :cond_190
    add-int/lit8 v8, v8, 0x1

    goto :goto_182

    .line 91
    :cond_193
    aput v7, v18, v12

    .line 92
    const/4 v9, 0x0

    move v11, v7

    .line 93
    :goto_197
    if-gt v11, v6, :cond_1af

    const/4 v8, 0x0

    move v10, v8

    :goto_19b
    if-ge v10, v14, :cond_1ab

    aget v8, v19, v10

    if-ne v8, v11, :cond_3f0

    aget-object v20, v4, v12

    add-int/lit8 v8, v9, 0x1

    aput v10, v20, v9

    :goto_1a7
    add-int/lit8 v10, v10, 0x1

    move v9, v8

    goto :goto_19b

    :cond_1ab
    add-int/lit8 v8, v11, 0x1

    move v11, v8

    goto :goto_197

    .line 94
    :cond_1af
    aget-object v10, v3, v12

    aget-object v11, v2, v12

    .line 95
    const/4 v8, 0x0

    :goto_1b4
    if-ge v8, v14, :cond_1c3

    aget v9, v19, v8

    add-int/lit8 v9, v9, 0x1

    aget v20, v10, v9

    add-int/lit8 v20, v20, 0x1

    aput v20, v10, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_1b4

    .line 96
    :cond_1c3
    const/4 v8, 0x1

    :goto_1c4
    const/16 v9, 0x17

    if-ge v8, v9, :cond_1d5

    aget v9, v10, v8

    add-int/lit8 v19, v8, -0x1

    aget v19, v10, v19

    add-int v9, v9, v19

    aput v9, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1c4

    .line 97
    :cond_1d5
    const/4 v9, 0x0

    move v8, v7

    .line 98
    :goto_1d7
    if-gt v8, v6, :cond_1ec

    .line 99
    add-int/lit8 v19, v8, 0x1

    aget v19, v10, v19

    aget v20, v10, v8

    sub-int v19, v19, v20

    add-int v9, v9, v19

    .line 100
    add-int/lit8 v19, v9, -0x1

    aput v19, v11, v8

    .line 101
    shl-int/lit8 v9, v9, 0x1

    .line 98
    add-int/lit8 v8, v8, 0x1

    goto :goto_1d7

    .line 103
    :cond_1ec
    add-int/lit8 v7, v7, 0x1

    :goto_1ee
    if-gt v7, v6, :cond_200

    add-int/lit8 v8, v7, -0x1

    aget v8, v11, v8

    add-int/lit8 v8, v8, 0x1

    shl-int/lit8 v8, v8, 0x1

    aget v9, v10, v7

    sub-int/2addr v8, v9

    aput v8, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1ee

    .line 104
    :cond_200
    add-int/lit8 v6, v6, 0x1

    :goto_202
    const/16 v7, 0x17

    if-ge v6, v7, :cond_20e

    const v7, 0x7fffffff

    aput v7, v11, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_202

    .line 75
    :cond_20e
    add-int/lit8 v6, v12, 0x1

    move v12, v6

    goto/16 :goto_13f

    .line 106
    :cond_213
    add-int/lit8 v15, v5, 0x1

    .line 107
    const/16 v5, 0x100

    new-array v0, v5, [I

    move-object/from16 v19, v0

    .line 108
    const/4 v5, 0x0

    :goto_21c
    const/16 v6, 0x100

    if-ge v5, v6, :cond_225

    aput v5, v19, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_21c

    .line 109
    :cond_225
    const/16 v5, 0x100

    new-array v0, v5, [I

    move-object/from16 v20, v0

    .line 110
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput v5, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    .line 111
    const/4 v8, 0x0

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 115
    :goto_233
    if-nez v6, :cond_3ed

    .line 116
    move/from16 v0, v16

    if-lt v8, v0, :cond_241

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 117
    :cond_241
    add-int/lit8 v7, v8, 0x1

    aget v5, v17, v8

    .line 118
    const/16 v6, 0x32

    .line 120
    :goto_247
    add-int/lit8 v10, v6, -0x1

    .line 121
    aget v8, v18, v5

    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    .line 122
    :goto_251
    aget-object v9, v2, v5

    aget v9, v9, v8

    if-le v6, v9, :cond_270

    .line 123
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x14

    if-le v8, v9, :cond_265

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 124
    :cond_265
    shl-int/lit8 v6, v6, 0x1

    const/4 v9, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v9}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v9

    or-int/2addr v6, v9

    goto :goto_251

    .line 126
    :cond_270
    aget-object v9, v3, v5

    aget v8, v9, v8

    sub-int/2addr v6, v8

    .line 127
    if-ltz v6, :cond_279

    if-lt v6, v14, :cond_281

    :cond_279
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 128
    :cond_281
    aget-object v8, v4, v5

    aget v9, v8, v6

    .line 130
    if-ne v9, v15, :cond_29f

    .line 171
    :cond_287
    move-object/from16 v0, p0

    iget v2, v0, Lhu/sajat/osb/Bzip2;->origPtr:I

    move-object/from16 v0, p0

    iget v3, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    if-lt v2, v3, :cond_37c

    move-object/from16 v0, p0

    iget v2, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    if-lez v2, :cond_37c

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 131
    :cond_29f
    const/4 v6, 0x1

    if-gt v9, v6, :cond_33d

    .line 132
    const/4 v12, -0x1

    const/4 v11, 0x1

    move v6, v10

    move v8, v7

    .line 134
    :goto_2a6
    if-nez v9, :cond_2ba

    move v7, v11

    :goto_2a9
    add-int/2addr v12, v7

    .line 135
    shl-int/lit8 v11, v11, 0x1

    .line 137
    if-nez v6, :cond_3ea

    .line 138
    move/from16 v0, v16

    if-lt v8, v0, :cond_2bd

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 134
    :cond_2ba
    mul-int/lit8 v7, v11, 0x2

    goto :goto_2a9

    .line 139
    :cond_2bd
    add-int/lit8 v7, v8, 0x1

    aget v5, v17, v8

    .line 140
    const/16 v6, 0x32

    .line 142
    :goto_2c3
    add-int/lit8 v10, v6, -0x1

    .line 143
    aget v8, v18, v5

    .line 144
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v6

    .line 145
    :goto_2cd
    aget-object v9, v2, v5

    aget v9, v9, v8

    if-le v6, v9, :cond_2ec

    .line 146
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x14

    if-le v8, v9, :cond_2e1

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 147
    :cond_2e1
    shl-int/lit8 v6, v6, 0x1

    const/4 v9, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v9}, Lhu/sajat/osb/Bzip2;->bits(I)I

    move-result v9

    or-int/2addr v6, v9

    goto :goto_2cd

    .line 149
    :cond_2ec
    aget-object v9, v3, v5

    aget v8, v9, v8

    sub-int/2addr v6, v8

    .line 150
    if-ltz v6, :cond_2f5

    if-lt v6, v14, :cond_2fd

    :cond_2f5
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 151
    :cond_2fd
    aget-object v8, v4, v5

    aget v9, v8, v6

    .line 152
    const/4 v6, 0x1

    if-le v9, v6, :cond_3e6

    .line 154
    add-int/lit8 v6, v12, 0x1

    .line 155
    const/4 v8, 0x0

    aget v8, v19, v8

    aget v11, v13, v8

    .line 156
    move-object/from16 v0, p0

    iget v8, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    add-int/2addr v8, v6

    move-object/from16 v0, p0

    iget v12, v0, Lhu/sajat/osb/Bzip2;->blockMax:I

    if-le v8, v12, :cond_31e

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 157
    :cond_31e
    aget v8, v20, v11

    add-int/2addr v8, v6

    aput v8, v20, v11

    .line 158
    :goto_323
    add-int/lit8 v8, v6, -0x1

    if-lez v6, :cond_33b

    move-object/from16 v0, p0

    iget-object v6, v0, Lhu/sajat/osb/Bzip2;->tt:[I

    move-object/from16 v0, p0

    iget v12, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    add-int/lit8 v21, v12, 0x1

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lhu/sajat/osb/Bzip2;->nblock:I

    aput v11, v6, v12

    move v6, v8

    goto :goto_323

    .line 159
    :cond_33b
    if-eq v9, v15, :cond_287

    :cond_33d
    move v6, v9

    .line 162
    add-int/lit8 v6, v6, -0x1

    .line 163
    aget v8, v19, v6

    .line 164
    const/4 v9, 0x0

    const/4 v11, 0x1

    move-object/from16 v0, v19

    move-object/from16 v1, v19

    invoke-static {v0, v9, v1, v11, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 165
    const/4 v6, 0x0

    aput v8, v19, v6

    .line 166
    aget v6, v13, v8

    .line 167
    move-object/from16 v0, p0

    iget v8, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    move-object/from16 v0, p0

    iget v9, v0, Lhu/sajat/osb/Bzip2;->blockMax:I

    if-lt v8, v9, :cond_362

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 168
    :cond_362
    aget v8, v20, v6

    add-int/lit8 v8, v8, 0x1

    aput v8, v20, v6

    .line 169
    move-object/from16 v0, p0

    iget-object v8, v0, Lhu/sajat/osb/Bzip2;->tt:[I

    move-object/from16 v0, p0

    iget v9, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    add-int/lit8 v11, v9, 0x1

    move-object/from16 v0, p0

    iput v11, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    aput v6, v8, v9

    move v6, v10

    move v8, v7

    .line 170
    goto/16 :goto_233

    .line 172
    :cond_37c
    const/16 v2, 0x101

    new-array v3, v2, [I

    .line 173
    const/4 v2, 0x0

    :goto_381
    const/16 v4, 0x100

    if-ge v2, v4, :cond_391

    add-int/lit8 v4, v2, 0x1

    aget v5, v3, v2

    aget v6, v20, v2

    add-int/2addr v5, v6

    aput v5, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_381

    .line 174
    :cond_391
    const/4 v2, 0x0

    :goto_392
    move-object/from16 v0, p0

    iget v4, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    if-ge v2, v4, :cond_3b4

    .line 175
    move-object/from16 v0, p0

    iget-object v4, v0, Lhu/sajat/osb/Bzip2;->tt:[I

    aget v4, v4, v2

    and-int/lit16 v4, v4, 0xff

    .line 176
    move-object/from16 v0, p0

    iget-object v5, v0, Lhu/sajat/osb/Bzip2;->tt:[I

    aget v6, v3, v4

    add-int/lit8 v7, v6, 0x1

    aput v7, v3, v4

    aget v4, v5, v6

    shl-int/lit8 v7, v2, 0x8

    or-int/2addr v4, v7

    aput v4, v5, v6

    .line 174
    add-int/lit8 v2, v2, 0x1

    goto :goto_392

    .line 178
    :cond_3b4
    move-object/from16 v0, p0

    iget v2, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    if-lez v2, :cond_3e4

    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/Bzip2;->tt:[I

    move-object/from16 v0, p0

    iget v3, v0, Lhu/sajat/osb/Bzip2;->origPtr:I

    aget v2, v2, v3

    shr-int/lit8 v2, v2, 0x8

    :goto_3c6
    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->tPos:I

    .line 179
    move-object/from16 v0, p0

    iget v2, v0, Lhu/sajat/osb/Bzip2;->nblock:I

    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->left:I

    .line 180
    const/4 v2, -0x1

    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->last:I

    .line 181
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->run:I

    .line 182
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lhu/sajat/osb/Bzip2;->repeat:I

    .line 183
    const/4 v2, 0x1

    goto/16 :goto_20

    .line 178
    :cond_3e4
    const/4 v2, 0x0

    goto :goto_3c6

    :cond_3e6
    move v6, v10

    move v8, v7

    goto/16 :goto_2a6

    :cond_3ea
    move v7, v8

    goto/16 :goto_2c3

    :cond_3ed
    move v7, v8

    goto/16 :goto_247

    :cond_3f0
    move v8, v9

    goto/16 :goto_1a7

    :cond_3f3
    move v2, v3

    goto/16 :goto_95
.end method

.method private bwtByte()I
    .registers 3

    .prologue
    .line 187
    iget-object v0, p0, Lhu/sajat/osb/Bzip2;->tt:[I

    iget v1, p0, Lhu/sajat/osb/Bzip2;->tPos:I

    aget v0, v0, v1

    iput v0, p0, Lhu/sajat/osb/Bzip2;->tPos:I

    .line 188
    iget v0, p0, Lhu/sajat/osb/Bzip2;->tPos:I

    and-int/lit16 v0, v0, 0xff

    .line 189
    iget v1, p0, Lhu/sajat/osb/Bzip2;->tPos:I

    shr-int/lit8 v1, v1, 0x8

    iput v1, p0, Lhu/sajat/osb/Bzip2;->tPos:I

    .line 190
    iget v1, p0, Lhu/sajat/osb/Bzip2;->left:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lhu/sajat/osb/Bzip2;->left:I

    .line 191
    return v0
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

    .line 196
    new-array v0, v1, [B

    .line 197
    invoke-virtual {p0, v0, v2, v1}, Lhu/sajat/osb/Bzip2;->read([BII)I

    move-result v1

    .line 198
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
    const/4 v2, 0x0

    const/4 v0, -0x1

    .line 203
    move v1, v2

    .line 204
    :cond_3
    :goto_3
    if-ge v1, p3, :cond_27

    .line 205
    iget v3, p0, Lhu/sajat/osb/Bzip2;->repeat:I

    if-lez v3, :cond_19

    .line 206
    add-int/lit8 v3, v1, 0x1

    add-int/2addr v1, p2

    iget v4, p0, Lhu/sajat/osb/Bzip2;->repeatCh:I

    int-to-byte v4, v4

    aput-byte v4, p1, v1

    .line 207
    iget v1, p0, Lhu/sajat/osb/Bzip2;->repeat:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lhu/sajat/osb/Bzip2;->repeat:I

    move v1, v3

    .line 208
    goto :goto_3

    .line 210
    :cond_19
    iget v3, p0, Lhu/sajat/osb/Bzip2;->left:I

    if-nez v3, :cond_30

    .line 211
    iget-boolean v3, p0, Lhu/sajat/osb/Bzip2;->eof:Z

    if-nez v3, :cond_27

    invoke-direct {p0}, Lhu/sajat/osb/Bzip2;->block()Z

    move-result v3

    if-nez v3, :cond_2c

    .line 229
    :cond_27
    if-nez v1, :cond_5c

    if-lez p3, :cond_5c

    :goto_2b
    return v0

    .line 212
    :cond_2c
    iget v3, p0, Lhu/sajat/osb/Bzip2;->left:I

    if-eqz v3, :cond_3

    .line 214
    :cond_30
    invoke-direct {p0}, Lhu/sajat/osb/Bzip2;->bwtByte()I

    move-result v4

    .line 215
    iget v3, p0, Lhu/sajat/osb/Bzip2;->run:I

    const/4 v5, 0x4

    if-ne v3, v5, :cond_44

    .line 216
    iput v4, p0, Lhu/sajat/osb/Bzip2;->repeat:I

    .line 217
    iget v3, p0, Lhu/sajat/osb/Bzip2;->last:I

    iput v3, p0, Lhu/sajat/osb/Bzip2;->repeatCh:I

    .line 218
    iput v2, p0, Lhu/sajat/osb/Bzip2;->run:I

    .line 219
    iput v0, p0, Lhu/sajat/osb/Bzip2;->last:I

    goto :goto_3

    .line 222
    :cond_44
    iget v3, p0, Lhu/sajat/osb/Bzip2;->last:I

    if-ne v4, v3, :cond_56

    iget v3, p0, Lhu/sajat/osb/Bzip2;->run:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lhu/sajat/osb/Bzip2;->run:I

    .line 227
    :goto_4e
    add-int/lit8 v3, v1, 0x1

    add-int/2addr v1, p2

    int-to-byte v4, v4

    aput-byte v4, p1, v1

    move v1, v3

    .line 228
    goto :goto_3

    .line 224
    :cond_56
    iput v4, p0, Lhu/sajat/osb/Bzip2;->last:I

    .line 225
    const/4 v3, 0x1

    iput v3, p0, Lhu/sajat/osb/Bzip2;->run:I

    goto :goto_4e

    :cond_5c
    move v0, v1

    .line 229
    goto :goto_2b
.end method
