.class public final Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenUniverseClick;
.super Ljava/lang/Object;
.source "SRHDModTools.java"
.implements Landroid/view/View$OnClickListener;
.field private final context:Landroid/content/Context;
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenUniverseClick;->context:Landroid/content/Context;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/SRHDModTools$OpenUniverseClick;->context:Landroid/content/Context;
    invoke-static {v0}, Lio/github/pakompom/spacerangershd/tools/SRHDModTools;->openUniverseManager(Landroid/content/Context;)V
    return-void
.end method
