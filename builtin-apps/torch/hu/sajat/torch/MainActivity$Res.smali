.class final Lhu/sajat/torch/MainActivity$Res;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/torch/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Res"
.end annotation


# instance fields
.field final code:I

.field final out:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lhu/sajat/torch/MainActivity$Res;->code:I

    iput-object p2, p0, Lhu/sajat/torch/MainActivity$Res;->out:Ljava/lang/String;

    return-void
.end method
