.class public final Lio/github/pakompom/spacerangershd/tools/SRHDModTools;
.super Ljava/lang/Object;
.source "SRHDModTools.java"

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static openManager(Landroid/content/Context;)V
    .locals 2
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static addLauncherButton(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 3
    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v1, "Менеджер модов"
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenClick;
    invoke-direct {v1, p0}, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenClick;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public static openUniverseManager(Landroid/content/Context;)V
    .locals 2
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static addUniverseLauncherButton(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 3
    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v1, "Universe Mod Manager"
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenUniverseClick;
    invoke-direct {v1, p0}, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenUniverseClick;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method
