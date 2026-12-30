.class final Lhu/sajat/osb/Auto$Plan;
.super Ljava/lang/Object;
.source "Auto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/Auto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plan"
.end annotation


# instance fields
.field final gb:I

.field final ok:Z

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ZILjava/lang/String;)V
    .registers 4

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lhu/sajat/osb/Auto$Plan;->ok:Z

    iput p2, p0, Lhu/sajat/osb/Auto$Plan;->gb:I

    iput-object p3, p0, Lhu/sajat/osb/Auto$Plan;->text:Ljava/lang/String;

    return-void
.end method
