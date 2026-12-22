.class Lhu/sajat/osb/SevenZ$Entry;
.super Ljava/lang/Object;
.source "SevenZ.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/SevenZ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field folder:I

.field name:Ljava/lang/String;

.field offset:J

.field size:J


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
