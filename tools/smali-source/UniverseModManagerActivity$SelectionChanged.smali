.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;
.super Ljava/lang/Object;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.field private final activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final path:Ljava/lang/String;
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;->path:Ljava/lang/String;
    return-void
.end method
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity$SelectionChanged;->path:Ljava/lang/String;
    invoke-virtual {v0, v1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->updateInstalledSelection(Ljava/lang/String;Z)V
    return-void
.end method
