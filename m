Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997379;
	b=Smss0F37SFIJ3k67CbdYcaL+F0excdlXai+ZErRP0OF41mjGMj0Of4xk6qtTRJ8XdIPK
	 5uMqpmhVMBcRefLffPgsdMKbrncapLAHEnYUj8mL6trg5N4vAFuET29ZV3jU5fEi6Cunu
	 Y1SCXhBaPGAc2vnIAw8wu/J47YTaLFrju7/NGZ62vTKXQ3Ohqnba42Wrtk5abqFplU0kl
	 /2WOrA+7UBfG09szqVNdHtqcCpQ5diHkn4M6r9JRvLweEJduCfFZLn7RBljyWaD3GHqr+
	 EFgj5S+Go2KAejLyE6DgrkFV0kEUcE+01FyejM2YPGqbQ+qmbrRf0D8ZjUoEhblf+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
	b=wbSVfzxViA8TGTv3fqHvKppldI573XjBryezZkwNGmU5bb/9rstm1jGXN9Ij8XtGOTPK
	 oGFERbuIA9AHt1SnumHrMeByyMjIQRCkLB8eSnV8vj693ZUvpX4WMdnj2HrtB/hPooYxj
	 wYS59ILxcSUJwymc7kCh4mdBeVsBcp77Dfgi6DZRWet7bx8OX/MTwquDLbAse3TJ0ukVu
	 BdRJhCJ5KTcmnv2vcn7LOaLxjQpl5jspzPNa5lKV7xTT5yLFrbSX/Q/jeSuGvL0LGosKS
	 axXfw8oM7tka5HZyy60+BP57gN5jUkLm504Oui5bHOvjpVLLec1KGqIE9W86r2PcBAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W48Wu7bc;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD79A606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD79A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W48Wu7bc
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f721f49a7eso8985485ad.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997377; x=1798602177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=W48Wu7bcaVtvZYCt99wSD6XLzSUtm7F+YFQFHCa7jm603LBlqq+5GFrCyeorpf0gr7
         GTRpWggcy68ghm5V9Rxgi/mWyHCIU0wugtQ01nT2KBW/JYw842sW8i8GuE0DvhKGeo1S
         MBKIz7gLiHn/sO6zNgrUdYqwDuVUZhcx3708PXUVq1akKnGr4+fQGseZAx7FsST6slAK
         qwY2uuBc9IXyZ8coINi8PGHzZ3ctEhKd/+LFuH2ga66TlIBBaoHwTa4hhHsf6smbbue4
         QuSWcO/hVXBNURqTeersj1HX3o7ek+MM31UvJlzOJj04NTQoMlbugAZI3eRlPRjOG7qa
         G+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997377; x=1798602177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=Ott1qEY7jID5dI1xB+Lfw8qf073Ieg0gJCfKAaOphH9nrNCD9NMY/ZGz8uEH3A7lMf
         wYi0FT1FQ471Y51WQqvLOgH8CVL0Kc6bdsCsHZYClBGzsn9ZfoIpn0pJW63Qm2g0Bu7w
         CGhkU/BA3fFn1dLCiu9RkWJDAuydfNm7RARpL6IlG1k+OJ20RW7PKikhmNdixZgBRZeX
         EBfiOyVXuWouBOl/QlD+pmLFBu3rLNF25RAy1o41X0DKVDISyawSZD/2sxD8sd/bmXER
         oshr7q1T05ZpdpWXD3lR4breggSgmY11hyUfGmW5O4kJScQ7BCp14bGT0GqqeSWmmh8x
         7hxg==
X-Forwarded-Encrypted: i=1; AL+hErFmCpAIMalHF1oCgfuIguMA8nzKXc5rUfhmFnBthsSRYSbzhwL51kj2b2XvT4AdwIGq2fD+oLFhZQ++oVsjv0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU/ychDbtkmXTFJIOt0mtdIAOpAvHoUh4TmUamCO+jfwFWyebO
	OuPDCHvhdy6Lu0U+Z3dWMp/n6CAlHHS3oYhuDeqVGRVJw4zm8yz+SNsFf0B9IokilG0=
