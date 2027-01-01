.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$GroupClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$GroupClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 2
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :done
    check-cast v0, Ljava/lang/String;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$GroupClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->openGroup(Ljava/lang/String;)V
    :done
    return-void
.end method
