.class Lhu/sajat/hoto/MainActivity$10$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/hoto/MainActivity$10;

.field final synthetic val$disabled:Z

.field final synthetic val$read:Lhu/sajat/hoto/Conf;

.field final synthetic val$removing:Z


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity$10;ZZLhu/sajat/hoto/Conf;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 215
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iput-boolean p2, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$removing:Z

    iput-boolean p3, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$disabled:Z

    iput-object p4, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$read:Lhu/sajat/hoto/Conf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    const v1, -0x440dc

    .line 217
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->rootOk:Z
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1200(Lhu/sajat/hoto/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 218
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Nincs root hozz\u00e1f\u00e9r\u00e9s. Az apphoz Magisk (vagy KernelSU) kell, \u00e9s enged\u00e9lyezned kell neki a rootot."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x48e7b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    :goto_28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1500(Lhu/sajat/hoto/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->installed:Z
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1300(Lhu/sajat/hoto/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_ab

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_3c
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 230
    return-void

    .line 220
    :cond_40
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->installed:Z
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1300(Lhu/sajat/hoto/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 221
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "A modul m\u00e9g nincs telep\u00edtve. Nyomd meg a \u201eModul telep\u00edt\u00e9se\u201d gombot, majd ind\u00edtsd \u00fajra a telefont."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_28

    .line 224
    :cond_63
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$removing:Z

    if-eqz v0, :cond_9d

    const-string v0, "A modul a k\u00f6vetkez\u0151 \u00fajraind\u00edt\u00e1skor t\u00f6rl\u0151dik."

    :goto_71
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$removing:Z

    if-nez v0, :cond_84

    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$disabled:Z

    if-eqz v0, :cond_a7

    :cond_84
    move v0, v1

    :goto_85
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 226
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$read:Lhu/sajat/hoto/Conf;

    if-eqz v0, :cond_95

    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$read:Lhu/sajat/hoto/Conf;

    # setter for: Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$102(Lhu/sajat/hoto/MainActivity;Lhu/sajat/hoto/Conf;)Lhu/sajat/hoto/Conf;

    .line 227
    :cond_95
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->this$1:Lhu/sajat/hoto/MainActivity$10;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$10;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->refreshTexts()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$200(Lhu/sajat/hoto/MainActivity;)V

    goto :goto_28

    .line 224
    :cond_9d
    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity$10$2;->val$disabled:Z

    if-eqz v0, :cond_a4

    const-string v0, "A modul telep\u00edtve van, de ki van kapcsolva a Magiskban."

    goto :goto_71

    :cond_a4
    const-string v0, "A modul telep\u00edtve van \u00e9s akt\u00edv."

    goto :goto_71

    .line 225
    :cond_a7
    const v0, -0xcb2c67

    goto :goto_85

    .line 229
    :cond_ab
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_3c
.end method
