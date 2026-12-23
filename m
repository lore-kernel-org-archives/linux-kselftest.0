Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997252;
	b=b3Yb0TxyxHMHY2S9kZsHzEBgoDWcjkkwm5jWf2ugvywnxgIEQ0TPo2zmw/VmQ3F3t61x
	 7pYT8nCcTlWrOP4CWfZ7aNAekrNF9whYYQHupuHrz2LhdPrq6bemvr1gqJjeek0kAQtiG
	 7k3B5bvajLD9CV5n5R4Zn9F+0BKJamLdC7/Xgh6zSM+M8X1uOlkWDXBD8jwu/rTzrPn82
	 9HtD75lXfb2G4OoaHQCk4ToRZTz2GylBZWvi3+pd4B7c1PfVe5487cXw0NZDbAfARG/kA
	 iQGpwwLjxKyEbgbGinFr71LbZe7J5HyJ/E+EToac4ZwCPlYgJ+6yMEnu1dh5/1V8uyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
	b=NuQkU4IJWShllemgGxAi5ZRxybemMEgNJc6XjwuEuSGr1pPKnl4x+Q9gY/7sEUJBsN7b
	 zLByITDtvxEPU9sgisaXNllIKp/xNQblNSs/miUCpgv9MvNtHOUZrC1DJGXp8U/Q/4X1P
	 ku2/1QUu9BC4dLz8MHA4hx/6bjqlc3M7sjR2kNKAcaMLTq4FHR/4cUKC91qtmSlecrNy7
	 tIOudNlZgzAGamXDy/pdFW3YScbRJgbQjQ4cyNbHP2r0TOKAcs5XjaI4dTiNbyNSZSNvx
	 nEyuPrvjK3L5Jx/ndn7186dXiBFjko0Oj0OR3mbYjDzSdRkx543uRLIX6YpOsYvCM1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XwSoy9Cc;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDD5606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XwSoy9Cc
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso867697a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997251; x=1798602051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=XwSoy9Cc61AAe1CLFO6gNLEL6x0fxnJQz6qu0TYQVc0XyNmD4oU7Wdsqu87hGL2fdH
         2TgVnFP8LPpSF7ft0/wwMB22fjJZ230mBNhZT6fcXiOfIwrx7YlygXX7BKlzH0gZv/AV
         AY+zKTSlsxEK3lQ6vNK7rqOI7qzC6ZnRdgkNwrmfpLYt+XIwWlmtCB4uOHk0lriiqUQX
         98gy3IQL746OWexkld200xkUXxa95Q9ycF24SR+PZMZUfkxYzbdnOn2+5eLRNN1nymJE
         wCQUekwQtZ+8ZTru9NMtTPa4PimsNFzJnG0AXKoilIKwQlC13lyRqf5+ceM8bC/RlN2m
         j4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997251; x=1798602051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=gUJ3Dj6JR5Hee7fv82xP0/Pot+nk0YSUySUmyta6uzo4MUPorwRF+vln/kYshkZCbD
         Tg8NtIaabnQQVF+6Eho8Al93mCO8G0d5xvlbhL2y3tprT2DlUS/+/R1hON88Lwd1pPdA
         qmnG+MHp6YA4XKVzXNw+ATiAqmWX1QbSyXqwEWdNgFn7dKArF1TZGNY2uiQQRBNkLAyB
         o5WLbR54kZRx3l9NXImzH5AG7UuiIG4hNqR6Tm2gpdqGm0tkjk73BugFl1Fc0Ko7+FIr
         P4vzfvAUCASKqjD/nmkz0XUp4T5gkT7SUhGHlPqT2BRcRU79jYe9PL1biuqqOhCF5TYx
         3o6A==
X-Forwarded-Encrypted: i=1; AL+hErFERY4JdXb+w7QVzCNeVh4yzcwHxzof1kS6Vx8B/dbCI4NMarSIF187veWk//g+B0rLKJeeTRjU1sCt8U+zBes=@vger.kernel.org
X-Gm-Message-State: AB4q+uHul2TvqOXQf749ZRXrzsRfPm0EsYnNDWJbPtxycQpGFDFBOcGA
	/6g5atf6EfmC6ekiKlDX69RaEdWf31fgf4FDHKLskllbHbspBkqieCOW0AKnozKfCdo=
X-Gm-Gg: AZFdTZfBBgg7wDDB+ZcWQXVczH47TWJgVV/YQx/erAwKCnvCzaiv6UjLhdMDYtBs0nF
	U7TbdlNie3wltBf8JAJLv4w296pCjQ9RVTVxDm78maJkkkz379KC1NntGsaYIlX2oV8j9Uyp0z7
	c+rHFuDuvfUTOnH7Azs2oWbyIMtkePnoTFJE4UNzzmORp2wv3LxinN9CXdaeN756zljwuEwMQnS
	b6TxpFEYFKCPG4qwS9LJM0hAdp6v49AvJSQJz57Ohkqg7T4zat3YtvPP518wlYMNkD018sQ+YS5
	rm8+T//J/Sg3G+ztP6UHwyHq+R2XHB9pV/sJ0l9NHircJBeD4sIk26C7ofwhoTAZ3FVlKH170g0
	ge/pZx19uGZjDQI3CFKD9UrKi5EFj+UDyq1MryLgt2/WlAzp60QkghDxqBzrRRhK6I9VaNt8Kbb
	ttcx90HqJYhp5PpAL0Tyc4sL5BSGJOg9HFeaW3WBT7FqvQSycka16B9dOT3TMuW+RxOR23ThdQY
	sldQBvTKz25eriFGnHd3Rh2zfpCqUkz6UNSQhr3VX6LhG+oaJqPLw3U8HT86xmRgt+q7qXkNge5
	MT+16V8wxe22k/CLTSRe9POY2yFtG6gex842PdhI/zJHKzbW5knmFE6LphdFbr980Nu6mhfIQpJ
	XtEngPzCcAZSrTlhZt0BVIHsIjXWD+xVIaw==
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr3160833a91.37.1797997232195;
        Tue, 22 Dec 2026 19:40:32 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:31 -0800 (PST)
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
Subject: [RFC PATCH v2 06/25] resctrl: Enable named policies with -o policy
Date: Wed, 23 Dec 2026 11:39:01 +0800
Message-Id: <20261223033920.69380-7-cuiyunhui@bytedance.com>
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

