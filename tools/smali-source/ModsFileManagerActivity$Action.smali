.class public final Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
.super Ljava/lang/Object;
.source "ModsFileManagerActivity.java"

.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;

.field final act:Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
.field final arg:I
.field final code:I

.method constructor <init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->act:Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->code:I
    iput p3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->arg:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->act:Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->code:I
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->arg:I
    invoke-virtual {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dispatch(II)V
    return-void
.end method

.method public run()V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->act:Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->code:I
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->arg:I
    invoke-virtual {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dispatch(II)V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->act:Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->code:I
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;->arg:I
    invoke-virtual {v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dispatch(II)V
    return-void
.end method
