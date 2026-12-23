Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997339;
	b=nNc2r5b0PJFayR7YUDYOyXYiE9EFgdKh2+4pzKuPDtHKWz9R7TLHbbXtwDDGMDkx8Tnx
	 PLv3VCeDwAahbhaLPNGBZp7AlyDk7ebkldHcmlObPviKpKmI8ZAfAy75HdbmiC363hzpL
	 KioSMD0qOPi+Ohb+jCf6d2aw7oqctmJP4TZervYUQlTwZCii8YDGVeH3JLiYa4T/DHVi9
	 SolkrJFdezuWRQSY/VVGkW9ENchsLqKz35Wi+gUGj0OXKNPIGcEMaZMfSFmJ1TJOv823Z
	 F6uqEIw0zWEgnGA39hVx2Bd1mrL9Ks6++brRcZ6qTicKhzxzP2lagkM8NtfDIDIT7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a06QT4RPKlybraJp51QEOEmUUYUShlpfobijmlwR/c8=;
	b=ijMQ3OmAhPGaSSG6lODKRUZTbR0ULAUe8kGy6+dv3Wsnn8A5SZ1d8dU32/CMCOsPGWxA
	 6kvB6LSXrHhvHMZZddeHpJSLo4o+W45wSDw05xJl7ULhVEipyjHBVfV5J8/WhKM32Cl6r
	 zeJRxuQ7dv07bZzO3YEL0YsynKhZNi84UzibJhP+OMnFbb7feyA16P/P5Itwm8XNmTbrM
	 XWnq6oE1qpoFQFcs2B0EnXvHUUSUGqujo6P1M3X7TJLWfHJdwihRHq75MgP5341BSm8KI
	 2IsgsDMiflPCktS+ia/rNvTMTLTuU++JnxGN0xkQmNMwHY4ZF62/j0LesIMneqXpEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6vurCrD;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B39606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B39606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6vurCrD
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so1325146a12.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997338; x=1798602138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a06QT4RPKlybraJp51QEOEmUUYUShlpfobijmlwR/c8=;
        b=K6vurCrDfuf2XmyQN9u3fLllu20MpYRGE0dJHX2LWKcnNMLuXqE4DeN0yLEl6Dk8Wu
         SiueYrAkKWUOnpqEMF6I4StWpvwMKKUnjNxYemqOPmVRhjOULNibOdQeP6LRx2iVSB/N
         MrnwojnC9CMfRewLob3vR1WCwpnd0RxOThrgOi0EhzGKk293OZvsBTf9aEFiZSaB1pk4
         RId5q54OXWnA1k5zoZMsEj2qMlHhr9/IbikvV0KBOJr9g/rJVmwdq52NKTJHwR/5Oimk
         5oTJ1hddniOWPSQIqUwec0fc1WIBQffodFblhRTq5uR/OueRI4DR9lucasuy+YuIZY6r
         d20g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997338; x=1798602138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a06QT4RPKlybraJp51QEOEmUUYUShlpfobijmlwR/c8=;
        b=yktpIGTm7OsYloxsKJw8LZTR9f8RcoPLjtAJn7bJwcLlHLLWkqiXS6wIZZNweOWtFl
         8PfRpIm8aOzI1uB3YZj7GqxJb/lVRoCRnKcoZD/sg6n5QFlnliEssRGMHlPW/B2P99AI
         1Ek5N1lQFjjKWK+QihK4vYbG7f+80giqLBKuP72IHASoKcHnBx9OzUpBq26b7q59OEsL
         0fwiE89WTOqNfA3J0KAeH9Jx7SNDPPR8Jby8wStWXHUU5Ao0KJjFO15NTnaLWnz8Pv4f
         mmJ7pGBDwyVsH0A/ldXe6LDd96an80esMISXLh75Pd04DXT2sPxJcB59zFWbeWzxTI4B
         lVxA==
X-Forwarded-Encrypted: i=1; AL+hErHTnuiIVQKi53Yl1QcEre8yBB+iAIBqMnykI/ndXf96I83m5rKZYfbnudfegyb16hQSYHq96oBIYZ05hdS7XZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHohMLo03zeKuMbTi9kgYpo0/aXD8BL0fSoc5JhKE6LYXGRoqFE
	AHy/wQwroz9NQ2NP6I4bPylgRR4crQtb5ybdyPb+NICy/4sDjMMoFgfy0IMWh19ZpXg=
