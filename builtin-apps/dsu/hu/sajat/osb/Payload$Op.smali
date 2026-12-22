.class Lhu/sajat/osb/Payload$Op;
.super Ljava/lang/Object;
.source "Payload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Payload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Op"
.end annotation


# instance fields
.field cache:[B

.field count:[J

.field len:J

.field off:J

.field src:Z

.field start:[J

.field type:I


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-array v0, v1, [J

    iput-object v0, p0, Lhu/sajat/osb/Payload$Op;->start:[J

    new-array v0, v1, [J

    iput-object v0, p0, Lhu/sajat/osb/Payload$Op;->count:[J

    return-void
.end method
