Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997223;
	b=5eP0X0jwzqyfh7fg2MaS/OQkw5vtCOzcncD7FnVHSa5iCuC8X9McR8rY4B3tdoj+qXOZ
	 ADv8MIssJRTz3yuMp/8r49yOFe11toaH5vq7Xz9IAQ8tY9l++3Lc4Xkh5ItheDOJQT2sH
	 1fc7noiDuPlS47aq7SrsfjmLN75QwdA1WCd0wNRYf1u8XjDoRIG1zWLMK9v9tKs0ZL6YY
	 OX+WgU57nV1fTC2RqoDe95FzfBas/0fO88Zd6xAIRNab0dQkaU3f6s651iEivffd2li0T
	 XqAiwI39HS4dpImc1yv+sG0B2mNCmRspB/yEEWxps/5aro7pH3F117R9jVVOtVqp26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
	b=3MnW13ZhqObHQYpeULosfzTdNlHGv8ZbLtMLu3VdjtN0QC0GwTKf0tLbypyTw3CgCJqb
	 KfVhLC+B3yUVl70jxuilR9Aj+8XddhJzkDM/FxfJL9aGENBkR2kCzvBiDO5bUg+ZyWhv0
	 k0b7U3DutJHGMFgsMLLn/ObT5yJ+smqcQu/a010yG8TTMq5o7wPtL0jifJ+RgOHT7vgak
	 GszwGvTUTWhyfULTCq3IIKlAQNU9/puhWOMFWdP0KQQ8v9Tu+xFjRrpiLZEGlAiL/e6/z
	 drhmEtTZ/Lki3MkIVSPi7HK2RAmMMZDdOd7zQ2l/I8w42HSD5OZxTHTVpJiOw7qA65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ccu8IhN9;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F21C606A33C
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F21C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ccu8IhN9
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso750454a91.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997223; x=1798602023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=Ccu8IhN90urZSEpvCnR4fvcKfdG76mTSb+b361CzidN28Mm7oznZVuqbMBi5cXqRGy
         iUXH4aKfZt25wJwJ5Wmzo3YJDD0ciwIUqCHKwkCJpnG7Z+rsVsbnDh5Y7xd1jrGDsRaW
         CfuuzvYN+Mt/B8/qTCBZuGy1C3wQUxBdpFjVcVMJcy9Y5M8DPWOu4n2fW1yk6ristTSx
         aMFa7OOY8PuwgsmBtMsTAwyzCPPf68jpdBgv6Q7ejFwsKLHVY1gs+MRa7nVQZE1kgvwo
         DXMEjukJwoOE6bElph7LeiMgwoW39dRPh/VKxO71Dj0lOpuENM3ihRMvdoNZHkFlM+Oy
         pU/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997223; x=1798602023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=oweDKSClyek6NGnUQyaDO5TiyD2BALuuqI4CGuo390SCgQJHLaWu2TEMIYnpgN4XEf
         NZVz29UPwzrHGyY9fpQyAfRwekFnviY1bngsqeugbgtztaKfsjfz/0xSHC7dVWtQjmcs
         lJ68UHRMNB4Wg2XZdWb5NSFoCzX68m2zsh7upIIK+am1I5SnjtZsE0R2mDQKH5ciZpQw
         iQYrRI5fWdEHdgk3CooZk5EpjPDQr3GQ7EvwUr5Z+RJZT4MiL5dz8MDsUzJUOngO8YRr
         KxhsAqJt73sOH7drBRD3upvNUbvD2hGtfkewLKmcjUdp0RS/sOF28Sqood/iChwzWdAE
         kkVA==
X-Forwarded-Encrypted: i=1; AL+hErF4vQsmZedwZKNcKp0JjzqyFSFMiD2aaZHv9lBu0ZRWa4ICwIaTXCwrROc0ostjyoJJDq/NmJl7MjmoToT5QBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFES+T4lnelBTntwzE2IEOKvQJvWzBIilhe4vJ5fL5bo+KwU+gh
	ibtYcUjIzHEBzedeBXzJiXTR4nvAi2piKmYhu4p3oUD9epugy50/3nmpGWX71RAJu1k=