Make named policies opt-in so existing resctrl mounts retain their
allocation behavior. Policy mounts show the effective settings in
managed groups' schemata and support only shareable mode. Reject CDP and
mba_MBps until named policies can honor their allocation rules.

Pair architecture setup and cleanup with the mount lifetime, and record
cleanup failures so later mounts cannot reuse stale allocations.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c |  9 ++++++++-
 fs/resctrl/internal.h    |  1 +
 fs/resctrl/policy.c      | 12 ++++++++++++
 fs/resctrl/rdtgroup.c    | 28 +++++++++++++++++++++++++++-
 include/linux/resctrl.h  |  3 +++
 5 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 5ca67ef8b..718cda02a 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -323,6 +323,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		return -ENOENT;
 	}
 
+	if (resctrl_policy_managed(rdtgrp)) {
+		rdt_last_cmd_puts("Change the selected policies through policy\n");
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	/* Valid input requires a trailing newline */
 	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
 		rdt_last_cmd_puts("schemata: Invalid input\n");
@@ -449,7 +455,8 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid)
+				if (closid < schema->num_closid ||
+				    resctrl_policy_managed(rdtgrp))
 					show_doms(s, schema, schema->name, closid);
 			}
 		}
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 69963fee4..cf5f5594f 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -42,6 +42,7 @@ struct rdt_fs_context {
 	bool				enable_cdpl3;
 	bool				enable_mba_mbps;
 	bool				enable_debug;
+	bool				enable_policy;
 };
 
 static inline struct rdt_fs_context *rdt_fc2context(struct fs_context *fc)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 42240bf80..073444dfe 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -242,6 +242,7 @@ int resctrl_policy_setup(struct kernfs_node *root)
 {
 	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
 	struct kernfs_node *groups, *policies;
+	int ret;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 	if (!ops)
@@ -256,6 +257,15 @@ int resctrl_policy_setup(struct kernfs_node *root)
 		return PTR_ERR(groups);
 	}
 
+	if (ops->enter) {
+		ret = ops->enter();
+		if (ret) {
+			kernfs_remove(groups);
+			kernfs_remove(policies);
+			return ret;
+		}
+	}
+
 	WRITE_ONCE(policy_ops, ops);
 	WRITE_ONCE(policies_dir, policies);
 	WRITE_ONCE(policy_groups_dir, groups);
@@ -938,6 +948,8 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
+	if (policy_ops->leave && policy_ops->leave())
+		policy_cleanup_failed = true;
 	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ef61c7e8e..915785186 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1553,6 +1553,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
 
 	buf[nbytes - 1] = '\0';
 
+	if (resctrl_policy_active() && strcmp(buf, "shareable")) {
+		rdt_last_cmd_puts("Policy mounts support only shareable mode\n");
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	mode = rdtgrp->mode;
 
 	if ((!strcmp(buf, "shareable") && mode == RDT_MODE_SHAREABLE) ||
@@ -3218,6 +3224,11 @@ static int rdt_get_tree(struct fs_context *fc)
 		ret = -EIO;
 		goto out;
 	}
+	if (ctx->enable_policy &&
+	    (ctx->enable_cdpl2 || ctx->enable_cdpl3 || ctx->enable_mba_mbps)) {
+		ret = invalfc(fc, "policy cannot be combined with CDP or mba_MBps");
+		goto out;
+	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
@@ -3241,7 +3252,13 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init(0);
+	if (ctx->enable_policy) {
+		ret = resctrl_policy_setup(rdtgroup_default.kn);
+		if (ret)
+			goto out_schemata_free;
+	}
+
+	ret = closid_init(resctrl_policy_request_count());
 	if (ret)
 		goto out_schemata_free;
 
@@ -3258,6 +3275,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret < 0)
 		goto out_closid_exit;
 
+	ret = resctrl_policy_add_info(kn_info);
+	if (ret)
+		goto out_info;
+
 	if (resctrl_arch_mon_capable()) {
 		ret = mongroup_create_dir(rdtgroup_default.kn,
 					  &rdtgroup_default, "mon_groups",
@@ -3355,6 +3376,7 @@ enum rdt_param {
 	Opt_cdpl2,
 	Opt_mba_mbps,
 	Opt_debug,
+	Opt_policy,
 	nr__rdt_params
 };
 
@@ -3363,6 +3385,7 @@ static const struct fs_parameter_spec rdt_fs_parameters[] = {
 	fsparam_flag("cdpl2",		Opt_cdpl2),
 	fsparam_flag("mba_MBps",	Opt_mba_mbps),
 	fsparam_flag("debug",		Opt_debug),
+	fsparam_flag("policy",		Opt_policy),
 	{}
 };
 
@@ -3393,6 +3416,9 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	case Opt_debug:
 		ctx->enable_debug = true;
 		return 0;
+	case Opt_policy:
+		ctx->enable_policy = true;
+		return 0;
 	}
 
 	return -EINVAL;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 084d45f80..6b2a69a08 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -356,6 +356,9 @@ struct resctrl_policy_update {
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
+ * Optional enter() and leave() are called when the policy interface is
+ * activated and torn down. A failed enter() must undo any state it
+ * installed.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)

