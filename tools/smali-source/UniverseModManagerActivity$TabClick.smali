.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "UniverseModManagerActivity.java"
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final index:I

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;->index:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$TabClick;->index:I
    invoke-virtual {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->selectTab(I)V
    return-void
.end method
