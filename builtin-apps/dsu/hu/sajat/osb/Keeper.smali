.class public Lhu/sajat/osb/Keeper;
.super Landroid/app/Service;
.source "Keeper.java"


# static fields
.field private static final DONE:Ljava/lang/String; = "osb_done"

.field private static final WORK:Ljava/lang/String; = "osb_work"

.field static volatile running:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static build(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/app/Notification;
    .registers 11

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lhu/sajat/osb/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 60
    const/high16 v1, 0xc000000

    invoke-static {p0, v3, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 63
    :try_start_15
    const-class v0, Landroid/app/Notification$Builder;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/Context;

    aput-object v6, v1, v5

    const/4 v5, 0x1

    const-class v6, Ljava/lang/String;

    aput-object v6, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, v5, v0

    const/4 v6, 0x1

    if-eqz p3, :cond_7f

    const-string v0, "osb_done"

    :goto_33
    aput-object v0, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Notification$Builder;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_3b} :catch_82

    .line 67
    :goto_3b
    const-string v1, "DSU V\u00e1lt\u00f3"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 68
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 69
    invoke-virtual {v5, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 70
    if-eqz p3, :cond_89

    const v1, 0x1080082

    :goto_5b
    invoke-virtual {v5, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 71
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 72
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v4

    if-nez p3, :cond_8d

    move v1, v2

    .line 73
    :goto_6a
    invoke-virtual {v4, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 74
    invoke-virtual {v1, p3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 75
    if-nez p3, :cond_7a

    .line 76
    if-ltz p2, :cond_8f

    const/16 v1, 0x64

    invoke-virtual {v0, v1, p2, v3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 79
    :cond_7a
    :goto_7a
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0

    .line 63
    :cond_7f
    :try_start_7f
    const-string v0, "osb_work"
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_81} :catch_82

    goto :goto_33

    .line 64
    :catch_82
    move-exception v0

    .line 65
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_3b

    .line 70
    :cond_89
    const v1, 0x1080081

    goto :goto_5b

    :cond_8d
    move v1, v3

    .line 72
    goto :goto_6a

    .line 77
    :cond_8f
    invoke-virtual {v0, v3, v3, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_7a
.end method

.method private static channel(Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 10

    .prologue
    .line 46
    :try_start_0
    const-string v0, "android.app.NotificationChannel"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 47
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Ljava/lang/CharSequence;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const/4 v3, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 48
    const-class v2, Landroid/app/NotificationManager;

    const-string v3, "createNotificationChannel"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_47} :catch_48

    .line 50
    :goto_47
    return-void

    .line 49
    :catch_48
    move-exception v0

    goto :goto_47
.end method

.method private static channels(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 53
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 54
    const-string v1, "osb_work"

    const-string v2, "Folyamatban"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/Keeper;->channel(Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;I)V

    .line 55
    const-string v1, "osb_done"

    const-string v2, "Elk\u00e9sz\u00fclt"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/Keeper;->channel(Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;I)V

    .line 56
    return-void
.end method

.method static clear(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 39
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    .line 41
    :goto_c
    return-void

    .line 40
    :catch_d
    move-exception v0

    goto :goto_c
.end method

.method static finish(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 109
    invoke-static {p0}, Lhu/sajat/osb/Keeper;->channels(Landroid/content/Context;)V

    .line 110
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x2a

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-static {p0, p1, v2, v3}, Lhu/sajat/osb/Keeper;->build(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 111
    return-void
.end method

.method static start(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 83
    invoke-static {p0}, Lhu/sajat/osb/Keeper;->channels(Landroid/content/Context;)V

    .line 84
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lhu/sajat/osb/Keeper;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "t"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 86
    :try_start_10
    const-class v1, Landroid/content/Context;

    const-string v2, "startForegroundService"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/content/Intent;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_29} :catch_2a

    .line 90
    :goto_29
    return-void

    .line 87
    :catch_2a
    move-exception v1

    .line 88
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_29
.end method

.method static stop(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lhu/sajat/osb/Keeper$1;

    invoke-direct {v1, p0}, Lhu/sajat/osb/Keeper$1;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 101
    return-void
.end method

.method static update(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 6

    .prologue
    .line 104
    sget-boolean v0, Lhu/sajat/osb/Keeper;->running:Z

    if-nez v0, :cond_5

    .line 106
    :goto_4
    return-void

    .line 105
    :cond_5
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x29

    const/4 v2, 0x0

    invoke-static {p0, p1, p2, v2}, Lhu/sajat/osb/Keeper;->build(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_4
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .prologue
    .line 19
    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .registers 2

    .prologue
    .line 31
    const/4 v0, 0x0

    sput-boolean v0, Lhu/sajat/osb/Keeper;->running:Z

    .line 32
    invoke-static {p0}, Lhu/sajat/osb/Keeper;->clear(Landroid/content/Context;)V

    .line 33
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 34
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    .prologue
    const/4 v3, 0x1

    .line 23
    sput-boolean v3, Lhu/sajat/osb/Keeper;->running:Z

    .line 24
    if-eqz p1, :cond_1e

    const-string v0, "t"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 25
    :goto_b
    if-nez v0, :cond_13

    const-string v0, "Dolgozom..."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_13
    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lhu/sajat/osb/Keeper;->build(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/app/Notification;

    move-result-object v0

    const/16 v3, 0x29

    invoke-virtual {p0, v3, v0}, Lhu/sajat/osb/Keeper;->startForeground(ILandroid/app/Notification;)V

    .line 26
    const/4 v0, 0x2

    return v0

    .line 24
    :cond_1e
    const/4 v0, 0x0

    goto :goto_b
.end method