X-Gm-Gg: AZFdTZd0rjSmJi472V4pgRCqasVkjVk+K11wkRDLTtZWyTDQCNzjyKEVe5EBXjMhU73
	2S4JoXFwKLm9h6nU0LecLoPAUJAqJXQjcZm0CFPmhrOP5Et2G64h7UuBVlicTSj0b47WPABpMId
	wGTvvh3HBdC5uM3Ncomg8tU1MpEaAyK0Bn1P2+V2efdzfH9oo9Bi0niueDof1e803nqz4bjWuxb
	bq6Q/vpFzr+5k8CfUfipp2FkPZd0ZdNiE9z1gwarNzLH0J0UikCXHcII7EyO+qwX2DvYTxUGbP+
	/XsdUQNwnFhRyyKZg33+xg5kpgyTxhu6odsVo/cYluHGzSQUk5Ak/xTSbvqc/FGpJCYTMp+VSON
	kZ1oexNPN3qkTgjpgwnadIluCUW3IzpJ0g5lkiAJiFMfkxRwbIC7zCEfqyiu+thHLSWq9jO6PyM
	VYeSIAOnsFdGGhUnHvPqkFCmz+D5ZjTAhOWIAsOEblwpxILZ5V7b3dyhtfnjUkfxf80+GaxqTSi
	UbApcxQJvFkPuCLUdZseJusKdsCz6k3+pTrlk8SuygBlwzSvVDhnTjKi2iS/p8mRdUOf9yME0lf
	Bc1IzuOccm9xapJc5GCPIbGWO/8LDw9gQTP3jNWozVOL/6eCT7aUZmvdIvbg4jRFzrmS33AI2MN
	Thj7lQf/dooUk+Sx3/mLT29av1tVqHqQ0Aw==
X-Received: by 2002:a17:90a:dfc4:b0:3bb:b491:76fe with SMTP id 98e67ed59e1d1-3bbbb44e551mr3518729a91.23.1797997337985;
        Tue, 22 Dec 2026 19:42:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:17 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 17/25] arm_mpam: Map one request PARTID across multiple policy scopes
Date: Wed, 23 Dec 2026 11:39:12 +0800
Message-Id: <20261223033920.69380-18-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

One group can use allocations in several policy scopes. Update its
request mapping across those scopes together so a write failure can be
rolled back for the whole group.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 256 ++++++++++++++++++++------------
 drivers/resctrl/mpam_internal.h |  11 +-
 2 files changed, 172 insertions(+), 95 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 87f289d00..4bb3ff3fc 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -53,6 +53,9 @@ static void __iomem *t241_scratch_regs[T241_CHIPS_MAX];
 static DEFINE_MUTEX(mpam_list_lock);
 static LIST_HEAD(mpam_all_msc);
 
+/* Serializes policy configuration and binding transactions across scopes. */
+static DEFINE_MUTEX(mpam_policy_lock);
+
 struct srcu_struct mpam_srcu;
 
 /* PCC channels might be serving multiple MSCs, so keep a refcounted list. */
@@ -545,7 +548,6 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 
 static void mpam_init_policies(struct mpam_component *comp)
 {
-	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
 	xa_init(&comp->policy_bindings);
 }
@@ -607,7 +609,6 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 		mpam_destroy_policy(policy);
 	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
-	mutex_destroy(&comp->policy_lock);
 }
 
 static void mpam_component_destroy(struct mpam_component *comp)
@@ -3144,7 +3145,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	if (scope->scope_nr_intpartids == 1)
 		return ERR_PTR(-ENOSPC);
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return ERR_PTR(-EIO);
 
@@ -3170,7 +3171,7 @@ int mpam_free_policy(struct mpam_policy *policy)
 {
 	struct mpam_component *scope = policy->scope;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
 	if (policy->nr_bindings)
@@ -3241,6 +3242,13 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	return ret;
 }
 
+struct mpam_map_update {
+	struct mpam_component	*scope;
+	void			*old;
+	void			*target;
+	bool			prepared;
+};
+
 static u16 mpam_legacy_partid_max(void)
 {
 	return READ_ONCE(mpam_partid_max);
@@ -3255,16 +3263,36 @@ static u16 mpam_retired_intpartid(u16 reqpartid)
 struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
+	struct mpam_component	*scope;
 	u16			old_intpartid;
+	u16			target_intpartid;
 	bool			attempted;
 };
 