X-Gm-Gg: AZFdTZcMK7VlU8iFFwuMNHzMxgepCtg6b/PZivaXDWEAk56OT60zPFxDD38lIQGFg0S
	mBbudGuxtsYhdDHj9k2Oo6bmduNqpjSBlKG5GER4qR5iPB2HAaolYIuDXUXebknif4b2AmGdAqd
	lAuHKhCmZ2nMaJ2RowFHlKwOLwSgemNTN0DKKMt/Mva3ZTr93XNMVKCFy4qqQyEfhSU+mjTx8/K
	Cz7QgAJOLv2Kl2nhIhOsGI/xgvFiOaBWHJDTdwUe90YJaXlgr8eeV6WYMfAzCmml5u57v1lEKve
	g3VNw0mMQrzzW6BoBEbFGfm3+9spRFIdnbt1ve6IQ8Js55G7Ka4+NmTiL/jRFXiJzfzICPec+tZ
	/fhocnL+uc7gIwXJ9wSEWZqysenmlpfpjhfjLjvJXuBgwuxRjnynVDFvIJ4JmA2kju+4bCUyHXd
	mrI/UPjMfzYXp9LwVlJ3lWvsD02P6qWpTrjDDiPVYcYXjGkPIufW7ldv4GZZHaJHmwz5LM18rTp
	lXc4WVsJpr/LKaaik/p3Aq3sBui8ijeBa3xewwe7P0oaYwb8rymcCTTC+wJr7Gr5lWiDBNPZI0Z
	2G53X0xe0RN/O0kwew8+OuRNu3cJ8Co5XePSnch3IGA64v3lnI2euB3RhOywR8EaLlcbsZx8sNI
	/WAoLj78Vou2z
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3bbbb6bbedamr3362632a91.57.1797997222654;
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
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
Subject: [RFC PATCH v2 05/25] resctrl: Support named policies on direct-indexed hardware
Date: Wed, 23 Dec 2026 11:39:00 +0800
Message-Id: <20261223033920.69380-6-cuiyunhui@bytedance.com>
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

Named policies also let users manage common settings on hardware where a
CLOSID directly selects its allocation. Apply the selected settings at
each group's existing CLOSID.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h   |   1 +
 fs/resctrl/policy.c     | 214 ++++++++++++++++++++++++++++++++++++++--
 fs/resctrl/rdtgroup.c   |   5 +-
 include/linux/resctrl.h |   4 +-
 4 files changed, 213 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index f98e88bc5..69963fee4 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -332,6 +332,7 @@ int resctrl_policy_init_group(struct rdtgroup *group, bool managed);
 int resctrl_policy_retire_group(struct rdtgroup *group);
 int resctrl_policy_add_group_files(struct rdtgroup *group);
 int resctrl_policy_add_info(struct kernfs_node *info);
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 4ad894e7c..42240bf80 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -33,6 +33,152 @@ static const struct resctrl_policy_ops *policy_ops;
 static bool policy_cleanup_failed;
 static struct kernfs_node *policies_dir, *policy_groups_dir;
 
