.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "UniverseModManagerActivity.java"
.field private final target:Landroid/view/View;
.field private final header:Landroid/widget/TextView;
.field private final title:Ljava/lang/String;

.method public constructor <init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->target:Landroid/view/View;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->header:Landroid/widget/TextView;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->title:Ljava/lang/String;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->target:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I
    move-result v1
    if-eqz v1, :hide
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    const-string v2, "▼  "
    goto :label
    :hide
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    const-string v2, "▶  "
    :label
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->header:Landroid/widget/TextView;
    if-eqz v3, :done
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$ToggleClick;->title:Ljava/lang/String;
    if-eqz v4, :done
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method