-static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+static struct mpam_policy *mpam_binding_policy(void *binding)
+{
+	return xa_is_value(binding) ? NULL : binding;
+}
+
+static u16 mpam_binding_intpartid(void *binding)
+{
+	struct mpam_policy *policy = mpam_binding_policy(binding);
+
+	return policy ? policy->intpartid : 0;
+}
+
+static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 				     struct list_head *mscs, u16 reqpartid,
 				     struct list_head *changes)
 {
+	struct mpam_component *scope = update->scope;
+	u16 expected = mpam_binding_intpartid(update->old);
+	u16 target = mpam_binding_intpartid(update->target);
 	struct mpam_msc *msc;
 
+	if (!update->target)
+		target = mpam_retired_intpartid(reqpartid);
+
 	list_for_each_entry_srcu(msc, mscs, all_msc_list,
 				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
 		struct mpam_map_change *change;
@@ -3272,6 +3300,8 @@ static int mpam_snapshot_policy_maps(struct mpam_component *scope,
 
 		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
 			continue;
+		if (!mpam_msc_is_online(msc))
+			continue;
 		if (reqpartid > msc->partid_max)
 			return -EINVAL;
 
@@ -3280,29 +3310,34 @@ static int mpam_snapshot_policy_maps(struct mpam_component *scope,
 			return -ENOMEM;
 
 		change->msc = msc;
+		change->scope = scope;
+		change->target_intpartid = target;
 		list_add_tail(&change->list, changes);
 		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
 					     false);
 		if (ret)
 			return ret;
+		if (update->old && change->old_intpartid != expected) {
+			scope->policy_mapping_failed = true;
+			return -EIO;
+		}
 	}
 
-	return list_empty(changes) ? -ENODEV : 0;
+	return 0;
 }
 
-static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
-				   u16 intpartid, struct list_head *changes)
+static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 {
 	struct mpam_map_change *change;
 	int ret;
 
 	list_for_each_entry(change, changes, list) {
-		if (change->old_intpartid == intpartid)
+		if (change->old_intpartid == change->target_intpartid)
 			continue;
 
 		change->attempted = true;
-		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
-					     true);
+		ret = mpam_access_policy_map(change->msc, reqpartid,
+					     &change->target_intpartid, true);
 		if (ret)
 			goto restore;
 	}
@@ -3315,121 +3350,159 @@ static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
 		if (!change->attempted)
 			continue;
 		if (mpam_access_policy_map(change->msc, reqpartid,
-					   &change->old_intpartid, true))
-			scope->policy_mapping_failed = true;
+					   &change->old_intpartid, true)) {
+			change->scope->policy_mapping_failed = true;
+			ret = -EIO;
+		}
 	}
 
-	return scope->policy_mapping_failed ? -EIO : ret;
+	return ret;
 }
 
