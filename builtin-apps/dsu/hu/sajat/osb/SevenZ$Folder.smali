.class Lhu/sajat/osb/SevenZ$Folder;
.super Ljava/lang/Object;
.source "SevenZ.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhu/sajat/osb/SevenZ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Folder"
.end annotation


# instance fields
.field bindIn:[I

.field bindOut:[I

.field coders:I

.field id:[J

.field last:I

.field outSize:[J

.field props:[[B

.field unpack:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lhu/sajat/osb/SevenZ$1;)V
    .registers 2

    .prologue
    .line 19
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ$Folder;-><init>()V

    return-void
.end method
