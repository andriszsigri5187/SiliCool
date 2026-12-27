.class Lhu/sajat/hoto/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/hoto/MainActivity;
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
    .line 161
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$9;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .prologue
    const/4 v14, 0x1

    const/4 v13, 0x2

    const/4 v12, 0x0

    .line 163
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$9;->this$0:Lhu/sajat/hoto/MainActivity;

    const/4 v1, 0x0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lhu/sajat/hoto/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_75

    .line 165
    const-string v1, "temperature"

    invoke-virtual {v0, v1, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string v1, "level"

    invoke-virtual {v0, v1, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 166
    const-string v1, "status"

    invoke-virtual {v0, v1, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "plugged"

    invoke-virtual {v0, v2, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 167
    if-ne v1, v13, :cond_81

    const-string v0, "t\u00f6lt"

    move-object v1, v0

    .line 168
    :goto_30
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$9;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v2, "batterymanager"

    invoke-virtual {v0, v2}, Lhu/sajat/hoto/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    .line 169
    invoke-virtual {v0, v13}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v2

    .line 170
    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-eqz v0, :cond_4a

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v0, v2, v6

    if-nez v0, :cond_8b

    :cond_4a
    const-string v0, ""

    .line 171
    :goto_4c
    iget-object v2, p0, Lhu/sajat/hoto/MainActivity$9;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->live:Landroid/widget/TextView;
    invoke-static {v2}, Lhu/sajat/hoto/MainActivity;->access$900(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "Akku: %.1f \u00b0C  \u00b7  %d%%  \u00b7  %s%s"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    int-to-double v8, v4

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v7, v12

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v14

    aput-object v1, v7, v13

    const/4 v1, 0x3

    aput-object v0, v7, v1

    invoke-static {v3, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    :cond_75
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$9;->this$0:Lhu/sajat/hoto/MainActivity;

    # getter for: Lhu/sajat/hoto/MainActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$1000(Lhu/sajat/hoto/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 174
    return-void

    .line 167
    :cond_81
    if-lez v0, :cond_87

    const-string v0, "csatlakoztatva"

    move-object v1, v0

    goto :goto_30

    :cond_87
    const-string v0, "nem t\u00f6lt"

    move-object v1, v0

    goto :goto_30

    .line 170
    :cond_8b
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "\n\u00c1ram: %d mA"

    new-array v7, v14, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8

    const-wide/16 v10, 0x4e20

    cmp-long v8, v8, v10

    if-lez v8, :cond_ad

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v8, 0x3e8

    div-long/2addr v2, v8

    :goto_a2
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v7, v12

    invoke-static {v0, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4c

    :cond_ad
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    goto :goto_a2
.end method
