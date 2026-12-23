Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997417;
	b=5LAEDozgHdeXIpNFSrYhEY//ta3zuXqCq3InLtnTMpkDoZx/5XThBZZgupaZCb39A9SJ
	 JWUYh4lNDxSsou+4mISoLDmEL7s7xZkfHgsXJpEmaqwjyvTd0/5PhHt9NTP5C0WlMOBuV
	 LDlq64KqZX4AU2QYO29JTAnc+0vaZStW99RZOJVeFrjYdANKeX/6SPfZ63NUU8xl8pFZq
	 e6JJ7GFJB2V/7C5ayzLedwYjmMQ275e8Mroqud2vfJQ21ai+CbsH/nn2Rh/Wvn9QbOR/T
	 f1CHmkMZJfqN4k2m+VXPc1uH1puBZ+tqAXrA1rF6nJFNTVeERS/dsIMg4318FgUeAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZOe/2CaQZ1SVsL9PPbsq3ltfGafiwsm3W4dv8+bzwdQ=;
	b=iWQP+ePMI2ABvuOvV4EwkvAtYugw4Sw3e+1Psc8mn6Nfj+Ll18Lu0ds6SeF9AyokAaXS
	 kYD/pInvTSNS0Jk5Px6yZGX7YDNWUq9k5siRqd8MnL7nLrY+gkozPu/Ovj+dS5gEX23hs
	 IWYgilLutEvx6CGDUEhux1WFR67U9TMVXDSLSFG0aNExtQENx5d9kTstGmEFMaQSv52qD
	 a+SxaoS2qoZwfQjzAbRVsazmwMKzCo6IchctVIdvyJbprWQ3rYqOFLnYcV6C2QuYxV4Sn
	 UEhv4VHdX56jxD/xi3pvSTn2rEXGUW3PDagJ6ZGV3SN4Jdqzpjt6Vxb3IZ+DcD12uvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UOBwSjCk;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D800C606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D800C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UOBwSjCk
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso947036b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997415; x=1798602215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOe/2CaQZ1SVsL9PPbsq3ltfGafiwsm3W4dv8+bzwdQ=;
        b=UOBwSjCkXnlHLO4lpb+usqgFok+T5+wHwvwKMxYfPo99N8hPuYoCR0v3v8fqu0+N7G
         ZWsrzRiIKBcJG+5juvthlr6ge61qi0oZZi79ajaVfDOfChFQcv+NZXE2g9IH5GS6PfDq
         qDKfaKWpyE+5S0MaUHi1unkpCQop1P/qp7EmB6hZFfwBRe9zXlu4UG8sNXuk8C8B+Pdq
         15dIGQzljL1igA3qde9yIEZBJ4c0QMp8txI2j0NyWuFlqaoLjegFIvg4GjvprJXnU5wB
         /qi6Fx7kd+iO5pHoPotKV9/SUUr1kPycWo2TeG21740iQ8EE4aGGKUoVY/HKLw3NiBBx
         /GcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997415; x=1798602215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZOe/2CaQZ1SVsL9PPbsq3ltfGafiwsm3W4dv8+bzwdQ=;
        b=tcyrNf4swqS2wznDZPViPwDZyocAlvsYy5RdP7/acBeBi3pyKUCnhyWbc4/ErLjGWE
         5NyOC6v/lCCRZBywBJQpxSCnrOehBHT24OuNm8gudY5KlB7dxWa/D7hepQcCcXiMtoxi
         1KSYI2M6SAKCY9vZu68Rz2lxBCTwG9HNEYmTHmGnMg3fCqwn7vKpuwTqkZGfjaDRgZLx
         qkG86A0uE36rJ0yNJU+Hiuql+I0qNCqGl25YLHrMOgfMtIrDrnJpEvcvRUU35p77g9Mq
         Wq4DFgt07nrVNe18uCadZTsCEDVQoXZaGOFPhuvAAKdke6w438q5+ECkuYHfOGXum7kp
         9Z7g==
X-Forwarded-Encrypted: i=1; AL+hErFsWysry0VdZiNE0AkxcqVJ112VT9gGSfR7PkL/eaokORMTtUwdyWQpFXodiKy5dlreBajYexSCGRm2lTJSNLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNalAs2iEullaomovOYSc4sU7TdlZcC4083HKcbsY+FRH3ETtX
	2uoV7Ih68Z1DBCLFFZ6s0GKjHQpLMQptFN/TfrK/RceykNRj9M+esZHG/LkTSFekZN8=
