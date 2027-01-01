.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "UniverseModManagerActivity.java"
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SafCheckClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->startSafCheck()V
    return-void
.end method
