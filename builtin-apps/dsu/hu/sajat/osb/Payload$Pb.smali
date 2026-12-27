.class Lhu/sajat/osb/Payload$Pb;
.super Ljava/lang/Object;
.source "Payload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Payload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Pb"
.end annotation


# instance fields
.field final b:[B

.field final end:I

.field p:I


# direct methods
.method constructor <init>([B)V
    .registers 3

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lhu/sajat/osb/Payload$Pb;->b:[B

    .line 37
    array-length v0, p1

    iput v0, p0, Lhu/sajat/osb/Payload$Pb;->end:I

    .line 38
    return-void
.end method


# virtual methods
.method bytes()[B
    .registers 5

    .prologue
    .line 54
    invoke-virtual {p0}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v0

    long-to-int v0, v0

    .line 55
    iget-object v1, p0, Lhu/sajat/osb/Payload$Pb;->b:[B

    iget v2, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    iget v3, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 56
    iget v2, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    add-int/2addr v0, v2

    iput v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    .line 57
    return-object v1
.end method

.method more()Z
    .registers 3

    .prologue
    .line 40
    iget v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    iget v1, p0, Lhu/sajat/osb/Payload$Pb;->end:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method skip(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 61
    packed-switch p1, :pswitch_data_2c

    .line 66
    :pswitch_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt payload."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :pswitch_f
    invoke-virtual {p0}, Lhu/sajat/osb/Payload$Pb;->varint()J

    .line 68
    :goto_12
    return-void

    .line 63
    :pswitch_13
    iget v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    goto :goto_12

    .line 64
    :pswitch_1a
    iget v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    invoke-virtual {p0}, Lhu/sajat/osb/Payload$Pb;->varint()J

    move-result-wide v2

    long-to-int v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    goto :goto_12

    .line 65
    :pswitch_25
    iget v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    goto :goto_12

    .line 61
    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_f
        :pswitch_13
        :pswitch_1a
        :pswitch_3
        :pswitch_3
        :pswitch_25
    .end packed-switch
.end method

.method varint()J
    .registers 7

    .prologue
    .line 43
    const-wide/16 v2, 0x0

    .line 44
    const/4 v0, 0x0

    .line 46
    :goto_3
    iget-object v1, p0, Lhu/sajat/osb/Payload$Pb;->b:[B

    iget v4, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lhu/sajat/osb/Payload$Pb;->p:I

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    .line 47
    and-int/lit8 v4, v1, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    .line 48
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_19

    return-wide v2

    .line 49
    :cond_19
    add-int/lit8 v0, v0, 0x7

    .line 50
    goto :goto_3
.end method