-static int mpam_change_policy_scope(struct mpam_component *comp, u16 reqpartid,
-				    struct mpam_policy *policy, bool unbind,
-				    struct list_head *mscs)
+static int mpam_prepare_policy_maps(u16 reqpartid,
+				    const struct mpam_policy_selection *selection,
+				    unsigned int count, bool unbind,
+				    struct list_head *mscs,
+				    struct mpam_map_update *updates,
+				    struct list_head *changes)
 {
-	struct mpam_component *scope = comp->partid_scope;
-	struct mpam_map_change *change, *tmp;
-	struct mpam_policy *previous;
-	void *old, *target;
-	u16 intpartid;
+	unsigned int i, j;
 	int ret;
-	LIST_HEAD(changes);
 
-	if (!scope || !scope->scope_nr_intpartids)
-		return -EOPNOTSUPP;
-	if (!reqpartid || (policy && policy->scope != scope))
-		return -EINVAL;
+	for (i = 0; i < count; i++) {
+		struct mpam_component *scope = selection[i].comp->partid_scope;
+		struct mpam_policy *policy = selection[i].policy;
+		struct mpam_map_update *update = &updates[i];
 
-	guard(mutex)(&scope->policy_lock);
-	if (scope->policy_mapping_failed)
-		return -EIO;
-	if (policy && list_empty(&policy->configs))
-		return -EINVAL;
+		if (!scope || !scope->scope_nr_intpartids)
+			return -EOPNOTSUPP;
+		if (scope->policy_mapping_failed)
+			return -EIO;
+		if (policy && (unbind || policy->scope != scope ||
+			       list_empty(&policy->configs)))
+			return -EINVAL;
 
-	/*
-	 * A live group selecting the default is tracked for replay. A
-	 * retired group restores its unused mapping without a replay record.
-	 */
-	target = policy;
-	if (!policy && !unbind)
-		target = xa_mk_value(0);
+		update->scope = scope;
+		update->target = policy;
+		if (!policy && !unbind)
+			update->target = xa_mk_value(0);
 
-	old = xa_load(&scope->policy_bindings, reqpartid);
-	if (old == target)
-		return 0;
-	previous = xa_is_value(old) ? NULL : old;
+		for (j = 0; j < i; j++) {
+			if (updates[j].scope != scope)
+				continue;
+			if (updates[j].target != update->target)
+				return -EINVAL;
+			break;
+		}
+		if (j < i)
+			continue;
 
-	/* Reserve metadata before touching registers. */
-	if (target) {
-		ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+		update->old = xa_load(&scope->policy_bindings, reqpartid);
+		if (update->old == update->target)
+			continue;
+
+		/* Reserve metadata before touching any of the mapping tables. */
+		if (update->target) {
+			ret = xa_reserve(&scope->policy_bindings, reqpartid,
+					 GFP_KERNEL);
+			if (ret)
+				return ret;
+		}
+		update->prepared = true;
+		ret = mpam_snapshot_policy_maps(update, mscs, reqpartid, changes);
 		if (ret)
 			return ret;
 	}
 
-	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
-	if (ret)
-		goto release;
+	return 0;
+}
 
-	if (old) {
-		u16 expected = previous ? previous->intpartid : 0;
+static void mpam_publish_policy_binding(struct mpam_map_update *update,
+					u16 reqpartid)
+{
+	struct mpam_policy *old = mpam_binding_policy(update->old);
+	struct mpam_policy *new = mpam_binding_policy(update->target);
 
-		list_for_each_entry(change, &changes, list) {
-			if (change->old_intpartid != expected) {
-				scope->policy_mapping_failed = true;
-				ret = -EIO;
-				goto release;
-			}
-		}
-	}
+	xa_store(&update->scope->policy_bindings, reqpartid, update->target,
+		 GFP_NOWAIT);
+	if (old)
+		old->nr_bindings--;
+	if (new)
+		new->nr_bindings++;
+}
 
-	if (unbind)
-		intpartid = mpam_retired_intpartid(reqpartid);
-	else
-		intpartid = policy ? policy->intpartid : 0;
+static int mpam_change_policy_scopes(u16 reqpartid,
+				     const struct mpam_policy_selection *selection,
+				     unsigned int count, bool unbind,
+				     struct list_head *mscs)
+{
+	struct mpam_map_change *change, *tmp;
+	struct mpam_map_update *updates;
+	LIST_HEAD(changes);
+	unsigned int i;
+	int ret;
 
-	ret = mpam_commit_policy_maps(scope, reqpartid, intpartid, &changes);
-	if (ret)
-		goto release;
-
-	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
-	if (previous)
-		previous->nr_bindings--;
-	if (policy)
-		policy->nr_bindings++;
-	goto free;
-
-release:
-	xa_release(&scope->policy_bindings, reqpartid);
-free:
+	if (!reqpartid)
+		return -EINVAL;
+	if (!count)
+		return 0;
+
+	updates = kcalloc(count, sizeof(*updates), GFP_KERNEL);
+	if (!updates)
+		return -ENOMEM;
+
+	guard(mutex)(&mpam_policy_lock);
+	ret = mpam_prepare_policy_maps(reqpartid, selection, count, unbind, mscs,
+				       updates, &changes);
+	if (!ret)
+		ret = mpam_commit_policy_maps(reqpartid, &changes);
+
+	for (i = 0; i < count; i++) {
+		struct mpam_map_update *update = &updates[i];
+
+		if (!update->prepared)
+			continue;
+
+		if (ret)
+			xa_release(&update->scope->policy_bindings, reqpartid);
+		else
+			mpam_publish_policy_binding(update, reqpartid);
+	}
 	list_for_each_entry_safe(change, tmp, &changes, list) {
 		list_del(&change->list);
 		kfree(change);
 	}
+	kfree(updates);
 	return ret;
 }
 
-static int mpam_change_policy_binding(struct mpam_component *comp,
-				      u16 reqpartid, struct mpam_policy *policy,
-				      bool unbind)
+int mpam_change_policy_bindings(u16 reqpartid,
+				const struct mpam_policy_selection *selection,
+				unsigned int nr_selections, bool unbind)
 {
 	lockdep_assert_cpus_held();
 	if (!mpam_is_enabled())
 		return -EIO;
 
 	guard(srcu)(&mpam_srcu);
-	return mpam_change_policy_scope(comp, reqpartid, policy, unbind,
-					&mpam_all_msc);
+	return mpam_change_policy_scopes(reqpartid, selection, nr_selections,
+					 unbind, &mpam_all_msc);
 }
 
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy)
 {
-	return mpam_change_policy_binding(comp, reqpartid, policy, false);
+	struct mpam_policy_selection selection = { .comp = comp, .policy = policy };
+
+	return mpam_change_policy_bindings(reqpartid, &selection, 1, false);
 }
 
 /* The caller has moved the CPUs and tasks off this request PARTID. */
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
 {
-	return mpam_change_policy_binding(comp, reqpartid, NULL, true);
+	struct mpam_policy_selection selection = { .comp = comp };
+
+	return mpam_change_policy_bindings(reqpartid, &selection, 1, true);
 }
 
 static char *mpam_errcode_names[16] = {
@@ -4026,7 +4099,7 @@ static int mpam_replay_policy_controls(struct mpam_msc_ris *ris)
 	u16 legacy_max = mpam_legacy_partid_max();
 	int ret;
 
-	lockdep_assert_held(&scope->policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 	for (u32 intpartid = 0; intpartid < ris->nr_intpartids; intpartid++) {
 		struct mpam_config *cfg = &reset_cfg;
 
@@ -4063,18 +4136,15 @@ static int mpam_replay_policy_bindings(struct mpam_msc *msc,
 	u16 legacy_max = mpam_legacy_partid_max();
 	int ret;
 
-	lockdep_assert_held(&scope->policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 
 	/* Unbound extended request IDs use the default entry. */
 	for (u32 reqpartid = 0; reqpartid <= reqpartid_max; reqpartid++) {
 		void *binding = xa_load(&scope->policy_bindings, reqpartid);
 		u16 target = reqpartid <= legacy_max ? reqpartid : 0;
 
-		if (binding) {
-			struct mpam_policy *policy = xa_is_value(binding) ? NULL : binding;
-
-			target = policy ? policy->intpartid : 0;
-		}
+		if (binding)
+			target = mpam_binding_intpartid(binding);
 		ret = mpam_access_policy_map(msc, reqpartid, &target, true);
 		if (ret)
 			return ret;
@@ -4096,7 +4166,7 @@ static bool mpam_replay_msc_policies(struct mpam_msc *msc)
 	if (scope->scope_nr_intpartids <= 1)
 		return false;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed) {
 		ret = -EIO;
 		goto fail;
@@ -4190,7 +4260,7 @@ static int mpam_configure_policy_scope(struct mpam_policy *policy,
 	if (comp->partid_scope != scope)
 		return -EINVAL;
 
-	guard(mutex)(&scope->policy_lock);
+	guard(mutex)(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
 	if (list_empty(&policy->configs))
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 3c87051c5..a9f019be7 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -381,6 +381,11 @@ struct mpam_policy {
 	unsigned int		nr_bindings;
 };
 
+struct mpam_policy_selection {
+	struct mpam_component	*comp;
+	struct mpam_policy	*policy;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -391,8 +396,7 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
-	/* Serializes entry ownership and binding changes in this scope. */
-	struct mutex		policy_lock;
+	/* Protected by mpam_policy_lock. */
 	struct xarray		policies;
 	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
@@ -543,6 +547,9 @@ int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
+int mpam_change_policy_bindings(u16 reqpartid,
+				const struct mpam_policy_selection *selection,
+				unsigned int nr_selections, bool unbind);
 int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
 			  const struct mpam_config *cfg);
 
-- 
2.39.2 (Apple Git-143)

