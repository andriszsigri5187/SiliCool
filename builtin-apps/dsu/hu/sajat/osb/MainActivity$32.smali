.class Lhu/sajat/osb/MainActivity$32;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->showNoRoot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;)V
    .registers 2

    .prologue
    .line 1221
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$32;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 1223
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$32;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "T\u00f6rl\u00f6d az el\u0151k\u00e9sz\u00edtett k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1b\u00f3l?"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "T\u00f6rl\u00e9s"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$32$1;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$32$1;-><init>(Lhu/sajat/osb/MainActivity$32;)V

    # invokes: Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->access$2200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1230
    return-void
.end method