X-Gm-Gg: AZFdTZfE01mZND927mKwRtJ+ixWXpGGTcj6aI+gr+2FUzxVpN3S6uCrDqFk1fhxHLSb
	NpakLMamOeOZF5U6wUr49lpJFpSPGeKiIsVqCcgLI7Uih1aTPr7yosPeKmPesIAYPnE4knqWPoM
	MAyj+UHSW6Fs2RpLUZvCsX9M4YCxpMGewQfn4SKZT7nWaMv/PFXUC0xrr4416/Yi2Dez8LI6j9/
	d6Cpc2bWir4DExoTqbO7J/wiDJhSqG2Bm7XqVxzjtMNHpVc0C1F3NRKCnOE90u/UMBqr7p6dwct
	rhEDRhrtxJqXQCJTv/khYOn1+dFcoS/W6aMfYzX4PJoxzVbUIXSOCDPBEQwZK+vQLjUhlYTmYMS
	m1NTc0ChZsAY3oq3MIwqd9d9bKaM3OKmO71AlWFKND78CKdfSGoqHL897ZsO9R2g3AyO0EyqHJt
	ugpMw2sMw3DbCbrJ4bFp0DyaTGBR41CSGpxRInz5wB6OTGbBvyCGjbL1xftGDOBUhK8E+V6pAue
	W8xWQKOgXllqnY/lDMznGrxnXeKK0fgJQGdqa2MudGNho9/cYLwxkujatxTD48ZpM9bG91MqtJA
	dZLhd7WFcNfLRH0RIPmP9Mzz+K0DbLjFZWAwYRjTkfyh6Y00FYjQmxogET87wfD7SGmLvuroBXb
	EyG8Q+DbKEvDAmw==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr30474765ad.23.1797997376987;
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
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
Subject: [RFC PATCH v2 21/25] arm_mpam: Wire up named resctrl allocation policies
Date: Wed, 23 Dec 2026 11:39:16 +0800
Message-Id: <20261223033920.69380-22-cuiyunhui@bytedance.com>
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

Policy groups can share an internal entry while monitoring still uses
request PARTIDs. Connect named resctrl policies to MPAM and make the
full request range on a policy mount available for monitoring.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_resctrl.c | 274 ++++++++++++++++++++++++++++++++-
 1 file changed, 273 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 1e79b03e3..998120940 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -291,7 +291,7 @@ u32 resctrl_arch_get_num_closid(struct rdt_resource *ignored)
 
 u32 resctrl_arch_system_num_rmid_idx(void)
 {
-	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
+	return (mpam_pmg_max + 1) * (mpam_policy_partid_max + 1);
 }
 
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
@@ -1919,6 +1919,276 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 	}
 }
 
