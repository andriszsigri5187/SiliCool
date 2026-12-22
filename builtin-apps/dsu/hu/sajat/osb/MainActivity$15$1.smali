.class Lhu/sajat/osb/MainActivity$15$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$15;

.field final synthetic val$idx:I

.field final synthetic val$shown:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$15;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 566
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$15$1;->this$1:Lhu/sajat/osb/MainActivity$15;

    iput p2, p0, Lhu/sajat/osb/MainActivity$15$1;->val$idx:I

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$15$1;->val$shown:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 567
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$15$1;->this$1:Lhu/sajat/osb/MainActivity$15;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$15;->val$outs:[Landroid/widget/TextView;

    iget v1, p0, Lhu/sajat/osb/MainActivity$15$1;->val$idx:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$15$1;->val$shown:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