+struct resctrl_direct_change {
+	struct list_head	list;
+	struct rdt_resource	*res;
+	struct rdt_ctrl_domain	*domain;
+	u32			closid;
+	u32			old_value;
+	u32			new_value;
+	bool			attempted;
+};
+
+static bool resctrl_direct_policy_supports_domain(struct rdt_resource *r,
+						  struct rdt_ctrl_domain *d)
+{
+	return r->alloc_capable;
+}
+
+static u32 resctrl_direct_policy_num_closid(void)
+{
+	struct resctrl_schema *s;
+	u32 limit = U32_MAX;
+
+	list_for_each_entry(s, &resctrl_schema_all, list)
+		limit = min(limit, s->num_closid);
+	return limit == U32_MAX ? 0 : limit;
+}
+
+static const struct resctrl_policy_control *
+resctrl_direct_find_control(const struct resctrl_policy_control *controls,
+			    unsigned int count, struct rdt_resource *r,
+			    struct rdt_ctrl_domain *d)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		if (controls[i].res == r && controls[i].domain_id == d->hdr.id)
+			return &controls[i];
+	return NULL;
+}
+
+static int resctrl_direct_policy_prepare(const struct resctrl_policy_update *update,
+					 struct list_head *changes)
+{
+	struct resctrl_schema *s;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		struct rdt_ctrl_domain *d;
+		struct rdt_resource *r = s->res;
+
+		list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held()) {
+			const struct resctrl_policy_control *control;
+			struct resctrl_direct_change *change;
+			u32 old, value;
+
+			control = resctrl_direct_find_control(update->controls,
+							      update->num_controls, r, d);
+			value = control ? control->value :
+				resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+			old = resctrl_arch_get_config(r, d, update->closid, CDP_NONE);
+			if (old == value)
+				continue;
+
+			change = kzalloc_obj(*change);
+			if (!change)
+				return -ENOMEM;
+			change->res = r;
+			change->domain = d;
+			change->closid = update->closid;
+			change->old_value = old;
+			change->new_value = value;
+			list_add_tail(&change->list, changes);
+		}
+	}
+	return 0;
+}
+
+static int resctrl_direct_write(struct resctrl_direct_change *change, u32 value)
+{
+	struct resctrl_staged_config *staged = &change->domain->staged_config[CDP_NONE];
+	struct resctrl_staged_config saved = *staged;
+	int ret;
+
+	/* Use the architecture's normal domain programming and CPU selection. */
+	staged->new_ctrl = value;
+	staged->have_new_ctrl = true;
+	ret = resctrl_arch_update_domains(change->res, change->closid);
+	*staged = saved;
+	return ret;
+}
+
+static int resctrl_direct_policy_apply(const struct resctrl_policy_update *updates,
+				       unsigned int count)
+{
+	struct resctrl_direct_change *change, *tmp;
+	LIST_HEAD(changes);
+	unsigned int i;
+	int ret = 0;
+
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	for (i = 0; i < count; i++) {
+		ret = resctrl_direct_policy_prepare(&updates[i], &changes);
+		if (ret)
+			goto free;
+	}
+
+	list_for_each_entry(change, &changes, list) {
+		change->attempted = true;
+		ret = resctrl_direct_write(change, change->new_value);
+		if (ret)
+			break;
+	}
+
+	if (ret) {
+		list_for_each_entry_reverse(change, &changes, list)
+			if (change->attempted &&
+			    resctrl_direct_write(change, change->old_value))
+				policy_cleanup_failed = true;
+		if (policy_cleanup_failed)
+			ret = -EIO;
+	}
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+static int resctrl_direct_policy_init(u32 closid, bool private)
+{
+	const struct resctrl_policy_update update = { .closid = closid };
+
+	if (policy_cleanup_failed)
+		return -EIO;
+	return private ? 0 : resctrl_direct_policy_apply(&update, 1);
+}
+
+static const struct resctrl_policy_ops resctrl_direct_policy_ops = {
+	.supports_domain	= resctrl_direct_policy_supports_domain,
+	.num_closid		= resctrl_direct_policy_num_closid,
+	.init			= resctrl_direct_policy_init,
+	.apply			= resctrl_direct_policy_apply,
+};
+
 bool resctrl_policy_active(void)
 {
 	return !!READ_ONCE(policy_ops);
@@ -51,7 +197,9 @@ bool resctrl_policy_managed(struct rdtgroup *group)
 
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+	return policy_ops &&
+	       (policy_ops == &resctrl_direct_policy_ops || r->policy_ops == policy_ops) &&
+	       policy_ops->supports_domain(r, d);
 }
 
 u32 resctrl_policy_request_count(void)
@@ -74,19 +222,20 @@ static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
 {
 	struct resctrl_schema *s;
 	struct rdt_ctrl_domain *d;
+	bool direct = false;
 
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		const struct resctrl_policy_ops *ops = s->res->policy_ops;
 
-		if (!ops)
-			continue;
 		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
-					lockdep_is_cpus_held())
-			if (ops->supports_domain(s->res, d))
+					lockdep_is_cpus_held()) {
+			if (ops && ops->supports_domain(s->res, d))
 				return ops;
+			direct |= resctrl_direct_policy_supports_domain(s->res, d);
+		}
 	}
 
