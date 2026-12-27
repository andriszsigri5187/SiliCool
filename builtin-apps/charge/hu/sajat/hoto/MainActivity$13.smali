.class Lhu/sajat/hoto/MainActivity$13;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->showReport()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;)V
    .registers 2

    .prologue
    .line 284
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$13;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 287
    const-string v1, "cat /data/adb/modules/thermal_charge_tweak/report.txt 2>&1"

    new-instance v2, Lhu/sajat/hoto/MainActivity$13$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/hoto/MainActivity$13$1;-><init>(Lhu/sajat/hoto/MainActivity$13;Ljava/lang/StringBuilder;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    invoke-static {v1, v2}, Lhu/sajat/hoto/MainActivity;->access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    .line 288
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$13;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v2, "Riport"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_1f

    const-string v0, "M\u00e9g nincs riport. A modul az els\u0151 \u00fajraind\u00edt\u00e1skor k\u00e9sz\u00edt egyet."

    :goto_1b
    # invokes: Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0}, Lhu/sajat/hoto/MainActivity;->access$800(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    return-void

    .line 288
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1b
.end method