X-Gm-Gg: AZFdTZdjgR24/AD0knHLMN74BQyEgub16sDY746HFs0BEoe0CVGBq5wKKYV8ityOxJ0
	M/EKYSVt2KFLwYEsD6XUqVWlPxhAmKGjAOgKIjutibGVoLCxFLkbqJD+ZZaPe3XuYJSYJrAO7yN
	A8cXFj30D3vVkoPzKWQZFiZbtAN+PCXyefEohUFM+PNIWC7PC8HfIPr5Lvz8Qj4JLRMZTtpu0qS
	/HArMd/LdC6WuuJSpbpc8DeeIIKVO/57nfIGkW6XG4iVSDQLOAHkU/B6bWMuwwx08TwsHX/nU6w
	1aL4JORuyZkAwwTNUwmRLgdbsqrXTssEtv/imlEr+n8rWpyzHIxognE8mWJf1In0w/piyzxmERp
	Y19W8U+xlswwpsV8ixwAi13gDY+j/n7Uw8tCSkuWAv4d9x0FdsPiIYuvXDo91WdMhArJRBMfxDO
	3lOI+ZVk0fRBxrzm9+CN9QI7fzEHK71fL6CSA0RpM/6e7A0iElaHD34t0iu6p88hiBaCwtTw6Ld
	UpKdDe62/kf7nL4rq9yLSzUUOCFJYcwpIDCPE8BCsKH2vD0OfZYVP+TSdZIIdkptMt4scJQIyKd
	yRkbT0MrUnLJ2GcrwVxJKf/Uf3xnOKrq1N9L8RRsN+6eU35KfpIiHxKFQ0Un6wVgg3EMwNQll7k
	X0b5FabPihG5F
X-Received: by 2002:a05:6a00:338d:b0:8b5:f0e3:afa3 with SMTP id d2e1a72fcca58-8f26fc28d5bmr3065368b3a.26.1797997415099;
        Tue, 22 Dec 2026 19:43:35 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.43.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:34 -0800 (PST)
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
Subject: [RFC PATCH v2 25/25] arm_mpam: Add KUnit tests for policy entries and PARTID mappings
Date: Wed, 23 Dec 2026 11:39:20 +0800
Message-Id: <20261223033920.69380-26-cuiyunhui@bytedance.com>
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

Cover entry sharing, failed mapping updates and MSC replay in KUnit.
Enable the MPAM test suites in the resctrl KUnit configuration.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c      |   9 +
 drivers/resctrl/test_mpam_devices.c | 898 ++++++++++++++++++++++++++++
 fs/resctrl/.kunitconfig             |   1 +
 3 files changed, 908 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index b703b81d5..51d70f0f2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -33,6 +33,7 @@
 
 #include <acpi/pcc.h>
 #include <acpi/acpi_io.h>
+#include <kunit/static_stub.h>
 
 #include "mpam_internal.h"
 
@@ -3238,6 +3239,9 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	};
 	int ret;
 
+	KUNIT_STATIC_STUB_REDIRECT(mpam_access_policy_map, msc, reqpartid,
+				   intpartid, write);
+
 	guard(mutex)(&msc->cfg_lock);
 	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
 	if (!ret && write && msc->partid_ris)
