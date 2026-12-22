.class Lhu/sajat/hoto/MainActivity$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/hoto/MainActivity$8;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity$8;)V
    .registers 2

    .prologue
    .line 135
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$8$1;->this$1:Lhu/sajat/hoto/MainActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 137
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$8$1;->this$1:Lhu/sajat/hoto/MainActivity$8;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$8;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "touch /data/adb/modules/thermal_charge_tweak/remove"

    # invokes: Lhu/sajat/hoto/MainActivity;->bg(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lhu/sajat/hoto/MainActivity;->access$500(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$8$1;->this$1:Lhu/sajat/hoto/MainActivity$8;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$8;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->check()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$700(Lhu/sajat/hoto/MainActivity;)V

    .line 139
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$8$1;->this$1:Lhu/sajat/hoto/MainActivity$8;

    iget-object v0, v0, Lhu/sajat/hoto/MainActivity$8;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v1, "Elt\u00e1vol\u00edt\u00e1s"

    const-string v2, "A modul a k\u00f6vetkez\u0151 \u00fajraind\u00edt\u00e1skor t\u00f6rl\u0151dik."

    # invokes: Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lhu/sajat/hoto/MainActivity;->access$800(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    return-void
.end method
