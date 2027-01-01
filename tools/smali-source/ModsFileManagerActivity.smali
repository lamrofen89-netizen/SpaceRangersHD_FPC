.class public Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;
.super Landroid/app/Activity;
.source "ModsFileManagerActivity.java"

# Two-panel mods manager.
# LEFT  = folder on the phone chosen via SAF (DocumentsContract)
# RIGHT = private game/Mods directory (java.io.File), never allowed to leave Mods.
# All mutating operations run on a worker thread under the GameFiles lock.

.field leftList:Landroid/widget/LinearLayout;
.field rightList:Landroid/widget/LinearLayout;
.field leftPath:Landroid/widget/TextView;
.field rightPath:Landroid/widget/TextView;
.field status:Landroid/widget/TextView;
.field treeUri:Landroid/net/Uri;
.field rightRoot:Ljava/io/File;
.field rightDir:Ljava/io/File;
.field opDestDir:Ljava/io/File;
.field opDestUri:Landroid/net/Uri;
.field opCount:I
.field opTotal:I
.field opFail:I
.field opSkipped:I
.field opLastError:Ljava/lang/String;
.field resultMsg:Ljava/lang/String;
.field busy:Z
.field progressDialog:Landroid/app/ProgressDialog;
.field opCurrentName:Ljava/lang/String;
.field opType:I
.field cancelRequested:Z
.field leftIdStack:Ljava/util/ArrayList;
.field leftNameStack:Ljava/util/ArrayList;
.field curIds:Ljava/util/ArrayList;
.field curNames:Ljava/util/ArrayList;
.field curMimes:Ljava/util/ArrayList;
.field leftChecks:Ljava/util/ArrayList;
.field rightFiles:Ljava/util/ArrayList;
.field rightChecks:Ljava/util/ArrayList;
.field opIds:Ljava/util/ArrayList;
.field opNames:Ljava/util/ArrayList;
.field opMimes:Ljava/util/ArrayList;
.field opFiles:Ljava/util/ArrayList;

# Conflict handling: policy 0 = ask every time, 1 = overwrite all, 4 = auto-rename all (name (N).ext), 3 = skip all.
# askConflict() returns 1 overwrite, 2 rename (ask for a name), 4 rename automatically, 3 skip.
.field conflictPolicy:I
.field conflictChoice:I
.field conflictName:Ljava/lang/String;
.field conflictLatch:Ljava/util/concurrent/CountDownLatch;
.field conflictBox:Landroid/widget/CheckBox;
.field inputInit:Ljava/lang/String;
.field inputError:Ljava/lang/String;
.field inputResult:Ljava/lang/String;
.field inputBox:Landroid/widget/EditText;

.method public constructor <init>()V
    .locals 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curIds:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curNames:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curMimes:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightFiles:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opNames:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    return-void
.end method

# ------------------------------------------------------------------ UI helpers

.method dp(I)I
    .locals 3
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    int-to-float v1, p1
    mul-float/2addr v0, v1
    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 2
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V
    return-object v0
.end method