@@ -3258,6 +3262,7 @@ struct mpam_map_update {
 
 static u16 mpam_legacy_partid_max(void)
 {
+	KUNIT_STATIC_STUB_REDIRECT(mpam_legacy_partid_max);
 	return READ_ONCE(mpam_partid_max);
 }
 
@@ -4159,6 +4164,7 @@ static int mpam_write_ris_policy(struct mpam_msc_ris *ris, u16 intpartid,
 	int ret;
 
 	lockdep_assert_held(&msc->cfg_lock);
+	KUNIT_STATIC_STUB_REDIRECT(mpam_write_ris_policy, ris, intpartid, cfg);
 	ret = mpam_touch_msc(msc, __mpam_write_policy_config, &write);
 	if (!ret)
 		ris->in_reset_state = false;
@@ -4173,6 +4179,9 @@ static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
 	struct mpam_vmsc *vmsc;
 	int ret;
 
+	KUNIT_STATIC_STUB_REDIRECT(mpam_write_policy_config, comp, intpartid,
+				   cfg);
+
 	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
 		struct mpam_msc *msc = vmsc->msc;
diff --git a/drivers/resctrl/test_mpam_devices.c b/drivers/resctrl/test_mpam_devices.c
index 31871f519..3c9082c16 100644
--- a/drivers/resctrl/test_mpam_devices.c
+++ b/drivers/resctrl/test_mpam_devices.c
@@ -382,10 +382,908 @@ static void test_mpam_reset_msc_bitmap(struct kunit *test)
 	mutex_unlock(&fake_msc.part_sel_lock);
 }
 
+struct mpam_scope_test {
+	struct list_head classes;
+	struct list_head mscs;
+	struct mpam_class class;
+	struct mpam_component components[3];
+	struct mpam_config defaults[3];
+	struct mpam_msc msc[2];
+	struct mpam_vmsc vmsc[4];
+	struct mpam_msc_ris ris[4];
+};
+
+static void mpam_scope_test_finish(void *data)
+{
+	struct mpam_scope_test *topology = data;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(topology->components); i++)
+		mpam_destroy_policies(&topology->components[i]);
+	for (i = 0; i < ARRAY_SIZE(topology->msc); i++)
+		mutex_destroy(&topology->msc[i].cfg_lock);
+}
+
+static struct mpam_scope_test *mpam_scope_test_init(struct kunit *test)
+{
+	struct mpam_scope_test *topology;
+	int i;
+
+	topology = kunit_kzalloc(test, sizeof(*topology), GFP_KERNEL);
+	if (!topology)
+		return NULL;
+
+	INIT_LIST_HEAD(&topology->classes);
+	INIT_LIST_HEAD(&topology->mscs);
+	INIT_LIST_HEAD(&topology->class.components);
+	list_add_tail(&topology->class.classes_list, &topology->classes);
+
+	for (i = 0; i < ARRAY_SIZE(topology->components); i++) {
+		struct mpam_component *comp = &topology->components[i];
+
+		INIT_LIST_HEAD(&comp->vmsc);
+		mpam_init_policies(comp);
+		comp->class = &topology->class;
+		comp->cfg = &topology->defaults[i];
+		list_add_tail(&comp->class_list, &topology->class.components);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(topology->msc); i++) {
+		topology->msc[i].id = i;
+		topology->msc[i].partid_max = 7;
+		INIT_LIST_HEAD(&topology->msc[i].ris);
+		mutex_init(&topology->msc[i].cfg_lock);
+		list_add_tail(&topology->msc[i].all_msc_list, &topology->mscs);
+	}
+
+	if (kunit_add_action_or_reset(test, mpam_scope_test_finish, topology))
+		return NULL;
+
+	return topology;
+}
+
+static void mpam_scope_test_add_ris(struct mpam_scope_test *topology, int id,
+				    int component, int msc_id, u32 nr_intpartids)
+{
+	struct mpam_component *comp = &topology->components[component];
+	struct mpam_msc_ris *ris = &topology->ris[id];
+	struct mpam_vmsc *vmsc = &topology->vmsc[id];
+	struct mpam_msc *msc = &topology->msc[msc_id];
+
+	INIT_LIST_HEAD(&vmsc->ris);
+	vmsc->msc = msc;
+	vmsc->comp = comp;
+	list_add_tail(&vmsc->comp_list, &comp->vmsc);
+
+	ris->vmsc = vmsc;
+	ris->nr_intpartids = nr_intpartids;
+	if (nr_intpartids)
+		ris->idr = MPAMF_IDR_HAS_PARTID_NRW;
+	list_add_tail(&ris->msc_list, &msc->ris);
+	list_add_tail(&ris->vmsc_list, &vmsc->ris);
+}
+
+static void test_mpam_partid_scopes_share_msc(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 32);
+	mpam_scope_test_add_ris(topology, 1, 1, 0, 32);
+
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_EXPECT_NOT_NULL(test, components[0].partid_scope);
+	KUNIT_EXPECT_PTR_EQ(test, components[0].partid_scope,
+			    components[1].partid_scope);
+}
+
+static void test_mpam_partid_scopes_independent_mscs(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 65536);
+	mpam_scope_test_add_ris(topology, 1, 1, 1, 8);
+
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_EXPECT_PTR_EQ(test, components[0].partid_scope, &components[0]);
+	KUNIT_EXPECT_PTR_EQ(test, components[1].partid_scope, &components[1]);
+	KUNIT_EXPECT_EQ(test, components[0].scope_nr_intpartids, 65536);
+	KUNIT_EXPECT_EQ(test, components[1].scope_nr_intpartids, 8);
+}
+
+static void test_mpam_partid_scopes_join_through_component(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 32);
+	mpam_scope_test_add_ris(topology, 1, 1, 0, 32);
+	mpam_scope_test_add_ris(topology, 2, 1, 1, 8);
+	mpam_scope_test_add_ris(topology, 3, 2, 1, 8);
+
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_ASSERT_NOT_NULL(test, components[1].partid_scope);
+	KUNIT_EXPECT_PTR_EQ(test, components[0].partid_scope,
+			    components[1].partid_scope);
+	KUNIT_EXPECT_PTR_EQ(test, components[1].partid_scope,
+			    components[2].partid_scope);
+	KUNIT_EXPECT_EQ(test, components[1].partid_scope->scope_nr_intpartids, 8);
+}
+
+static void test_mpam_partid_scope_excludes_direct_ris(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 32);
+	mpam_scope_test_add_ris(topology, 1, 1, 0, 0);
+
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_EXPECT_PTR_EQ(test, components[0].partid_scope, &components[0]);
+	KUNIT_EXPECT_PTR_EQ(test, components[1].partid_scope, &components[1]);
+	KUNIT_EXPECT_EQ(test, components[0].scope_nr_intpartids, 32);
+	KUNIT_EXPECT_EQ(test, components[1].scope_nr_intpartids, 0);
+}
+
+static void test_mpam_partid_scope_requires_narrowing(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 32);
+	mpam_scope_test_add_ris(topology, 1, 1, 0, 32);
+	mpam_scope_test_add_ris(topology, 2, 1, 1, 0);
+
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_ASSERT_NOT_NULL(test, components[0].partid_scope);
+	KUNIT_EXPECT_PTR_EQ(test, components[0].partid_scope,
+			    components[1].partid_scope);
+	KUNIT_EXPECT_EQ(test, components[0].partid_scope->scope_nr_intpartids, 0);
+}
+
+static void test_mpam_policy_exhausts_shared_scope(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_policy *first, *second, *replacement;
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 3);
+	mpam_scope_test_add_ris(topology, 1, 1, 0, 3);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	first = mpam_alloc_policy(&components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+	second = mpam_alloc_policy(&components[1]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, second);
+
+	KUNIT_EXPECT_EQ(test, first->intpartid, 1);
+	KUNIT_EXPECT_EQ(test, second->intpartid, 2);
+	KUNIT_EXPECT_EQ(test, PTR_ERR(mpam_alloc_policy(&components[0])),
+			-ENOSPC);
+
+	KUNIT_ASSERT_EQ(test, mpam_free_policy(first), 0);
+	replacement = mpam_alloc_policy(&components[1]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, replacement);
+	KUNIT_EXPECT_EQ(test, replacement->intpartid, 1);
+}
+
+static void test_mpam_policies_use_independent_pools(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_policy *first, *second;
+	struct mpam_component *components;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	components = topology->components;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 2);
+	mpam_scope_test_add_ris(topology, 1, 1, 1, 2);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	first = mpam_alloc_policy(&components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+	second = mpam_alloc_policy(&components[1]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, second);
+
+	KUNIT_EXPECT_EQ(test, first->intpartid, 1);
+	KUNIT_EXPECT_EQ(test, second->intpartid, 1);
+	KUNIT_EXPECT_PTR_NE(test, first->scope, second->scope);
+}
+
+static void test_mpam_policy_reserves_default_entry(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 1);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	KUNIT_EXPECT_EQ(test, PTR_ERR(mpam_alloc_policy(&topology->components[0])),
+			-ENOSPC);
+}
+
+struct mpam_map_test {
+	struct mpam_scope_test *topology;
+	struct mpam_component *fail_config_comp;
+	u16 mappings[2][8];
+	u32 cpbm[3][4];
+	u32 replay_cpbm[2][5];
+	u16 mbw_max[3][4];
+	u16 fail_reqpartid;
+	bool fail_write;
+	bool fail_restore;
+	bool restoring;
+};
+
+static int mpam_test_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
+				       u16 *intpartid, bool write)
+{
+	struct mpam_map_test *test = kunit_get_current_test()->priv;
+	u16 *mapping;
+
+	if (reqpartid >= ARRAY_SIZE(test->mappings[0]))
+		return -EINVAL;
+	mapping = &test->mappings[msc->id][reqpartid];
+
+	if (!write) {
+		*intpartid = *mapping;
+		return 0;
+	}
+
+	if (msc->id == 1 && test->restoring && test->fail_restore)
+		return -ETIMEDOUT;
+	*mapping = *intpartid;
+	if (msc->id == 1 && !test->restoring && test->fail_write &&
+	    (!test->fail_reqpartid || reqpartid == test->fail_reqpartid)) {
+		test->restoring = true;
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int mpam_test_write_policy_config(struct mpam_component *comp,
+					 u16 intpartid, struct mpam_config *cfg)
+{
+	struct mpam_map_test *test = kunit_get_current_test()->priv;
+	unsigned int index = comp - test->topology->components;
+
+	if (intpartid >= ARRAY_SIZE(test->cpbm[0]))
+		return -EINVAL;
+
+	test->cpbm[index][intpartid] = cfg->cpbm;
+	test->mbw_max[index][intpartid] = cfg->mbw_max;
+	if (comp == test->fail_config_comp) {
+		test->fail_config_comp = NULL;
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static u16 mpam_test_legacy_partid_max(void)
+{
+	return 3;
+}
+
+static struct mpam_map_test *mpam_map_test_init(struct kunit *test, bool shared)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	struct mpam_map_test *maps;
+
+	if (!topology)
+		return NULL;
+	maps = kunit_kzalloc(test, sizeof(*maps), GFP_KERNEL);
+	if (!maps)
+		return NULL;
+
+	maps->topology = topology;
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 4);
+	mpam_scope_test_add_ris(topology, 1, shared ? 0 : 1, 1, 4);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	test->priv = maps;
+	kunit_activate_static_stub(test, mpam_legacy_partid_max,
+				   mpam_test_legacy_partid_max);
+	kunit_activate_static_stub(test, mpam_access_policy_map,
+				   mpam_test_access_policy_map);
+	kunit_activate_static_stub(test, mpam_write_policy_config,
+				   mpam_test_write_policy_config);
+	return maps;
+}
+
+static int mpam_map_test_bind(struct mpam_map_test *maps, u16 reqpartid,
+			      struct mpam_policy *policy)
+{
+	struct mpam_scope_test *topology = maps->topology;
+	struct mpam_policy_selection selection = {
+		.comp = &topology->components[0],
+		.policy = policy,
+	};
+
+	return mpam_change_policy_scopes(reqpartid, &selection, 1, false,
+					 &topology->mscs);
+}
+
+static int mpam_map_test_configure(struct mpam_map_test *maps,
+				   struct mpam_policy *policy, u32 cpbm)
+{
+	struct mpam_scope_test *topology = maps->topology;
+	struct mpam_config cfg = { .cpbm = cpbm };
+
+	mpam_set_feature(mpam_feat_cpor_part, &cfg);
+	return mpam_configure_policy_scope(policy, policy->scope, &cfg,
+					   &topology->classes);
+}
+
+static void test_mpam_bindings_share_policy_entry(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_component *comp;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	comp = &topology->components[0];
+	policy = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 2, policy), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, policy), 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][2], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][2], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 1);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), -EBUSY);
+
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 2, NULL), 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][2], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 1);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), -EBUSY);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, NULL), 0);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), 0);
+}
+
+static void test_mpam_failed_map_restores_previous_targets(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_component *comp;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	comp = &topology->components[0];
+	policy = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	maps->mappings[0][5] = 2;
+	maps->mappings[1][5] = 3;
+	maps->fail_write = true;
+
+	KUNIT_EXPECT_EQ(test, mpam_map_test_bind(maps, 5, policy), -ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 2);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 3);
+	KUNIT_EXPECT_NULL(test, xa_load(&comp->partid_scope->policy_bindings, 5));
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), 0);
+}
+
+static void test_mpam_failed_restore_prevents_entry_reuse(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_component *comp;
+	struct mpam_policy *old, *new;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	comp = &topology->components[0];
+	old = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, old);
+	new = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, old, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, new, 7), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, old), 0);
+	maps->fail_write = true;
+	maps->fail_restore = true;
+
+	KUNIT_EXPECT_EQ(test, mpam_map_test_bind(maps, 5, new), -EIO);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 2);
+	KUNIT_EXPECT_PTR_EQ(test, xa_load(&comp->partid_scope->policy_bindings, 5),
+			    old);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(old), -EIO);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(new), -EIO);
+	KUNIT_EXPECT_EQ(test, PTR_ERR(mpam_alloc_policy(comp)), -EIO);
+}
+
+static void test_mpam_policy_initializes_all_scope_controls(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	mpam_scope_test_add_ris(topology, 2, 1, 0, 4);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	topology->defaults[1].cpbm = 31;
+	mpam_set_feature(mpam_feat_cpor_part, &topology->defaults[1]);
+	maps->mappings[0][5] = 2;
+
+	policy = mpam_alloc_policy(&topology->components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	KUNIT_EXPECT_EQ(test, maps->cpbm[0][1], 3);
+	KUNIT_EXPECT_EQ(test, maps->cpbm[1][1], 31);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 2);
+}
+
+static void test_mpam_failed_configuration_prevents_binding(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	policy = mpam_alloc_policy(&maps->topology->components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	maps->fail_config_comp = &maps->topology->components[0];
+
+	KUNIT_EXPECT_EQ(test, mpam_map_test_configure(maps, policy, 3),
+			-ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, mpam_map_test_bind(maps, 5, policy), -EINVAL);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 0);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), 0);
+}
+
+static void test_mpam_failed_policy_update_restores_controls(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_policy_config *config;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	policy = mpam_alloc_policy(&maps->topology->components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, policy), 0);
+	maps->fail_config_comp = &maps->topology->components[0];
+
+	KUNIT_EXPECT_EQ(test, mpam_map_test_configure(maps, policy, 7),
+			-ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, maps->cpbm[0][1], 3);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 1);
+	config = list_first_entry(&policy->configs, struct mpam_policy_config, list);
+	KUNIT_EXPECT_EQ(test, config->cfg.cpbm, 3);
+}
+
+static void test_mpam_configure_explicit_zero(struct kunit *test)
+{
+	struct mpam_config new = {};
+	struct mpam_config old = {};
+
+	mpam_set_feature(mpam_feat_mbw_max, &new);
+	KUNIT_EXPECT_TRUE(test, mpam_update_config(&old, &new));
+	KUNIT_EXPECT_TRUE(test, mpam_has_feature(mpam_feat_mbw_max, &old));
+	KUNIT_EXPECT_EQ(test, old.mbw_max, 0);
+}
+
+static void test_mpam_policy_retirement_keeps_entry_on_error(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_component *comp;
+	struct mpam_policy_selection selection;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	comp = &topology->components[0];
+	selection = (struct mpam_policy_selection) { .comp = comp };
+	policy = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, policy), 0);
+
+	maps->fail_write = true;
+	KUNIT_EXPECT_EQ(test, mpam_change_policy_scopes(5, &selection, 1, true,
+							&topology->mscs), -ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 1);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), -EBUSY);
+
+	maps->fail_write = false;
+	KUNIT_ASSERT_EQ(test, mpam_change_policy_scopes(5, &selection, 1, true,
+							&topology->mscs), 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 0);
+	KUNIT_EXPECT_NULL(test, xa_load(&comp->partid_scope->policy_bindings, 5));
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), 0);
+}
+
+static void test_mpam_retirement_restores_legacy_mapping(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_policy_selection selection;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	selection = (struct mpam_policy_selection) { .comp = &topology->components[0] };
+	maps->mappings[0][3] = 3;
+	maps->mappings[1][3] = 3;
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 3, NULL), 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][3], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][3], 0);
+
+	KUNIT_ASSERT_EQ(test, mpam_change_policy_scopes(3, &selection, 1, true,
+							&topology->mscs), 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][3], 3);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][3], 3);
+	KUNIT_EXPECT_NULL(test, xa_load(&selection.comp->partid_scope->policy_bindings, 3));
+}
+
+static int mpam_test_replay_ris_policy(struct mpam_msc_ris *ris, u16 intpartid,
+				       struct mpam_config *cfg)
+{
+	struct mpam_map_test *maps = kunit_get_current_test()->priv;
+
+	if (intpartid >= ARRAY_SIZE(maps->replay_cpbm[0]))
+		return -EINVAL;
+
+	maps->replay_cpbm[ris->vmsc->msc->id][intpartid] = cfg->cpbm;
+	return 0;
+}
+
+static int mpam_test_replay(struct mpam_map_test *maps)
+{
+	struct mpam_msc_ris *ris = &maps->topology->ris[0];
+	struct mpam_component *scope = ris->vmsc->comp->partid_scope;
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	guard(mutex)(&mpam_policy_lock);
+	scoped_guard(mutex, &msc->cfg_lock)
+		ret = mpam_replay_policy_controls(ris);
+	if (ret)
+		return ret;
+
+	return mpam_replay_policy_bindings(msc, scope, msc->partid_max);
+}
+
+static void test_mpam_replay_initializes_empty_policy_scope(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_scope_test *topology;
+	struct mpam_config *legacy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	legacy = kunit_kcalloc(test, 4, sizeof(*legacy), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, legacy);
+	topology->components[0].cfg = legacy;
+	legacy[3].cpbm = 7;
+	mpam_set_feature(mpam_feat_cpor_part, &legacy[3]);
+	topology->ris[0].nr_intpartids = 5;
+	topology->msc[0].partid_max = 7;
+	maps->replay_cpbm[0][4] = 9;
+	maps->mappings[0][7] = 3;
+	kunit_activate_static_stub(test, mpam_write_ris_policy,
+				   mpam_test_replay_ris_policy);
+
+	KUNIT_ASSERT_EQ(test, mpam_test_replay(maps), 0);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][3], 7);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][4], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][3], 3);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][7], 0);
+}
+
+static void test_mpam_replay_preserves_default_and_named_groups(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_config *legacy;
+	struct mpam_scope_test *topology;
+	struct mpam_component *comp;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	comp = &topology->components[0];
+	legacy = kunit_kcalloc(test, 4, sizeof(*legacy), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, legacy);
+	comp->cfg = legacy;
+	legacy[0].cpbm = 15;
+	mpam_set_feature(mpam_feat_cpor_part, &legacy[0]);
+	legacy[3].cpbm = 7;
+	mpam_set_feature(mpam_feat_cpor_part, &legacy[3]);
+
+	policy = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 2, NULL), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, policy), 0);
+
+	topology->ris[0].nr_intpartids = 5;
+	topology->msc[0].partid_max = 7;
+	maps->replay_cpbm[0][4] = 9;
+	maps->mappings[0][2] = 2;
+	maps->mappings[0][3] = 0;
+	maps->mappings[0][5] = 3;
+	maps->mappings[0][7] = 2;
+	kunit_activate_static_stub(test, mpam_write_ris_policy,
+				   mpam_test_replay_ris_policy);
+
+	KUNIT_ASSERT_EQ(test, mpam_test_replay(maps), 0);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][0], 15);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][1], 3);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][3], 7);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[0][4], 0);
+	KUNIT_EXPECT_EQ(test, maps->replay_cpbm[1][1], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][2], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][3], 3);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 1);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][7], 0);
+}
+
+static void test_mpam_batch_bind_rolls_back_other_scopes(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, false);
+	struct mpam_policy_selection selection[2];
+	struct mpam_scope_test *topology;
+	struct mpam_policy *first, *second;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	first = mpam_alloc_policy(&topology->components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+	second = mpam_alloc_policy(&topology->components[1]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, second);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, first, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, second, 7), 0);
+	selection[0] = (struct mpam_policy_selection) { .comp = first->scope,
+							.policy = first };
+	selection[1] = (struct mpam_policy_selection) { .comp = second->scope,
+							.policy = second };
+	maps->mappings[0][5] = 2;
+	maps->mappings[1][5] = 3;
+	maps->fail_write = true;
+
+	KUNIT_EXPECT_EQ(test, mpam_change_policy_scopes(5, selection,
+							ARRAY_SIZE(selection),
+							false, &topology->mscs),
+			-ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 2);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 3);
+	KUNIT_EXPECT_NULL(test, xa_load(&first->scope->policy_bindings, 5));
+	KUNIT_EXPECT_NULL(test, xa_load(&second->scope->policy_bindings, 5));
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(first), 0);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(second), 0);
+}
+
+static void test_mpam_batch_rejects_conflicting_scope_targets(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_policy_selection selection[2];
+	struct mpam_scope_test *topology;
+	struct mpam_policy *policy;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	policy = mpam_alloc_policy(&topology->components[0]);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, policy);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, policy, 3), 0);
+	selection[0] = (struct mpam_policy_selection) { .comp = policy->scope,
+							.policy = policy };
+	selection[1] = (struct mpam_policy_selection) { .comp = policy->scope };
+
+	KUNIT_EXPECT_EQ(test, mpam_change_policy_scopes(5, selection,
+							ARRAY_SIZE(selection),
+							false, &topology->mscs),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], 0);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], 0);
+	KUNIT_EXPECT_EQ(test, mpam_free_policy(policy), 0);
+}
+
+static void test_mpam_policy_partid_limit_accepts_direct_index_ris(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	u16 limit;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 8);
+	mpam_scope_test_add_ris(topology, 1, 1, 1, 0);
+	topology->msc[0].partid_max = 255;
+	topology->msc[1].partid_max = 63;
+	scoped_guard(mutex, &mpam_list_lock) {
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+		limit = mpam_limit_policy_partids(&topology->mscs, 7);
+	}
+
+	KUNIT_EXPECT_EQ(test, limit, 63);
+}
+
+static void test_mpam_policy_partid_limit_respects_identity_narrowing(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	u16 limit;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 8);
+	mpam_scope_test_add_ris(topology, 1, 1, 1, 16);
+	mpam_scope_test_add_ris(topology, 2, 1, 0, 0);
+	topology->msc[0].partid_max = 255;
+	topology->msc[1].partid_max = 255;
+	scoped_guard(mutex, &mpam_list_lock) {
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+		limit = mpam_limit_policy_partids(&topology->mscs, 7);
+	}
+
+	KUNIT_EXPECT_EQ(test, limit, 15);
+}
+
+static void test_mpam_unknown_narrowing_preserves_legacy_bound(struct kunit *test)
+{
+	struct mpam_scope_test *topology = mpam_scope_test_init(test);
+	u16 limit;
+
+	KUNIT_ASSERT_NOT_NULL(test, topology);
+	mpam_scope_test_add_ris(topology, 0, 0, 0, 8);
+	mpam_scope_test_add_ris(topology, 1, 1, 1, 0);
+	topology->ris[1].idr |= MPAMF_IDR_HAS_PARTID_NRW;
+	topology->msc[0].partid_max = 255;
+	topology->msc[1].partid_max = 255;
+	scoped_guard(mutex, &mpam_list_lock) {
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+		limit = mpam_limit_policy_partids(&topology->mscs, 7);
+	}
+
+	KUNIT_EXPECT_EQ(test, limit, 7);
+}
+
+static void test_mpam_batch_bind_restores_other_requests(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_policy_selection selection;
+	struct mpam_policy_binding bindings[2];
+	struct mpam_component *comp;
+	struct mpam_policy *old, *next;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	comp = &maps->topology->components[0];
+	old = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, old);
+	next = mpam_alloc_policy(comp);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, next);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, old, 3), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_configure(maps, next, 7), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 5, old), 0);
+	KUNIT_ASSERT_EQ(test, mpam_map_test_bind(maps, 6, old), 0);
+
+	selection = (struct mpam_policy_selection) { .comp = comp, .policy = next };
+	bindings[0] = (struct mpam_policy_binding) {
+		.reqpartid = 5, .selection = &selection, .count = 1,
+	};
+	bindings[1] = bindings[0];
+	bindings[1].reqpartid = 6;
+	maps->fail_write = true;
+	maps->fail_reqpartid = 6;
+
+	ret = mpam_change_policy_sets(bindings, ARRAY_SIZE(bindings), &maps->topology->mscs);
+	KUNIT_EXPECT_EQ(test, ret, -ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][5], old->intpartid);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][5], old->intpartid);
+	KUNIT_EXPECT_EQ(test, maps->mappings[0][6], old->intpartid);
+	KUNIT_EXPECT_EQ(test, maps->mappings[1][6], old->intpartid);
+	KUNIT_EXPECT_EQ(test, old->nr_bindings, 2);
+	KUNIT_EXPECT_EQ(test, next->nr_bindings, 0);
+}
+
+static void test_mpam_compose_controls_in_shared_entry(struct kunit *test)
+{
+	struct mpam_map_test *maps = mpam_map_test_init(test, true);
+	struct mpam_policy_control controls[2] = {};
+	struct mpam_policy *first, *same, *different;
+	struct mpam_scope_test *topology;
+	struct mpam_component *policy_scope;
+	unsigned int count = ARRAY_SIZE(controls);
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	topology = maps->topology;
+	mpam_scope_test_add_ris(topology, 2, 1, 0, 4);
+	scoped_guard(mutex, &mpam_list_lock)
+		mpam_build_partid_scopes(&topology->classes, &topology->mscs);
+
+	policy_scope = topology->components[0].partid_scope;
+	controls[0].comp = &topology->components[0];
+	controls[0].cfg.cpbm = 3;
+	mpam_set_feature(mpam_feat_cpor_part, &controls[0].cfg);
+	controls[1].comp = &topology->components[1];
+	controls[1].cfg.mbw_max = 60;
+	mpam_set_feature(mpam_feat_mbw_max, &controls[1].cfg);
+
+	scoped_guard(mutex, &mpam_policy_lock) {
+		first = mpam_get_shared_policy_locked(policy_scope, controls, count,
+						      &topology->classes);
+		same = mpam_get_shared_policy_locked(policy_scope, controls, count,
+						     &topology->classes);
+		controls[1].cfg.mbw_max = 30;
+		different = mpam_get_shared_policy_locked(policy_scope, controls, count,
+							  &topology->classes);
+	}
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, different);
+	KUNIT_EXPECT_PTR_EQ(test, first, same);
+	KUNIT_EXPECT_NE(test, first->intpartid, different->intpartid);
+	KUNIT_EXPECT_EQ(test, maps->cpbm[0][first->intpartid], 3);
+	KUNIT_EXPECT_EQ(test, maps->mbw_max[1][first->intpartid], 60);
+	KUNIT_EXPECT_EQ(test, maps->cpbm[0][different->intpartid], 3);
+	KUNIT_EXPECT_EQ(test, maps->mbw_max[1][different->intpartid], 30);
+}
+
 static struct kunit_case mpam_devices_test_cases[] = {
 	KUNIT_CASE(test_mpam_reset_msc_bitmap),
 	KUNIT_CASE(test_mpam_enable_merge_features),
 	KUNIT_CASE(test__props_mismatch),
+	KUNIT_CASE(test_mpam_partid_scopes_share_msc),
+	KUNIT_CASE(test_mpam_partid_scopes_independent_mscs),
+	KUNIT_CASE(test_mpam_partid_scopes_join_through_component),
+	KUNIT_CASE(test_mpam_partid_scope_excludes_direct_ris),
+	KUNIT_CASE(test_mpam_partid_scope_requires_narrowing),
+	KUNIT_CASE(test_mpam_policy_exhausts_shared_scope),
+	KUNIT_CASE(test_mpam_policies_use_independent_pools),
+	KUNIT_CASE(test_mpam_policy_reserves_default_entry),
+	KUNIT_CASE(test_mpam_bindings_share_policy_entry),
+	KUNIT_CASE(test_mpam_failed_map_restores_previous_targets),
+	KUNIT_CASE(test_mpam_failed_restore_prevents_entry_reuse),
+	KUNIT_CASE(test_mpam_policy_initializes_all_scope_controls),
+	KUNIT_CASE(test_mpam_failed_configuration_prevents_binding),
+	KUNIT_CASE(test_mpam_failed_policy_update_restores_controls),
+	KUNIT_CASE(test_mpam_configure_explicit_zero),
+	KUNIT_CASE(test_mpam_policy_retirement_keeps_entry_on_error),
+	KUNIT_CASE(test_mpam_retirement_restores_legacy_mapping),
+	KUNIT_CASE(test_mpam_replay_initializes_empty_policy_scope),
+	KUNIT_CASE(test_mpam_replay_preserves_default_and_named_groups),
+	KUNIT_CASE(test_mpam_batch_bind_rolls_back_other_scopes),
+	KUNIT_CASE(test_mpam_batch_bind_restores_other_requests),
+	KUNIT_CASE(test_mpam_compose_controls_in_shared_entry),
+	KUNIT_CASE(test_mpam_batch_rejects_conflicting_scope_targets),
+	KUNIT_CASE(test_mpam_policy_partid_limit_accepts_direct_index_ris),
+	KUNIT_CASE(test_mpam_policy_partid_limit_respects_identity_narrowing),
+	KUNIT_CASE(test_mpam_unknown_narrowing_preserves_legacy_bound),
 	{}
 };
 
diff --git a/fs/resctrl/.kunitconfig b/fs/resctrl/.kunitconfig
index e3340f3a8..f17a73297 100644
--- a/fs/resctrl/.kunitconfig
+++ b/fs/resctrl/.kunitconfig
@@ -2,5 +2,6 @@ CONFIG_KUNIT=y
 CONFIG_ARM64_MPAM=y
 CONFIG_ARM64_MPAM_DRIVER=y
 CONFIG_ARM64_MPAM_RESCTRL_FS=y
+CONFIG_MPAM_KUNIT_TEST=y
 CONFIG_RESCTRL_FS=y
 CONFIG_RESCTRL_FS_KUNIT_TEST=y
-- 
2.39.2 (Apple Git-143)