+static bool mpam_policy_scope_usable(struct mpam_component *comp)
+{
+	return comp->partid_scope && comp->partid_scope->scope_nr_intpartids > 1;
+}
+
+static bool mpam_resctrl_policy_supports_domain(struct rdt_resource *r,
+						struct rdt_ctrl_domain *d)
+{
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+
+	return mpam_policy_scope_usable(dom->ctrl_comp);
+}
+
+static int mpam_resctrl_policy_scopes(struct mpam_policy_selection **scopes)
+{
+	struct mpam_policy_selection *list;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	unsigned int count = 0, i = 0;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				count++;
+
+	if (!count)
+		return -EOPNOTSUPP;
+	list = kcalloc(count, sizeof(*list), GFP_KERNEL);
+	if (!list)
+		return -ENOMEM;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				list[i++].comp = comp;
+	*scopes = list;
+	return count;
+}
+
+static struct mpam_component *mpam_resctrl_policy_component(struct rdt_resource *r,
+							    u32 domain_id)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_component *comp;
+	struct rdt_domain_hdr *hdr;
+
+	hdr = resctrl_find_domain(&r->ctrl_domains, domain_id, NULL);
+	if (hdr)
+		return container_of(hdr, struct mpam_resctrl_dom,
+				    resctrl_ctrl_dom.hdr)->ctrl_comp;
+
+	/*
+	 * Memory-controller MBA is exposed only when its domain spans all
+	 * CPUs, so it stays in ctrl_domains during CPU hotplug. Cache
+	 * domains use the component ID and can be resolved after removal
+	 * from ctrl_domains.
+	 */
+	if (res->class->type != MPAM_CLASS_CACHE)
+		return NULL;
+
+	list_for_each_entry_srcu(comp, &res->class->components, class_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		if (comp->comp_id == domain_id)
+			return comp;
+	return NULL;
+}
+
+static int mpam_resctrl_policy_prepare(const struct resctrl_policy_update *update,
+				       const struct mpam_policy_selection *scopes,
+				       unsigned int count,
+				       struct mpam_policy_selection *selection)
+{
+	struct mpam_policy_control *controls __free(kfree) = NULL;
+	unsigned int i;
+	int ret;
+
+	if (!update->closid || update->closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	if (update->num_controls) {
+		controls = kcalloc(update->num_controls, sizeof(*controls), GFP_KERNEL);
+		if (!controls)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < update->num_controls; i++) {
+		const struct resctrl_policy_control *control = &update->controls[i];
+		struct mpam_component *comp;
+
+		comp = mpam_resctrl_policy_component(control->res, control->domain_id);
+		if (!comp || !mpam_policy_scope_usable(comp))
+			return -EOPNOTSUPP;
+		controls[i].comp = comp;
+		ret = mpam_control_config(control->res, control->value, &controls[i].cfg);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < count; i++) {
+		struct mpam_policy *entry;
+
+		entry = mpam_get_shared_policy(scopes[i].comp, controls,
+					       update->num_controls);
+		if (IS_ERR(entry))
+			return PTR_ERR(entry);
+		selection[i].comp = scopes[i].comp;
+		selection[i].policy = entry;
+	}
+
+	return 0;
+}
+
+static int mpam_resctrl_policy_apply(const struct resctrl_policy_update *updates,
+				     unsigned int groups)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy_selection *selection __free(kfree) = NULL;
+	struct mpam_policy_binding *bindings __free(kfree) = NULL;
+	unsigned int i;
+	int count, ret;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	bindings = kcalloc(groups, sizeof(*bindings), GFP_KERNEL);
+	selection = kcalloc(array_size(groups, count), sizeof(*selection), GFP_KERNEL);
+	if (!bindings || !selection)
+		return -ENOMEM;
+
+	ret = 0;
+	for (i = 0; i < groups; i++) {
+		struct mpam_policy_selection *group = &selection[(size_t)i * count];
+
+		ret = mpam_resctrl_policy_prepare(&updates[i], scopes, count, group);
+		if (ret)
+			break;
+
+		bindings[i].reqpartid = updates[i].closid;
+		bindings[i].selection = group;
+		bindings[i].count = count;
+	}
+	if (!ret)
+		ret = mpam_change_policy_batch(bindings, groups);
+	for (i = 0; i < count; i++)
+		mpam_free_unused_policies(scopes[i].comp);
+	return ret;
+}
+
+static int mpam_resctrl_policy_init(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_config cfg = {};
+	int i, count, ret;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	if (private) {
+		for (i = 0; i < count; i++) {
+			struct mpam_policy *policy = mpam_alloc_policy(scopes[i].comp);
+
+			if (IS_ERR(policy)) {
+				ret = PTR_ERR(policy);
+				goto free_private;
+			}
+			scopes[i].policy = policy;
+			ret = mpam_configure_policy(policy, scopes[i].comp, &cfg);
+			if (ret)
+				goto free_private;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, false);
+	if (!ret)
+		return 0;
+free_private:
+	for (i = 0; i < count; i++)
+		if (scopes[i].policy)
+			mpam_free_policy(scopes[i].policy);
+	return ret;
+}
+
+static int mpam_resctrl_policy_retire(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy **entries __free(kfree) = NULL;
+	int count, i, ret, err = 0;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+	if (private) {
+		entries = kcalloc(count, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		for (i = 0; i < count; i++) {
+			ret = mpam_lookup_policy(scopes[i].comp, closid, &entries[i]);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, true);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < count; i++) {
+		if (!private) {
+			mpam_free_unused_policies(scopes[i].comp);
+		} else if (entries[i]) {
+			ret = mpam_free_policy(entries[i]);
+			if (ret && !err)
+				err = ret;
+		}
+	}
+	return err;
+}
+
+static u32 mpam_resctrl_policy_num_closid(void)
+{
+	return mpam_policy_partid_max + 1;
+}
+
+static int mpam_policy_enter(void)
+{
+	struct rdt_resource *l3 = &mpam_resctrl_controls[RDT_RESOURCE_L3].resctrl_res;
+	u32 num_closid = 1;
+
+	if (resctrl_arch_alloc_capable())
+		num_closid = mpam_policy_partid_max + 1;
+
+	l3->mon.num_rmid = (mpam_pmg_max + 1) * num_closid;
+	return 0;
+}
+
+static int mpam_policy_leave(void)
+{
+	mpam_resctrl_set_num_rmid();
+	return 0;
+}
+
+static const struct resctrl_policy_ops mpam_policy_ops = {
+	.supports_domain	= mpam_resctrl_policy_supports_domain,
+	.enter			= mpam_policy_enter,
+	.leave			= mpam_policy_leave,
+	.num_closid		= mpam_resctrl_policy_num_closid,
+	.init			= mpam_resctrl_policy_init,
+	.apply			= mpam_resctrl_policy_apply,
+	.retire			= mpam_resctrl_policy_retire,
+	.disable		= mpam_policy_disable,
+	.get_config		= mpam_get_config,
+};
+
 int mpam_resctrl_setup(void)
 {
 	int err = 0;
@@ -1950,6 +2220,8 @@ int mpam_resctrl_setup(void)
 			pr_debug("Failed to initialise rid %u\n", rid);
 			goto internal_error;
 		}
+		if (res->resctrl_res.alloc_capable)
+			res->resctrl_res.policy_ops = &mpam_policy_ops;
 	}
 
 	/* Find some classes to use for monitors */
-- 
2.39.2 (Apple Git-143)