.method mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    .locals 2
    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    invoke-direct {v1, p0, p2, p3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v0
.end method

.method addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0x0
    const/4 v2, -0x2
    const/high16 v3, 0x3f800000    # 1.0f
    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method addFill(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -0x1
    const/4 v2, 0x0
    const/high16 v3, 0x3f800000    # 1.0f
    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 2
    const/4 v0, 0x1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method fmt(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method confirm(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v2, 0x0
    invoke-direct {v1, p0, p3, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v2, "Да"
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Отмена"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

# ------------------------------------------------------------------ onCreate

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "game"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/File;
    const-string v2, "Mods"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x8
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v1, "МЕНЕДЖЕР МОДОВ"
    const/high16 v2, 0x41900000    # 18.0f
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Отметьте галочками файлы или папки, затем копируйте или удаляйте. Нажатие на папку открывает её."
    const/high16 v2, 0x41400000    # 12.0f
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Выбрать папку телефона"
    const/4 v2, 0x1
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # ---- left (phone) header
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const-string v2, ""
    const/high16 v3, 0x41400000    # 12.0f
    invoke-virtual {p0, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPath:Landroid/widget/TextView;
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V
    const-string v2, "↑ Вверх"
    const/4 v3, 0x4
    const/4 v4, 0x0
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v2, "Удалить"
    const/16 v3, 0x8
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;
    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftList:Landroid/widget/LinearLayout;
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    invoke-virtual {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addFill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    # ---- copy bar
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const-string v2, "↓ Копировать в Mods"
    const/4 v3, 0x6
    const/4 v4, 0x0
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V
    const-string v2, "↑ Копировать на телефон"
    const/4 v3, 0x7
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # ---- right (Mods) header
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const-string v2, ""
    const/high16 v3, 0x41400000    # 12.0f
    invoke-virtual {p0, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightPath:Landroid/widget/TextView;
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V
    const-string v2, "↑ Вверх"
    const/4 v3, 0x5
    const/4 v4, 0x0
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v2, "Удалить"
    const/16 v3, 0x9
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkButton(Ljava/lang/String;II)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;
    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iput-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightList:Landroid/widget/LinearLayout;
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    invoke-virtual {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addFill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setContentView(Landroid/view/View;)V

    # keep the screen out from under the status and navigation bars
    const v1, 0x1020002    # android.R.id.content
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseInsets;
    invoke-direct {v2, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseInsets;-><init>(Landroid/view/View;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->initLeft()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshLeft()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshRight()V
    return-void
.end method

# ------------------------------------------------------------------ event dispatch

.method dispatch(II)V
    .locals 2
    const/4 v0, 0x1
    if-ne p1, v0, :c2
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->openTreePicker()V
    return-void
    :c2
    const/4 v0, 0x2
    if-ne p1, v0, :c3
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->tapLeft(I)V
    return-void
    :c3
    const/4 v0, 0x3
    if-ne p1, v0, :c4
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->tapRight(I)V
    return-void
    :c4
    const/4 v0, 0x4
    if-ne p1, v0, :c5
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->upLeft()V
    return-void
    :c5
    const/4 v0, 0x5
    if-ne p1, v0, :c6
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->upRight()V
    return-void
    :c6
    const/4 v0, 0x6
    if-ne p1, v0, :c7
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->reqImport()V
    return-void
    :c7
    const/4 v0, 0x7
    if-ne p1, v0, :c8
    const/4 v1, 0x2
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->startOp(I)V
    return-void
    :c8
    const/16 v0, 0x8
    if-ne p1, v0, :c9
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->reqDeleteLeft()V
    return-void
    :c9
    const/16 v0, 0x9
    if-ne p1, v0, :c16
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->reqDeleteRight()V
    return-void
    :c16
    const/16 v0, 0x10
    if-ne p1, v0, :c18
    const/4 v1, 0x1
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->startOp(I)V
    return-void
    :c18
    const/16 v0, 0x12
    if-ne p1, v0, :c19
    const/4 v1, 0x3
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->startOp(I)V
    return-void
    :c19
    const/16 v0, 0x13
    if-ne p1, v0, :c20
    const/4 v1, 0x4
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->startOp(I)V
    return-void
    :c20
    const/16 v0, 0x14
    if-ne p1, v0, :c21
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFinished()V
    return-void
    :c21
    const/16 v0, 0x15
    if-ne p1, v0, :c22
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runWorker(I)V
    return-void
    :c22
    const/16 v0, 0x16
    if-ne p1, v0, :c23
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->updateProgress()V
    return-void
    :c23
    const/16 v0, 0x17
    if-ne p1, v0, :c24
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->requestCancel()V
    return-void
    :c24
    const/16 v0, 0x18
    if-ne p1, v0, :c25
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->onConflictChoice(I)V
    return-void
    :c25
    const/16 v0, 0x19
    if-ne p1, v0, :c26
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->showConflict()V
    return-void
    :c26
    const/16 v0, 0x1a
    if-ne p1, v0, :c27
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->showNameInput()V
    return-void
    :c27
    const/16 v0, 0x1b
    if-ne p1, v0, :end
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->onNameResult(I)V
    :end
    return-void
.end method

# ------------------------------------------------------------------ rows

.method addRow(ZILjava/lang/String;Z)V
    .locals 8
    # p1=left p2=idx p3=name p4=isDir
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    new-instance v1, Landroid/widget/CheckBox;
    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    if-eqz p1, :checks_right
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    goto :checks_got
    :checks_right
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    :checks_got
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p4, :plain_name
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "📁 "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :have_text
    :plain_name
    move-object v2, p3
    :have_text
    const/high16 v3, 0x41800000    # 16.0f
    invoke-virtual {p0, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->mkText(Ljava/lang/String;F)Landroid/widget/TextView;
    move-result-object v2

    const/4 v3, 0x6
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v3
    const/16 v4, 0xa
    invoke-virtual {p0, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v4
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v3, 0x2
    if-nez p1, :code_ready
    const/4 v3, 0x3
    :code_ready
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    invoke-direct {v4, p0, v3, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {p0, v0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addWeighted(Landroid/widget/LinearLayout;Landroid/view/View;)V

    if-eqz p1, :list_right
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftList:Landroid/widget/LinearLayout;
    goto :list_got
    :list_right
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightList:Landroid/widget/LinearLayout;
    :list_got
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

# ------------------------------------------------------------------ SAF (left panel)

.method getSavedSource()Ljava/lang/String;
    .locals 3
    const-string v0, "mods_manager"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "source_uri"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method initLeft()V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getSavedSource()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :have_saved
    return-void
    :have_saved
    :try_start_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-static {v1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :bad_saved
    return-void
    :bad_saved
    move-exception v1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    return-void
.end method

.method currentLeftDocId()Ljava/lang/String;
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -0x1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0
.end method

.method leftPathText()Ljava/lang/String;
    .locals 5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "📱 "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    if-eqz v3, :no_sep
    const-string v4, "/"
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_sep
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# Fills ids/names/mimes with the children of docId. Returns false if the provider gave no cursor.
.method readChildren(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 10
    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V
    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V
    invoke-virtual {p4}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    if-nez v0, :have_tree
    const/4 v0, 0x0
    return v0
    :have_tree
    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const/4 v3, 0x3
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0x0
    const-string v5, "document_id"
    aput-object v5, v3, v4
    const/4 v4, 0x1
    const-string v5, "_display_name"
    aput-object v5, v3, v4
    const/4 v4, 0x2
    const-string v5, "mime_type"
    aput-object v5, v3, v4
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v6
    if-nez v6, :have_cursor
    const/4 v0, 0x0
    return v0
    :have_cursor
    :loop
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    move-result v7
    if-eqz v7, :done
    const/4 v7, 0x0
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v8
    const/4 v7, 0x1
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v9
    const/4 v7, 0x2
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v7
    if-eqz v8, :loop
    if-eqz v9, :loop
    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {p3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {p4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    const/4 v0, 0x1
    return v0
.end method

.method refreshLeft()V
    .locals 8
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftList:Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curIds:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curNames:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curMimes:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    if-nez v0, :have_tree
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPath:Landroid/widget/TextView;
    const-string v1, "📱 Папка телефона не выбрана"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
    :have_tree
    :try_start_0
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPathText()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPath:Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->currentLeftDocId()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0, v1, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->readChildren(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    move-result v5
    if-nez v5, :read_ok
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPath:Landroid/widget/TextView;
    const-string v6, "📱 Не удалось прочитать папку. Выберите её заново."
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
    :read_ok
    invoke-virtual {p0, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->fillLeft(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :read_failed
    return-void
    :read_failed
    move-exception v1
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftPath:Landroid/widget/TextView;
    const-string v2, "📱 Нет доступа к папке. Выберите её заново."
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

# Two passes: folders first, then files.
.method fillLeft(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 8
    const/4 v0, 0x0
    :pass_loop
    const/4 v1, 0x2
    if-ge v0, v1, :pass_done
    const/4 v1, 0x0
    :item_loop
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :item_done
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const-string v3, "vnd.android.document/directory"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v0, :want_files
    if-eqz v2, :next_item
    goto :take
    :want_files
    if-nez v2, :next_item
    :take
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curIds:Ljava/util/ArrayList;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v4
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curNames:Ljava/util/ArrayList;
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    check-cast v5, Ljava/lang/String;
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curMimes:Ljava/util/ArrayList;
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v3, 0x1
    invoke-virtual {p0, v3, v4, v5, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addRow(ZILjava/lang/String;Z)V
    :next_item
    add-int/lit8 v1, v1, 0x1
    goto :item_loop
    :item_done
    add-int/lit8 v0, v0, 0x1
    goto :pass_loop
    :pass_done
    return-void
.end method

.method tapLeft(I)V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curMimes:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-lt p1, v1, :in_range
    return-void
    :in_range
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    const-string v1, "vnd.android.document/directory"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :toggle
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curIds:Ljava/util/ArrayList;
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curNames:Ljava/util/ArrayList;
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshLeft()V
    return-void
    :toggle
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/CheckBox;
    invoke-virtual {v0}, Landroid/widget/CheckBox;->toggle()V
    return-void
.end method

.method upLeft()V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftIdStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x1
    if-gt v1, v2, :can_up
    return-void
    :can_up
    add-int/lit8 v1, v1, -0x1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshLeft()V
    return-void
.end method

.method openTreePicker()V
    .locals 2
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    # READ(1) | WRITE(2) | PERSISTABLE(0x40)
    const/16 v1, 0x43
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v1, 0x29
    invoke-virtual {p0, v0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x29
    if-ne p1, v0, :end
    const/4 v0, -0x1
    if-ne p2, v0, :end
    if-eqz p3, :end
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I
    move-result v1
    and-int/lit8 v1, v1, 0x3
    :try_start_0
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    const-string v2, "mods_manager"
    const/4 v3, 0x0
    invoke-virtual {p0, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "source_uri"
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_perm
    goto :refresh
    :catch_perm
    move-exception v2
    const-string v3, "Не удалось сохранить доступ к выбранной папке"
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    :refresh
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->initLeft()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshLeft()V
    :end
    return-void
.end method

# ------------------------------------------------------------------ private dir (right panel)

.method refreshRight()V
    .locals 10
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightList:Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightFiles:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "🎮 Mods"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v6
    if-lt v6, v4, :path_done
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :path_done
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v6
    if-nez v6, :dir_ok
    const-string v6, "  (каталог Mods ещё не создан)"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :dir_ok
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    iget-object v7, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightPath:Landroid/widget/TextView;
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v6
    if-nez v6, :list_it
    return-void
    :list_it
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-nez v1, :have_arr
    return-void
    :have_arr
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V
    const/4 v2, 0x0
    :pass_loop
    const/4 v3, 0x2
    if-ge v2, v3, :done
    const/4 v3, 0x0
    :item_loop
    array-length v4, v1
    if-ge v3, v4, :item_done
    aget-object v4, v1, v3
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z
    move-result v5
    if-nez v2, :want_files
    if-eqz v5, :next_item
    goto :take
    :want_files
    if-nez v5, :next_item
    :take
    iget-object v6, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightFiles:Ljava/util/ArrayList;
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I
    move-result v7
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    const/4 v8, 0x0
    invoke-virtual {p0, v8, v7, v6, v5}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->addRow(ZILjava/lang/String;Z)V
    :next_item
    add-int/lit8 v3, v3, 0x1
    goto :item_loop
    :item_done
    add-int/lit8 v2, v2, 0x1
    goto :pass_loop
    :done
    return-void
.end method

.method tapRight(I)V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightFiles:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-lt p1, v1, :in_range
    return-void
    :in_range
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-eqz v1, :toggle
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshRight()V
    return-void
    :toggle
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/CheckBox;
    invoke-virtual {v0}, Landroid/widget/CheckBox;->toggle()V
    return-void
.end method

# Never leaves game/Mods: stops when rightDir equals rightRoot.
.method upRight()V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :can_up
    return-void
    :can_up
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    if-nez v0, :have_parent
    return-void
    :have_parent
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshRight()V
    return-void
.end method

# ------------------------------------------------------------------ selection / requests

.method countChecked(Z)I
    .locals 5
    if-eqz p1, :use_right
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    goto :got
    :use_right
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    :got
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    :loop
    if-ge v3, v1, :done
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/widget/CheckBox;
    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v4
    if-eqz v4, :skip
    add-int/lit8 v2, v2, 0x1
    :skip
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return v2
.end method

.method snapshotLeft()I
    .locals 6
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftChecks:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    :loop
    if-ge v3, v1, :done
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/widget/CheckBox;
    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v4
    if-eqz v4, :skip
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curIds:Ljava/util/ArrayList;
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opNames:Ljava/util/ArrayList;
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curNames:Ljava/util/ArrayList;
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->curMimes:Ljava/util/ArrayList;
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 0x1
    :skip
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return v2
.end method

.method snapshotRight()I
    .locals 6
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightChecks:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    :loop
    if-ge v3, v1, :done
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/widget/CheckBox;
    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v4
    if-eqz v4, :skip
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    iget-object v5, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightFiles:Ljava/util/ArrayList;
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 0x1
    :skip
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return v2
.end method

.method reqImport()V
    .locals 4
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countChecked(Z)I
    move-result v0
    if-nez v0, :has_sel
    const-string v1, "Ничего не выбрано: отметьте галочками файлы или папки слева"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :has_sel
    const-string v1, "Скопировать выбранное ("
    const-string v2, ") в Mods? Если файл с таким именем уже есть, вам будет предложено перезаписать его, сменить имя или отменить."
    invoke-virtual {p0, v1, v0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->fmt(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "Копирование в Mods"
    const/16 v3, 0x10
    invoke-virtual {p0, v2, v1, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->confirm(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

.method reqDeleteLeft()V
    .locals 4
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countChecked(Z)I
    move-result v0
    if-nez v0, :has_sel
    const-string v1, "Ничего не выбрано: отметьте галочками файлы или папки слева"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :has_sel
    const-string v1, "Удалить с телефона выбранное ("
    const-string v2, ")? Это действие нельзя отменить."
    invoke-virtual {p0, v1, v0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->fmt(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "Удаление с телефона"
    const/16 v3, 0x12
    invoke-virtual {p0, v2, v1, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->confirm(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

.method reqDeleteRight()V
    .locals 4
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countChecked(Z)I
    move-result v0
    if-nez v0, :has_sel
    const-string v1, "Ничего не выбрано: отметьте галочками файлы или папки справа"
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :has_sel
    const-string v1, "Удалить из Mods выбранное ("
    const-string v2, ")? Это действие нельзя отменить."
    invoke-virtual {p0, v1, v0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->fmt(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "Удаление из Mods"
    const/16 v3, 0x13
    invoke-virtual {p0, v2, v1, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->confirm(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

# type: 1 = phone -> Mods, 2 = Mods -> phone, 3 = delete on phone, 4 = delete in Mods

.method showProgress(I)V
    .locals 4
    iput p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opType:I
    new-instance v0, Landroid/app/ProgressDialog;
    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V
    const/4 v1, 0x1
    if-eq p1, v1, :copy
    const/4 v1, 0x2
    if-eq p1, v1, :copy
    const-string v1, "Удаление"
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V
    const-string v1, "Удаляем…\nОбработано объектов: 0"
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    goto :show
    :copy
    const-string v1, "Копирование"
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V
    const-string v1, "Копируем файлы…\nОбработано файлов: 0"
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    :show
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v1, 0x17
    const/4 v3, 0x0
    invoke-direct {v2, p0, v1, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const/4 v1, -0x2
    const-string v3, "Отмена"
    invoke-virtual {v0, v1, v3, v2}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    return-void
.end method

.method hideProgress()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    const/4 v1, 0x0
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    :done
    return-void
.end method

.method startOp(I)V
    .locals 5
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->busy:Z
    if-eqz v0, :idle
    const-string v0, "Дождитесь завершения текущей операции"
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :idle
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opNames:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    const/4 v0, 0x1
    if-eq p1, v0, :sel_left
    const/4 v0, 0x3
    if-eq p1, v0, :sel_left
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->snapshotRight()I
    move-result v1
    goto :selected
    :sel_left
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->snapshotLeft()I
    move-result v1
    :selected
    if-nez v1, :has_sel
    const-string v0, "Ничего не выбрано: отметьте галочками файлы или папки"
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :has_sel
    const/4 v0, 0x1
    if-ne p1, v0, :not_import
    # import: game folder must exist
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-nez v0, :game_ok
    const-string v0, "Сначала импортируйте файлы игры в лаунчере"
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :game_ok
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightDir:Ljava/io/File;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opDestDir:Ljava/io/File;
    goto :start
    :not_import
    const/4 v0, 0x2
    if-ne p1, v0, :start
    # export: needs the phone folder; destination = folder currently open on the left
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    if-nez v0, :have_tree
    const-string v0, "Сначала выберите папку телефона"
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->toast(Ljava/lang/String;)V
    return-void
    :have_tree
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->currentLeftDocId()Ljava/lang/String;
    move-result-object v2
    invoke-static {v0, v2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opDestUri:Landroid/net/Uri;
    :start
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    const/4 v0, 0x1
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->busy:Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->status:Landroid/widget/TextView;
    const-string v1, "⏳ Выполняется… не закрывайте менеджер"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->showProgress(I)V
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v1, 0x15
    invoke-direct {v0, p0, v1, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    new-instance v1, Ljava/lang/Thread;
    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    return-void
.end method


.method opFinished()V
    .locals 3
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->hideProgress()V
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->busy:Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->status:Landroid/widget/TextView;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->resultMsg:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Результат операции"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->resultMsg:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "OK"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshLeft()V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->refreshRight()V
    return-void
.end method


# Cooperative cancellation: checked between files, directories and stream chunks.
.method checkCancelled()V
    .locals 2
    iget-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v0, :not_cancelled
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Операция отменена пользователем"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :not_cancelled
    return-void
.end method

.method requestCancel()V
    .locals 2
    const/4 v0, 0x1
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    if-eqz v0, :done
    const-string v1, "Останавливаем… завершаем текущий файл"
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

# ------------------------------------------------------------------ worker thread

.method runWorker(I)V
    .locals 4
    const/4 v0, 0x0
    const-string v1, ""
    :try_start_0
    invoke-static {p0}, Lio/github/pakompom/spacerangershd/GameFiles;->acquire(Landroid/content/Context;)Lio/github/pakompom/spacerangershd/GameFiles;
    move-result-object v0
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->performOp(I)Ljava/lang/String;
    move-result-object v1
    :try_end_0
    .catch Lio/github/pakompom/spacerangershd/GameFiles$Failure; {:try_start_0 .. :try_end_0} :catch_failure
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_exception
    :after
    if-eqz v0, :no_lock
    :close_start
    invoke-virtual {v0}, Lio/github/pakompom/spacerangershd/GameFiles;->close()V
    :close_end
    .catch Ljava/lang/Exception; {:close_start .. :close_end} :close_failed
    goto :no_lock
    :close_failed
    move-exception v2
    :no_lock
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->resultMsg:Ljava/lang/String;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v3, 0x14
    const/4 v1, 0x0
    invoke-direct {v2, p0, v3, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :catch_failure
    move-exception v2
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->failureText(Lio/github/pakompom/spacerangershd/GameFiles$Failure;)Ljava/lang/String;
    move-result-object v1
    goto :after
    :catch_exception
    move-exception v2
    iget-boolean v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v3, :worker_real_error
    const-string v1, "Операция остановлена пользователем. Можно продолжить работу с файлами."
    goto :after
    :worker_real_error
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->errorText(Ljava/lang/Exception;)Ljava/lang/String;
    move-result-object v1
    goto :after
.end method

.method failureText(Lio/github/pakompom/spacerangershd/GameFiles$Failure;)Ljava/lang/String;
    .locals 3
    iget v0, p1, Lio/github/pakompom/spacerangershd/GameFiles$Failure;->resource:I
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lio/github/pakompom/spacerangershd/GameFiles$Failure;->detail:Ljava/lang/String;
    if-nez v1, :with_detail
    return-object v0
    :with_detail
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "\n"
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method errorText(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Ошибка: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method


.method bumpSkipped()V
    .locals 1
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opSkipped:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opSkipped:I
    # Skipped entries are processed entries too: advance the shared progress counter.
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    return-void
.end method

.method bumpFail()V
    .locals 2
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFail:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFail:I
    return-void
.end method

.method bumpCount()V
    .locals 3
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    # Refresh the dialog on the UI thread after every successfully processed item.
    new-instance v1, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v2, 0x16
    const/4 v0, 0x0
    invoke-direct {v1, p0, v2, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

# Counts local filesystem entries before export/delete. p2=include directories.
.method countTree(Ljava/io/File;Z)I
    .locals 5
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :count_file
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :count_unreadable
    const/4 v2, 0x0
    array-length v3, v1
    const/4 v4, 0x0
    :count_loop
    if-ge v4, v3, :count_dir_done
    aget-object v0, v1, v4
    invoke-virtual {p0, v0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countTree(Ljava/io/File;Z)I
    move-result v0
    add-int/2addr v2, v0
    add-int/lit8 v4, v4, 0x1
    goto :count_loop
    :count_dir_done
    if-eqz p2, :count_return
    add-int/lit8 v2, v2, 0x1
    goto :count_return
    :count_unreadable
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось прочитать папку Mods при подсчёте"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :count_file
    const/4 v2, 0x1
    :count_return
    return v2
.end method

.method countSelectedLocal(I)I
    .locals 6
    const/4 v0, 0x0
    const/4 v1, 0x0
    # Export counts files only; recursive delete counts files and directories.
    const/4 v2, 0x1
    if-ne p1, v2, :count_delete_mode
    const/4 v1, 0x0
    goto :count_selected_loop
    :count_delete_mode
    const/4 v1, 0x1
    :count_selected_loop
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    :selected_loop
    if-ge v4, v3, :selected_done
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/io/File;
    invoke-virtual {p0, v5, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countTree(Ljava/io/File;Z)I
    move-result v5
    add-int/2addr v0, v5
    add-int/lit8 v4, v4, 0x1
    goto :selected_loop
    :selected_done
    return v0
.end method

.method updateProgress()V
    .locals 5
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    if-eqz v0, :done
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opTotal:I
    if-lez v2, :indeterminate
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V
    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMax(I)V
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V
    goto :build_message
    :indeterminate
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V
    :build_message
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    iget v3, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opType:I
    const/4 v0, 0x1
    if-eq v3, v0, :copy_text
    const/4 v0, 0x2
    if-eq v3, v0, :copy_text
    const-string v3, "Удаляем…\nОбработано объектов: "
    goto :append
    :copy_text
    const-string v3, "Копируем файлы…\nОбработано файлов: "
    :append
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opTotal:I
    if-lez v2, :current_name
    const-string v3, "/"
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :current_name
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCurrentName:Ljava/lang/String;
    if-eqz v4, :message_done
    const-string v3, "\nСейчас: "
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :message_done
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->progressDialog:Landroid/app/ProgressDialog;
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method setCurrentName(Ljava/lang/String;)V
    .locals 3
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCurrentName:Ljava/lang/String;
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v1, 0x16
    const/4 v2, 0x0
    invoke-direct {v0, p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method noteError(Ljava/lang/Exception;)V
    .locals 1
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpFail()V
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opLastError:Ljava/lang/String;
    return-void
.end method

# Runs under the GameFiles lock on the worker thread. Returns the summary text.

.method performOp(I)Ljava/lang/String;
    .locals 3
    const/4 v0, 0x0
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFail:I
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opSkipped:I
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opTotal:I
    iput v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictPolicy:I
    const/4 v1, 0x1
    if-eq p1, v1, :precount_docs
    const/4 v1, 0x2
    if-eq p1, v1, :precount_local
    const/4 v1, 0x3
    if-eq p1, v1, :precount_docs
    const/4 v1, 0x4
    if-eq p1, v1, :precount_local
    goto :precount_done
    :precount_docs
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countSelectedDocs()I
    move-result v1
    iput v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opTotal:I
    goto :precount_done
    :precount_local
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countSelectedLocal(I)I
    move-result v1
    iput v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opTotal:I
    :precount_done
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v1, 0x16
    const/4 v2, 0x0
    invoke-direct {v0, p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opLastError:Ljava/lang/String;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCurrentName:Ljava/lang/String;
    const/4 v0, 0x1
    if-ne p1, v0, :not_1
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->doImport()V
    const-string v1, "Скопировано в Mods объектов: "
    goto :summary
    :not_1
    const/4 v0, 0x2
    if-ne p1, v0, :not_2
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->doExport()V
    const-string v1, "Скопировано на телефон объектов: "
    goto :summary
    :not_2
    const/4 v0, 0x3
    if-ne p1, v0, :not_3
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->doDeleteLeft()V
    const-string v1, "Удалено с телефона объектов: "
    goto :summary
    :not_3
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->doDeleteRight()V
    const-string v1, "Удалено из Mods объектов: "
    :summary
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opCount:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, "\nПропущено: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opSkipped:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, "\nОшибок: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFail:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    if-lez v1, :no_error_detail
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opLastError:Ljava/lang/String;
    if-eqz v1, :no_error_detail
    const-string v2, "\nПоследняя ошибка: "
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :no_error_detail
    iget-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v1, :completed_status
    const-string v1, "\nСтатус: отменено пользователем"
    goto :append_status
    :completed_status
    iget v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFail:I
    if-lez v1, :completed_clean
    const-string v1, "\nСтатус: завершено с ошибками"
    goto :append_status
    :completed_clean
    const-string v1, "\nСтатус: завершено"
    :append_status
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method


# A provider-supplied name must be a single path segment.
.method safeName(Ljava/lang/String;)Z
    .locals 3
    const/4 v0, 0x0
    if-nez p1, :not_null
    return v0
    :not_null
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :not_empty
    return v0
    :not_empty
    const-string v1, "."
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_dot
    return v0
    :not_dot
    const-string v1, ".."
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_dotdot
    return v0
    :not_dotdot
    const/16 v1, 0x2f
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-ltz v1, :no_slash
    return v0
    :no_slash
    const/16 v1, 0x5c
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-ltz v1, :ok
    return v0
    :ok
    const/4 v0, 0x1
    return v0
.end method

# true only if f resolves to a path strictly inside game/Mods (symlink-safe).
.method isInsideRoot(Ljava/io/File;)Z
    .locals 4
    :try_start_0
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "/"
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :failed
    return v0
    :failed
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

# ------------------------------------------------------------------ copy: phone -> Mods

.method doImport()V
    .locals 9
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opDestDir:Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    # When importing only folders from the selected SAF root into game/Mods,
    # preserve the SAF root name as the mod group (Mods/<group>/<mod>).
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->importGroupName()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :destination_ready
    new-instance v2, Ljava/io/File;
    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z
    move-result v3
    if-nez v3, :group_ready
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v3
    if-nez v3, :group_failed
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    move-result v3
    if-nez v3, :group_check
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z
    move-result v3
    if-nez v3, :group_ready
    :group_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось создать группу модов в Mods"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :group_check
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z
    move-result v3
    if-nez v3, :group_ready
    goto :group_failed
    :group_ready
    move-object v0, v2
    :destination_ready
    const/4 v1, 0x0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v1, v3, :end
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opNames:Ljava/util/ArrayList;
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {p0, v5}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->safeName(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :name_ok
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpSkipped()V
    goto :next
    :name_ok
    new-instance v7, Ljava/io/File;
    invoke-direct {v7, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_start_0
    const-string v8, "vnd.android.document/directory"
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :is_file
    invoke-virtual {p0, v4, v7}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->importDir(Ljava/lang/String;Ljava/io/File;)V
    goto :item_done
    :is_file
    invoke-virtual {p0, v4, v7}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->copyFromDoc(Ljava/lang/String;Ljava/io/File;)V
    :item_done
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :item_failed
    goto :next
    :item_failed
    move-exception v8
    iget-boolean v7, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v7, :record_doImport_error
    throw v8
    :record_doImport_error
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->noteError(Ljava/lang/Exception;)V
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :end
    return-void
.end method

# Returns the selected SAF tree's final directory name only when importing
# directory selections from the tree root directly into the game Mods root.
# Returns the current SAF directory name only when importing selected
# directories from a child folder of the selected SAF tree root into game/Mods.
.method importGroupName()Ljava/lang/String;
    .locals 7
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opDestDir:Ljava/io/File;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :no_group

    # Stack contains the SAF root plus the currently opened child folder.
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x2
    if-lt v1, v2, :no_group

    # Only apply the grouping rule when every selected item is a directory.
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-nez v1, :check_dirs
    goto :no_group
    :check_dirs
    const/4 v2, 0x0
    :mime_loop
    if-ge v2, v1, :get_current
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    const-string v4, "vnd.android.document/directory"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :no_group
    add-int/lit8 v2, v2, 0x1
    goto :mime_loop

    :get_current
    # Use the LAST name in the navigation stack, not the SAF root document ID.
    add-int/lit8 v1, v1, -0x1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->leftNameStack:Ljava/util/ArrayList;
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :no_group
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->safeName(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :no_group
    return-object v0

    :no_group
    const/4 v0, 0x0
    return-object v0
.end method

.method importDir(Ljava/lang/String;Ljava/io/File;)V
    .locals 10
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-nez v0, :dir_ready
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-nez v0, :dir_ready
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось создать папку в Mods"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :dir_ready
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {p0, v9}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0, p1, v0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->readChildren(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    move-result v3
    if-nez v3, :read_ok
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось прочитать папку на телефоне"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :read_ok
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    if-ge v4, v3, :end
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-virtual {p0, v6}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->safeName(Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :name_ok
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpFail()V
    goto :next
    :name_ok
    new-instance v8, Ljava/io/File;
    invoke-direct {v8, p2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    const-string v9, "vnd.android.document/directory"
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :is_file
    invoke-virtual {p0, v5, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->importDir(Ljava/lang/String;Ljava/io/File;)V
    goto :next
    :is_file
    invoke-virtual {p0, v5, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->copyFromDoc(Ljava/lang/String;Ljava/io/File;)V
    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :end
    return-void
.end method

# Copies one document to out via "<name>.part", replacing any existing file only after success.

# Count a SAF document and all descendants. Directories are counted too,
# matching exportTo (which now increments progress when creating a directory).

.method countDocTree(Ljava/lang/String;Z)I
    .locals 10
    if-eqz p2, :count_file
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-static {v2, p1}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const/4 v4, 0x2
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0x0
    const-string v6, "document_id"
    aput-object v6, v4, v5
    const/4 v5, 0x1
    const-string v6, "mime_type"
    aput-object v6, v4, v5
    const/4 v5, 0x0
    const/4 v6, 0x0
    invoke-virtual {v3, v2, v4, v5, v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v7
    if-eqz v7, :count_query_failed
    :count_collect
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z
    move-result v8
    if-eqz v8, :count_collected
    const/4 v8, 0x0
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v9
    const/4 v8, 0x1
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v8
    if-eqz v9, :count_collect
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :count_collect
    :count_collected
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    const/4 v8, 0x1
    const/4 v9, 0x0
    :count_children
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v7
    if-ge v9, v7, :count_done
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    const-string v2, "vnd.android.document/directory"
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :count_plain_child
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    const/4 v2, 0x1
    invoke-virtual {p0, v7, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countDocTree(Ljava/lang/String;Z)I
    move-result v7
    goto :count_add
    :count_plain_child
    const/4 v7, 0x1
    :count_add
    add-int/2addr v8, v7
    add-int/lit8 v9, v9, 0x1
    goto :count_children
    :count_done
    return v8
    :count_file
    const/4 v0, 0x1
    return v0
    :count_query_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось подсчитать содержимое папки телефона"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method




.method countSelectedDocs()I
    .locals 8
    const/4 v0, 0x0
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    :count_selected_docs_loop
    if-ge v4, v3, :count_selected_docs_done
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    const-string v7, "vnd.android.document/directory"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    invoke-virtual {p0, v5, v6}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->countDocTree(Ljava/lang/String;Z)I
    move-result v5
    add-int/2addr v0, v5
    add-int/lit8 v4, v4, 0x1
    goto :count_selected_docs_loop
    :count_selected_docs_done
    return v0
.end method



# Delete descendants first, then the selected document itself.

.method deleteDocTree(Ljava/lang/String;Z)V
    .locals 10
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    if-eqz p2, :delete_self
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-static {v2, p1}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const/4 v4, 0x2
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0x0
    const-string v6, "document_id"
    aput-object v6, v4, v5
    const/4 v5, 0x1
    const-string v6, "mime_type"
    aput-object v6, v4, v5
    const/4 v5, 0x0
    const/4 v6, 0x0
    invoke-virtual {v3, v2, v4, v5, v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v7
    if-eqz v7, :delete_query_failed
    :delete_collect
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z
    move-result v8
    if-eqz v8, :delete_collected
    const/4 v8, 0x0
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v9
    const/4 v8, 0x1
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v8
    if-eqz v9, :delete_collect
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :delete_collect
    :delete_collected
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    const/4 v8, 0x0
    :delete_children
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v9
    if-ge v8, v9, :delete_self
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    const-string v2, "vnd.android.document/directory"
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    invoke-virtual {p0, v9, v7}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->deleteDocTree(Ljava/lang/String;Z)V
    add-int/lit8 v8, v8, 0x1
    goto :delete_children
    :delete_self
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    move-result v2
    if-eqz v2, :delete_failed
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    return-void
    :delete_query_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось прочитать содержимое папки для удаления"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :delete_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось удалить объект на телефоне"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method


.method copyFromDoc(Ljava/lang/String;Ljava/io/File;)V
    .locals 9
    invoke-virtual {p2}, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :copy_target_free
    # Target exists. Only a regular file can be replaced or renamed; a folder is skipped.
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z
    move-result v0
    if-nez v0, :ask_conflict
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpSkipped()V
    return-void
    :ask_conflict
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->askConflict(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 0x1
    if-eq v0, v1, :copy_target_free
    const/4 v1, 0x4
    if-ne v0, v1, :not_auto_rename
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->uniqueLocal(Ljava/io/File;)Ljava/io/File;
    move-result-object p2
    goto :copy_target_free
    :not_auto_rename
    const/4 v1, 0x2
    if-ne v0, v1, :conflict_skip_file
    # Ask the user for the new name (suggestion: first free "name (N).ext").
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->uniqueLocal(Ljava/io/File;)Ljava/io/File;
    move-result-object v0
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->chooseName(Ljava/lang/String;Ljava/io/File;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :conflict_skip_file
    new-instance v1, Ljava/io/File;
    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    move-object p2, v1
    goto :copy_target_free
    :conflict_skip_file
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpSkipped()V
    return-void
    :copy_target_free
    invoke-virtual {p0, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v2
    if-nez v2, :have_in
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось открыть файл на телефоне"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :have_in
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v3
    if-eqz v3, :no_parent
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z
    :no_parent
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, ".part"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_start_0
    new-instance v6, Ljava/io/FileOutputStream;
    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {p0, v2, v6}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->copyStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :copy_failed
    invoke-virtual {p2}, Ljava/io/File;->exists()Z
    move-result v6
    if-eqz v6, :no_old
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :no_old
    invoke-virtual {v5, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v6
    if-nez v6, :renamed
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось сохранить файл в Mods"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :renamed
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    return-void
    :copy_failed
    move-exception v6
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    throw v6
.end method

# Copies everything and closes BOTH streams, also on failure.
.method copyStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    const v0, 0x10000
    new-array v0, v0, [B
    :try_start_0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I
    move-result v1
    if-ltz v1, :eof
    const/4 v2, 0x0
    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    goto :loop
    :eof
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :cleanup
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    return-void
    :cleanup
    move-exception v3
    :close_in
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :close_in_end
    .catch Ljava/lang/Exception; {:close_in .. :close_in_end} :ignore_in
    goto :after_in
    :ignore_in
    move-exception v2
    :after_in
    :close_out
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :close_out_end
    .catch Ljava/lang/Exception; {:close_out .. :close_out_end} :ignore_out
    goto :after_out
    :ignore_out
    move-exception v2
    :after_out
    throw v3
.end method

# ------------------------------------------------------------------ copy: Mods -> phone

.method doExport()V
    .locals 5
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v0, v2, :end
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/io/File;
    :try_start_0
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opDestUri:Landroid/net/Uri;
    invoke-virtual {p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->exportTo(Ljava/io/File;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :failed
    goto :next
    :failed
    move-exception v3
    iget-boolean v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v4, :record_doExport_error
    throw v3
    :record_doExport_error
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->noteError(Ljava/lang/Exception;)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :end
    return-void
.end method


.method findChildUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    .locals 9
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    if-eqz v0, :find_tree_missing
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {p0, v1, v2, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->readChildren(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    move-result v5
    if-eqz v5, :find_read_failed
    const/4 v5, 0x0
    :find_child_loop
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v6
    if-ge v5, v6, :find_child_none
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :find_child_next
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-static {v0, v7}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v8
    return-object v8
    :find_child_next
    add-int/lit8 v5, v5, 0x1
    goto :find_child_loop
    :find_child_none
    const/4 v0, 0x0
    return-object v0
    :find_tree_missing
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не выбрана папка телефона для проверки конфликтов"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :find_read_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось проверить существующие файлы в папке телефона"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method isDirectoryDocument(Landroid/net/Uri;)Z
    .locals 6
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->treeUri:Landroid/net/Uri;
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const/4 v3, 0x1
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0x0
    const-string v5, "mime_type"
    aput-object v5, v3, v4
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v1
    if-nez v1, :dir_query
    const/4 v0, 0x0
    return v0
    :dir_query
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z
    move-result v2
    if-eqz v2, :not_dir
    const/4 v2, 0x0
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "vnd.android.document/directory"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    return v0
    :not_dir
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    const/4 v0, 0x0
    return v0
.end method

.method exportTo(Ljava/io/File;Landroid/net/Uri;)V
    .locals 12
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    move-result v1
    invoke-virtual {p0, p2, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->findChildUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    if-eqz v3, :create_new
    if-eqz v1, :file_conflict
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->isDirectoryDocument(Landroid/net/Uri;)Z
    move-result v4
    if-eqz v4, :conflict_skip
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpSkipped()V
    goto :walk_existing_dir
    :conflict_skip
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpSkipped()V
    return-void
    :file_conflict
    # A file with this name already exists on the phone.
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->isDirectoryDocument(Landroid/net/Uri;)Z
    move-result v4
    if-nez v4, :conflict_skip
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->askConflict(Ljava/lang/String;)I
    move-result v4
    const/4 v5, 0x1
    if-ne v4, v5, :not_overwrite
    # Overwrite: delete the old document, then fall through to the normal "create file" path.
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-static {v2, v3}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    move-result v4
    if-nez v4, :create_new
    new-instance v4, Ljava/io/IOException;
    const-string v5, "Не удалось заменить существующий файл на телефоне"
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v4
    :not_overwrite
    const/4 v5, 0x4
    if-eq v4, v5, :auto_rename
    const/4 v5, 0x2
    if-ne v4, v5, :conflict_skip
    const/4 v7, 0x1
    goto :rename_start
    :auto_rename
    const/4 v7, 0x0
    :rename_start
    # Rename: find the first free "name (N).ext" in the destination folder;
    # v7 != 0 means offer it to the user as an editable suggestion.
    const/4 v4, 0x1
    :rename_loop
    invoke-virtual {p0, v0, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->numberedName(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {p0, p2, v5}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->findChildUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v6
    if-nez v6, :rename_next
    if-eqz v7, :rename_apply
    const/4 v6, 0x0
    invoke-virtual {p0, v5, v6, p2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->chooseName(Ljava/lang/String;Ljava/io/File;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :conflict_skip
    :rename_apply
    move-object v0, v5
    goto :create_new
    :rename_next
    add-int/lit8 v4, v4, 0x1
    goto :rename_loop
    :create_new
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    if-eqz v1, :create_file
    const-string v4, "vnd.android.document/directory"
    invoke-static {v2, p2, v4, v0}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    if-nez v3, :created_dir
    new-instance v4, Ljava/io/IOException;
    const-string v5, "Не удалось создать папку на телефоне"
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v4
    :created_dir
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    goto :walk_existing_dir
    :create_file
    const-string v4, "application/octet-stream"
    invoke-static {v2, p2, v4, v0}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    if-nez v3, :created_file
    new-instance v4, Ljava/io/IOException;
    const-string v5, "Не удалось создать файл на телефоне"
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v4
    :created_file
    :try_start_export
    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v4
    if-nez v4, :have_output
    new-instance v5, Ljava/io/IOException;
    const-string v6, "Не удалось открыть файл для записи на телефоне"
    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v5
    :have_output
    invoke-virtual {p0, v8}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    new-instance v5, Ljava/io/FileInputStream;
    invoke-direct {v5, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {p0, v5, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->copyStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    return-void
    :try_end_export
    .catch Ljava/lang/Exception; {:try_start_export .. :try_end_export} :export_failed
    :export_failed
    move-exception v5
    invoke-static {v2, v3}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    throw v5
    :walk_existing_dir
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v4
    if-eqz v4, :export_done
    array-length v5, v4
    const/4 v6, 0x0
    :export_kid_loop
    if-ge v6, v5, :export_done
    aget-object v7, v4, v6
    invoke-virtual {p0, v7, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->exportTo(Ljava/io/File;Landroid/net/Uri;)V
    add-int/lit8 v6, v6, 0x1
    goto :export_kid_loop
    :export_done
    return-void
.end method

# ------------------------------------------------------------------ delete


.method getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->rightRoot:Ljava/io/File;
    if-eqz v0, :fallback_name
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :fallback_absolute
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :mods_root
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v0, 0x2f
    if-ne v4, v0, :relative_ready
    const/4 v0, 0x1
    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    goto :relative_ready
    :mods_root
    const-string v2, ""
    :relative_ready
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Mods/"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :fallback_absolute
    return-object v2
    :fallback_name
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method deleteTreeProgress(Ljava/io/File;)V
    .locals 6
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->isInsideRoot(Ljava/io/File;)Z
    move-result v0
    if-eqz v0, :outside
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :delete_self
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-nez v1, :children_ready
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось прочитать папку для удаления"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :children_ready
    array-length v2, v1
    const/4 v3, 0x0
    :child_loop
    if-ge v3, v2, :delete_self
    aget-object v4, v1, v3
    invoke-virtual {p0, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->deleteTreeProgress(Ljava/io/File;)V
    add-int/lit8 v3, v3, 0x1
    goto :child_loop
    :delete_self
    invoke-virtual {p0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->getModsDisplayPath(Ljava/io/File;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->setCurrentName(Ljava/lang/String;)V
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    move-result v0
    if-eqz v0, :delete_failed
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->bumpCount()V
    return-void
    :outside
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Отказ: объект вне каталога Mods"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
    :delete_failed
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Не удалось удалить объект"
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method doDeleteLeft()V
    .locals 7
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opIds:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v0, v2, :end
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    :try_start_0
    iget-object v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opMimes:Ljava/util/ArrayList;
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    const-string v5, "vnd.android.document/directory"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    invoke-virtual {p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->deleteDocTree(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :failed
    goto :next
    :failed
    move-exception v3
    iget-boolean v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v4, :record_doDeleteLeft_error
    throw v3
    :record_doDeleteLeft_error
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->noteError(Ljava/lang/Exception;)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :end
    return-void
.end method

.method doDeleteRight()V
    .locals 6
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->checkCancelled()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->opFiles:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v0, v2, :end
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/io/File;
    :try_start_0
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->isInsideRoot(Ljava/io/File;)Z
    move-result v4
    if-nez v4, :inside
    new-instance v4, Ljava/io/IOException;
    const-string v5, "Отказ: объект вне каталога Mods"
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v4
    :inside
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->deleteTreeProgress(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :failed
    goto :next
    :failed
    move-exception v3
    iget-boolean v4, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    if-eqz v4, :record_delete_error
    throw v3
    :record_delete_error
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->noteError(Ljava/lang/Exception;)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :end
    return-void
.end method


# ------------------------------------------------------------------ name conflicts

# "name.ext" + n -> "name (n).ext"
.method numberedName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5
    const/16 v0, 0x2e
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v0
    if-lez v0, :no_ext
    const/4 v1, 0x0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    goto :build
    :no_ext
    move-object v1, p1
    const-string v2, ""
    :build
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, " ("
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, ")"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    return-object v3
.end method

# First free "name (N).ext" next to an existing local file.
.method uniqueLocal(Ljava/io/File;)Ljava/io/File;
    .locals 5
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x1
    :loop
    invoke-virtual {p0, v1, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->numberedName(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/io/File;->exists()Z
    move-result v3
    if-eqz v3, :found
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :found
    return-object v4
.end method

# Worker thread: returns 1 = overwrite, 2 = rename, 3 = skip. Blocks until the user answers
# (unless "apply to all" was ticked earlier in this operation).
.method askConflict(Ljava/lang/String;)I
    .locals 3
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictPolicy:I
    if-eqz v0, :ask
    return v0
    :ask
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictName:Ljava/lang/String;
    new-instance v1, Ljava/util/concurrent/CountDownLatch;
    const/4 v0, 0x1
    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictLatch:Ljava/util/concurrent/CountDownLatch;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v0, 0x19
    const/4 p1, 0x0
    invoke-direct {v2, p0, v0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :interrupted
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictChoice:I
    return v0
    :interrupted
    move-exception v2
    const/4 v0, 0x3
    return v0
.end method

# UI thread: the "file already exists" dialog.
.method showConflict()V
    .locals 6
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Файл уже существует"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictName:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "\n\nФайл с таким именем уже есть в папке назначения. Что сделать?"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v1, Landroid/widget/CheckBox;
    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    const-string v2, "Применить ко всем конфликтам"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v2, 0x14
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v2
    const/16 v3, 0x8
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictBox:Landroid/widget/CheckBox;
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
    const/16 v3, 0x18
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v4, 0x1
    invoke-direct {v2, p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v5, "Перезаписать"
    invoke-virtual {v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v4, 0x2
    invoke-direct {v2, p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v5, "Сменить имя"
    invoke-virtual {v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v4, 0x3
    invoke-direct {v2, p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v5, "Пропустить"
    invoke-virtual {v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

# UI thread: a button of the conflict dialog was pressed (p1 = 1 overwrite, 2 rename, 3 skip).
.method onConflictChoice(I)V
    .locals 2
    iput p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictChoice:I
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictBox:Landroid/widget/CheckBox;
    if-eqz v0, :no_box
    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v1
    if-eqz v1, :no_apply_all
    const/4 v1, 0x2
    if-ne p1, v1, :policy_plain
    const/4 v1, 0x4
    iput v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictPolicy:I
    goto :no_apply_all
    :policy_plain
    iput p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictPolicy:I
    :no_apply_all
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictBox:Landroid/widget/CheckBox;
    :no_box
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictLatch:Ljava/util/concurrent/CountDownLatch;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :done
    return-void
.end method

# Never leave the worker thread waiting for a dialog that can no longer be answered.
.method protected onDestroy()V
    .locals 1
    const/4 v0, 0x1
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->cancelRequested:Z
    const/4 v0, 0x3
    invoke-virtual {p0, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->onConflictChoice(I)V
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V
    return-void
.end method


# ------------------------------------------------------------------ rename: ask for a name

# Worker thread. Repeats the input dialog until the name is valid and free in the destination
# (localDir for a local folder, otherwise safDir for a phone folder). Returns null if the user cancels.
.method chooseName(Ljava/lang/String;Ljava/io/File;Landroid/net/Uri;)Ljava/lang/String;
    .locals 4
    const/4 v0, 0x0
    :again
    invoke-virtual {p0, p1, v0}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->askName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :got
    const/4 v1, 0x0
    return-object v1
    :got
    invoke-virtual {p0, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->safeName(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :valid
    const-string v0, "Недопустимое имя файла. Нельзя использовать / и \\, имя не должно быть пустым."
    move-object p1, v1
    goto :again
    :valid
    if-eqz p2, :check_saf
    new-instance v2, Ljava/io/File;
    invoke-direct {v2, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v2
    goto :checked
    :check_saf
    invoke-virtual {p0, p3, v1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->findChildUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    if-eqz v3, :free_saf
    const/4 v2, 0x1
    goto :checked
    :free_saf
    const/4 v2, 0x0
    :checked
    if-eqz v2, :ok
    const-string v0, "Файл с таким именем уже существует. Введите другое имя."
    move-object p1, v1
    goto :again
    :ok
    return-object v1
.end method

# Worker thread: shows the name dialog and waits. Returns the typed name or null if cancelled.
.method askName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputInit:Ljava/lang/String;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputError:Ljava/lang/String;
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputResult:Ljava/lang/String;
    new-instance v1, Ljava/util/concurrent/CountDownLatch;
    const/4 v0, 0x1
    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictLatch:Ljava/util/concurrent/CountDownLatch;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/16 v0, 0x1a
    const/4 p1, 0x0
    invoke-direct {v2, p0, v0, p1}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    invoke-virtual {p0, v2}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :interrupted
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputResult:Ljava/lang/String;
    return-object v0
    :interrupted
    move-exception v2
    const/4 v0, 0x0
    return-object v0
.end method

# UI thread: the "new file name" dialog.
.method showNameInput()V
    .locals 6
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Новое имя файла"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputError:Ljava/lang/String;
    if-nez v1, :has_message
    const-string v1, "Введите имя, под которым сохранить файл"
    :has_message
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v1, Landroid/widget/EditText;
    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputInit:Ljava/lang/String;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V
    invoke-virtual {v1}, Landroid/widget/TextView;->length()I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputBox:Landroid/widget/EditText;
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v3, 0x14
    invoke-virtual {p0, v3}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v3
    const/16 v4, 0x8
    invoke-virtual {p0, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->dp(I)I
    move-result v4
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
    const/16 v3, 0x1b
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v4, 0x1
    invoke-direct {v2, p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v5, "OK"
    invoke-virtual {v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;
    const/4 v4, 0x0
    invoke-direct {v2, p0, v3, v4}, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity$Action;-><init>(Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;II)V
    const-string v5, "Отмена"
    invoke-virtual {v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

# UI thread: p1 = 1 (OK) or 0 (cancel) in the name dialog.
.method onNameResult(I)V
    .locals 3
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputResult:Ljava/lang/String;
    if-eqz p1, :release
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputBox:Landroid/widget/EditText;
    if-eqz v1, :release
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputResult:Ljava/lang/String;
    :release
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->inputBox:Landroid/widget/EditText;
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/ModsFileManagerActivity;->conflictLatch:Ljava/util/concurrent/CountDownLatch;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :done
    return-void
.end method