-	return NULL;
+	return direct ? &resctrl_direct_policy_ops : NULL;
 }
 
 int resctrl_policy_setup(struct kernfs_node *root)
@@ -145,7 +294,10 @@ int resctrl_policy_retire_group(struct rdtgroup *group)
 	if (!state)
 		return 0;
 
-	ret = policy_ops->retire(group->closid, !state->managed);
+	if (policy_ops->retire)
+		ret = policy_ops->retire(group->closid, !state->managed);
+	else
+		ret = policy_cleanup_failed ? -EIO : 0;
 	if (ret) {
 		policy_cleanup_failed = true;
 		rdt_last_cmd_printf("Request ID %u quarantined: %d\n",
@@ -730,6 +882,52 @@ int resctrl_policy_add_info(struct kernfs_node *info)
 	return 0;
 }
 
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	struct resctrl_group_policy *state;
+	u32 default_value;
+	int ret = 0;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (policy_ops != &resctrl_direct_policy_ops || !r->alloc_capable)
+		return 0;
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	/* The architecture calls this while bringing up the domain's first CPU. */
+	migrate_disable();
+	if (!cpumask_test_cpu(smp_processor_id(), &d->hdr.cpu_mask)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	default_value = resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+	list_for_each_entry(state, &resctrl_policy_groups, list) {
+		u32 value = default_value;
+		unsigned int i;
+
+		if (!state->managed)
+			continue;
+		for (i = 0; i < state->num_selected; i++) {
+			struct resctrl_policy *policy = state->selected[i];
+			const struct resctrl_policy_control *control;
+
+			control = resctrl_direct_find_control(policy->controls,
+							      policy->num_controls, r, d);
+			if (control) {
+				value = control->value;
+				break;
+			}
+		}
+		ret = resctrl_arch_update_one(r, d, state->group->closid, CDP_NONE, value);
+		if (ret)
+			break;
+	}
+out:
+	migrate_enable();
+	return ret;
+}
+
 void resctrl_policy_teardown(void)
 {
 	struct resctrl_policy *policy, *tmp;
@@ -740,7 +938,7 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
-	if (policy_cleanup_failed)
+	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
 	kernfs_remove(policies_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 40382051c..ef61c7e8e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4730,11 +4730,12 @@ static int domain_setup_l3_mon_state(struct rdt_resource *r, struct rdt_l3_mon_d
 
 int resctrl_online_ctrl_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	int err = 0;
+	int err;
 
 	mutex_lock(&rdtgroup_mutex);
 
-	if (supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
+	err = resctrl_policy_online_domain(r, d);
+	if (!err && supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
 		/* RDT_RESOURCE_MBA is never mon_capable */
 		err = mba_sc_domain_allocate(r, d);
 	}
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 438bacc4b..084d45f80 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,7 +353,9 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
- * retire() runs once the group has no assigned tasks or CPUs.
+ * retire() runs once the group has no assigned tasks or CPUs. An optional
+ * retire() releases backend-only state. An optional disable() handles
+ * an unrecoverable retirement failure at teardown.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)

