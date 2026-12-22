.class Lhu/sajat/osb/Payload$Piece;
.super Ljava/lang/Object;
.source "Payload.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Payload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Piece"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable",
        "<",
        "Lhu/sajat/osb/Payload$Piece;",
        ">;"
    }
.end annotation


# instance fields
.field count:J

.field ext:I

.field op:Lhu/sajat/osb/Payload$Op;

.field start:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lhu/sajat/osb/Payload$1;)V
    .registers 2

    .prologue
    .line 171
    invoke-direct {p0}, Lhu/sajat/osb/Payload$Piece;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lhu/sajat/osb/Payload$Piece;)I
    .registers 6

    .prologue
    .line 172
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Piece;->start:J

    iget-wide v2, p1, Lhu/sajat/osb/Payload$Piece;->start:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_a

    const/4 v0, -0x1

    :goto_9
    return v0

    :cond_a
    iget-wide v0, p0, Lhu/sajat/osb/Payload$Piece;->start:J

    iget-wide v2, p1, Lhu/sajat/osb/Payload$Piece;->start:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_9

    :cond_14
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 3

    .prologue
    .line 171
    check-cast p1, Lhu/sajat/osb/Payload$Piece;

    invoke-virtual {p0, p1}, Lhu/sajat/osb/Payload$Piece;->compareTo(Lhu/sajat/osb/Payload$Piece;)I

    move-result v0

    return v0
.end method
