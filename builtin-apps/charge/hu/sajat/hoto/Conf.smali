.class final Lhu/sajat/hoto/Conf;
.super Ljava/lang/Object;
.source "Conf.java"


# static fields
.field static final MAX_CEILING:I = 0xafc8

.field static final MAX_OFFSET:I = 0xfa0

.field static final MIN_CEILING:I = 0x9470


# instance fields
.field ceiling:I

.field enabled:Z

.field offset:I


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/hoto/Conf;->enabled:Z

    .line 7
    const/16 v0, 0x7d0

    iput v0, p0, Lhu/sajat/hoto/Conf;->offset:I

    const v0, 0xa7f8

    iput v0, p0, Lhu/sajat/hoto/Conf;->ceiling:I

    return-void
.end method

.method static parse(Ljava/lang/String;)Lhu/sajat/hoto/Conf;
    .registers 10

    .prologue
    const/16 v8, 0x3d

    const/4 v1, 0x0

    .line 10
    new-instance v3, Lhu/sajat/hoto/Conf;

    invoke-direct {v3}, Lhu/sajat/hoto/Conf;-><init>()V

    .line 11
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v1

    :goto_10
    if-ge v2, v5, :cond_7a

    aget-object v0, v4, v2

    .line 12
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 13
    const-string v6, "#"

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_26

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_2a

    .line 11
    :cond_26
    :goto_26
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_10

    .line 14
    :cond_2a
    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 16
    :try_start_44
    const-string v7, "ENABLED"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5c

    const-string v6, "0"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    const/4 v0, 0x1

    :goto_55
    iput-boolean v0, v3, Lhu/sajat/hoto/Conf;->enabled:Z

    goto :goto_26

    .line 19
    :catch_58
    move-exception v0

    goto :goto_26

    :cond_5a
    move v0, v1

    .line 16
    goto :goto_55

    .line 17
    :cond_5c
    const-string v7, "OFFSET"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6b

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v3, Lhu/sajat/hoto/Conf;->offset:I

    goto :goto_26

    .line 18
    :cond_6b
    const-string v7, "MAXV"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v3, Lhu/sajat/hoto/Conf;->ceiling:I
    :try_end_79
    .catch Ljava/lang/NumberFormatException; {:try_start_44 .. :try_end_79} :catch_58

    goto :goto_26

    .line 21
    :cond_7a
    const/16 v0, 0xfa0

    iget v2, v3, Lhu/sajat/hoto/Conf;->offset:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v3, Lhu/sajat/hoto/Conf;->offset:I

    .line 22
    const v0, 0x9470

    const v1, 0xafc8

    iget v2, v3, Lhu/sajat/hoto/Conf;->ceiling:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v3, Lhu/sajat/hoto/Conf;->ceiling:I

    .line 23
    return-object v3
.end method


# virtual methods
.method write()Ljava/lang/String;
    .registers 3

    .prologue
    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "# ENABLED=0 -> semmit nem modosit\nENABLED="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lhu/sajat/hoto/Conf;->enabled:Z

    if-eqz v0, :cond_37

    const/4 v0, 0x1

    :goto_10
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n# Ennyivel emeli a toltes-kuszoboket (millifok: 2000 = 2 C)\nOFFSET="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/hoto/Conf;->offset:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n# Biztonsagi plafon (millifok): ezt a modul nem lepi at\nMAXV="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lhu/sajat/hoto/Conf;->ceiling:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_37
    const/4 v0, 0x0

    goto :goto_10
.end method
