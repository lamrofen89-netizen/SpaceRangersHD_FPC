.class public final Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;
.super Ljava/lang/Object;

# Graph-only analysis. It never writes ModCFG or changes module records.
# Statuses: ACTIVE, CONNECTABLE, BLOCKED:<cause>, CYCLE:<name>,
# AMBIGUOUS:<name>, SCAN_INCOMPLETE:<name>, INVALID_DEPENDENCY:<name>,
# INCONSISTENT_ACTIVE:<cause>.
.method public static analyze(Ljava/util/ArrayList;Z)Ljava/lang/String;
    .locals 10
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz p0, :ga_empty
    const/4 v1, 0x0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v2
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :ga_loop
    if-ge v1, v2, :ga_done
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/HashMap;
    const-string v5, "path"
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    const-string v6, "error"
    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    const-string v7, "\n• "
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    if-eqz v6, :ga_visit
    const-string v7, " [INVALID_MODULE]"
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :ga_next
    :ga_visit
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V
    invoke-static {p0, v4, v7, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->visit(Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/util/ArrayList;Z)Ljava/lang/String;
    move-result-object v8
    invoke-static {p0, v4, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseConflicts;->status(Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, " ["
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, "]"
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :ga_next
    add-int/lit8 v1, v1, 0x1
    goto :ga_loop
    :ga_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :ga_empty
    const-string v0, "\nИндекс модулей недоступен."
    return-object v0
.end method

# Visit one physical module. A path-based recursion stack distinguishes physical
# modules even when ModuleInfo Name values are duplicated.
.method private static visit(Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/util/ArrayList;Z)Ljava/lang/String;
    .locals 12
    const-string v0, "path"
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    const-string v1, "meta"
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/HashMap;
    const-string v2, "Name"
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :visit_push
    # already on the current path: a mutual dependency is satisfied by installing both
    const-string v3, "CONNECTABLE"
    return-object v3
    :visit_push
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    # Accumulate every terminal cause instead of stopping at the first one.
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V
    const-string v3, "Dependence"
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-eqz v3, :visit_ok
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v4
    if-nez v4, :visit_split
    goto :visit_ok
    :visit_split
    const-string v4, ","
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0x0
    :visit_dep_loop
    if-ge v6, v5, :visit_ok
    aget-object v7, v4, v6
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v8
    if-nez v8, :visit_resolve
    add-int/lit8 v6, v6, 0x1
    goto :visit_dep_loop
    :visit_resolve
    invoke-static {p0, v7}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->resolveCandidate(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v8
    const-string v9, "status"
    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    const-string v10, "FOUND"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :visit_unresolved
    const-string v10, "record"
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/util/HashMap;
    invoke-static {p0, v10, p2, p3}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->visit(Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/util/ArrayList;Z)Ljava/lang/String;
    move-result-object v8
    const-string v10, "ACTIVE"
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :visit_dep_next
    const-string v10, "CONNECTABLE"
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :visit_child_failed
    goto :visit_dep_next
    :visit_child_failed
    const-string v10, "CYCLE:"
    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-nez v10, :visit_child_cause
    const-string v10, ":"
    invoke-virtual {v8, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v10
    if-ltz v10, :visit_child_cause
    add-int/lit8 v10, v10, 0x1
    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v8
    :visit_child_cause
    invoke-static {v11, v8}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->addUniqueCauses(Ljava/util/ArrayList;Ljava/lang/String;)V
    goto :visit_dep_next
    :visit_unresolved
    const-string v10, "MISSING"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :visit_make_cause
    if-eqz p3, :visit_missing_cause
    const-string v9, "SCAN_INCOMPLETE"
    goto :visit_make_cause
    :visit_missing_cause
    const-string v9, "MISSING"
    :visit_make_cause
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v9, ":"
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    invoke-static {v11, v10}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->addUniqueCauses(Ljava/util/ArrayList;Ljava/lang/String;)V
    :visit_dep_next
    add-int/lit8 v6, v6, 0x1
    goto :visit_dep_loop
    :visit_ok
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-eqz v4, :visit_join_causes
    const-string v3, "OK"
    invoke-static {v3, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->finish(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/ArrayList;)Ljava/lang/String;
    move-result-object v3
    return-object v3
    :visit_join_causes
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v4, 0x0
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I
    move-result v5
    :visit_cause_loop
    if-ge v4, v5, :visit_causes_ready
    if-lez v4, :visit_cause_append
    const-string v6, " | "
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :visit_cause_append
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 0x1
    goto :visit_cause_loop
    :visit_causes_ready
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3, p1, p2}, Lio/github/pakompom/spacerangershd/tools/UniverseDependencyGraphAnalyzer;->finish(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/ArrayList;)Ljava/lang/String;
    move-result-object v3
    return-object v3
.end method

# Merge a cause string into the current cause list. Child statuses may contain
# several causes joined by " | "; split them and retain each terminal cause once.
.method private static addUniqueCauses(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 5
    const-string v0, " \\| "
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x0
    :auc_loop
    if-ge v2, v1, :auc_done
    aget-object v3, v0, v2
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :auc_next
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :auc_next
    add-int/lit8 v2, v2, 0x1
    goto :auc_loop
    :auc_done
    return-void
.end method

# Converts a successful visit to ACTIVE/CONNECTABLE and a failed visit to
# BLOCKED/INCONSISTENT_ACTIVE. Always pops the current physical path.
.method private static finish(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 8
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -0x1
    if-ltz v0, :finish_state
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :finish_state
    const-string v0, "OK"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :finish_failed
    const-string v0, "active"
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :finish_connectable
    const-string v0, "ACTIVE"
    return-object v0
    :finish_connectable
    const-string v0, "CONNECTABLE"
    return-object v0
    :finish_failed
    const-string v0, "active"
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v0, :finish_blocked
    const-string v2, "INCONSISTENT_ACTIVE:"
    goto :finish_prefix
    :finish_blocked
    const-string v2, "BLOCKED:"
    :finish_prefix
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method

# Returns {status=FOUND, record=<physical record>} or a non-FOUND status.
# Invalid matching records are not silently treated as missing.
.method private static resolveCandidate(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/HashMap;
    .locals 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    if-eqz p0, :rc_decide
    const/4 v6, 0x0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v7
    :rc_loop
    if-ge v6, v7, :rc_decide
    invoke-virtual {p0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/util/HashMap;
    const-string v9, "meta"
    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/util/HashMap;
    if-eqz v9, :rc_next
    const-string v10, "Name"
    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    if-eqz v10, :rc_next
    invoke-virtual {v10, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :rc_next
    const-string v10, "error"
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    if-eqz v10, :rc_valid
    add-int/lit8 v5, v5, 0x1
    goto :rc_next
    :rc_valid
    const-string v10, "active"
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/Boolean;
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v10
    if-eqz v10, :rc_inactive
    add-int/lit8 v2, v2, 0x1
    move-object v3, v8
    goto :rc_next
    :rc_inactive
    add-int/lit8 v1, v1, 0x1
    move-object v4, v8
    :rc_next
    add-int/lit8 v6, v6, 0x1
    goto :rc_loop
    :rc_decide
    const/4 v6, 0x1
    if-ne v2, v6, :rc_no_unique_active
    const-string v6, "status"
    const-string v7, "FOUND"
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v6, "record"
    invoke-virtual {v0, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
    :rc_no_unique_active
    if-lez v2, :rc_inactive_decide
    goto :rc_ambiguous
    :rc_inactive_decide
    const/4 v6, 0x1
    if-ne v1, v6, :rc_no_unique_inactive
    const-string v6, "status"
    const-string v7, "FOUND"
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v6, "record"
    invoke-virtual {v0, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
    :rc_no_unique_inactive
    if-lez v1, :rc_invalid_decide
    :rc_ambiguous
    const-string v6, "status"
    const-string v7, "AMBIGUOUS"
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
    :rc_invalid_decide
    if-lez v5, :rc_missing
    const-string v6, "status"
    const-string v7, "INVALID_DEPENDENCY"
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
    :rc_missing
    const-string v6, "status"
    const-string v7, "MISSING"
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
.end method
