.class Lhu/sajat/osb/MainActivity$18;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->buildLang()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 660
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$18;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$18;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 661
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$18;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$18;->val$code:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->setLang(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    return-void
.end method
