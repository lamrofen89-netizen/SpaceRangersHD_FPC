.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDependencyResolver;
.super Ljava/lang/Object;

# Resolves direct Dependence declarations against every physically scanned module.
# Duplicate names are retained: one active candidate wins; otherwise ambiguity is reported.
.method public static analyze(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 10
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz p0, :an_empty
    const/4 v1, 0x0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v2
    :an_module_loop
    if-ge v1, v2, :an_done
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    const-string v4, "meta"
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/HashMap;
    if-eqz v4, :an_next
    const-string v5, "error"
    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    if-nez v5, :an_next
    const-string v5, "Dependence"
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    if-eqz v5, :an_next
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v6
    if-lez v6, :an_next
    const-string v6, "path"
    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    const-string v7, "\n• "
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, ": "
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, ","
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v6
    array-length v7, v6
    const/4 v8, 0x0
    :an_dep_loop
    if-ge v8, v7, :an_next
    aget-object v9, v6, v8
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    if-lez v8, :an_dep_first
    const-string v5, "; "
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :an_dep_first
    invoke-virtual {v9}, Ljava/lang/String;->length()I
    move-result v5
    if-lez v5, :an_dep_next
    invoke-static {p0, v9}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyResolver;->resolve(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, " ["
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, "]"
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :an_dep_next
    add-int/lit8 v8, v8, 0x1
    goto :an_dep_loop
    :an_next
    add-int/lit8 v1, v1, 0x1
    goto :an_module_loop
    :an_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :an_empty
    const-string v0, "\nИндекс модулей недоступен."
    return-object v0
.end method

.method public static resolve(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    if-eqz p0, :res_missing
    if-eqz p1, :res_missing
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v5
    if-nez v5, :res_scan_start
    goto :res_missing
    :res_scan_start
    const/4 v5, 0x0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v6
    :res_loop
    if-ge v5, v6, :res_decide
    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/util/HashMap;
    const-string v8, "error"
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    if-nez v8, :res_next
    const-string v8, "meta"
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/util/HashMap;
    if-eqz v7, :res_next
    const-string v8, "Name"
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    if-eqz v7, :res_next
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :res_next
    add-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/util/HashMap;
    const-string v8, "active"
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/Boolean;
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v7
    if-eqz v7, :res_inactive
    add-int/lit8 v1, v1, 0x1
    goto :res_next
    :res_inactive
    add-int/lit8 v2, v2, 0x1
    :res_next
    add-int/lit8 v5, v5, 0x1
    goto :res_loop
    :res_decide
    if-lez v1, :res_no_active
    const/4 v3, 0x1
    if-ne v1, v3, :res_ambiguous
    const-string v0, "FOUND_ACTIVE"
    return-object v0
    :res_no_active
    if-lez v2, :res_missing
    const/4 v3, 0x1
    if-ne v2, v3, :res_ambiguous
    const-string v0, "FOUND_INACTIVE"
    return-object v0
    :res_ambiguous
    const-string v0, "AMBIGUOUS"
    return-object v0
    :res_missing
    const-string v0, "MISSING"
    return-object v0
.end method
