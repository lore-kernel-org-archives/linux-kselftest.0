Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997398;
	b=BLasrXiC0ARBX9MfpPTQlIl/FZT0Z7czexFUya4iRF0kSR2WOue4ytqpejsR97JJdu/G
	 +eZT4l5nkjmmDBKwEqrrRmcSWxPmoMSGlyz3sqaFnVTPcqQH7JGyakDfJjBvlApl2cFZu
	 zcWV4vl6HkbcsayDfmLsE7e80pfivi00dXbIglo3O1d0kfADmqPhSbb5L0vIvHnRhKYql
	 ivqmrJ/maZVl23piVj14oHGepTJZBmnpPP77qq74anYkBqhWUCBSjPAk9EFSyQHUUzdkT
	 J3TN/vDRDoFwObmW7Tl6MYlc8pdztcftdZZc/tZK4xqRGa3gnuTMX+v9bXy+m4uoGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=;
	b=uGai3QfoEBI2VvL2yOoBZ3+AZqTm4tRSK0tEuszrYI/1BF/nA+jMbpGs13sxEMKa07OK
	 CkaYRE93H2rDe4yI9r92+L5tVFgMtqoKjTcB3tRLXFhjrqjhQdDFU6mA3oevOgyqUjG5y
	 uF6jotHRCWs4hMV1Win1BuVFnYpit2oWS49gsRP7QY8AwO5E46km25vFFpGRNVsjGVMjP
	 C658ifxcmTt3dKSKtjiEO6UjDC9jZfQ5bzMNWyPJU+0Ft6nygSpbN7d/BOFQaLjr6pMYM
	 xJUJjMWzH3/bmi80k6E9EWmgvKyC8NusuY76p2pE2QHSjHiuOP+//9ef1/ykmGBkG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NW40O9CJ;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001E9606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NW40O9CJ
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1033554b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997396; x=1798602196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=;
        b=NW40O9CJLvGEcGMTgVriuJQCBE8mJGupe3bG7a2gvo6ThmSmlCFMJfPebZfBjnR0I5
         WWwjxZpl0nld5dBdaqWpBog4kWJzkfPFp4M+7gIwxPUJC+8qPtM6R9+2GHX94hJKz5qX
         1MaF1tP1BpyWBhxaLZ+v8mOHQ98T1VfbTPIMbigmXvlvW6iIqwdtD3B8w+n/KqnJDEHR
         gRLVtTKFD3jA92oc2XWE1Do2GJ/Gu2Y84UEoou6GjB6hqMF85twKFnqGeCjCRISz8mUF
         pDH7sXAwl8zTw06vDNb96pWCEHQdyXXxCWC0L3Rf6qpn0IJQiXZKq3/8XO7hCCV+4igh
         MNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997396; x=1798602196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=;
        b=AySL3DjGJ9oJ4TQMJ4m9Y/5V93vQO1VI05IaJP+OOQSoqD8/N3JQxTlTLQmWcsbwTb
         s1ywQl2zc9EEMxrFsU4Ve0OdivR7WcfCC8yjfaC/v1wuCmrXz2zRVTUUZsfGrMQWyEbh
         NQU3ltoXBDpJdCzeIuMp3PSI1Bf8c8VA0I6cabRlRI1GiBxn8+BwRbYofCkKNtSLGmxm
         NIz4URUU9zLT1DBzz9EIGSMzAC1MKQa40YpQCt4GpzX2Pet7pOTjiwJACyh3nToFvoLt
         YNohYCOwo1pzx1lBEWm1xslk9D5KnY8Xmd3LmQk7XEpQNilzK19BFkmNS8d0Fqt0pqV7
         DgaA==
X-Forwarded-Encrypted: i=1; AL+hErH78U9W67v4mZ4gr+3KhxesYMamjph3p0UJ5CZOhRPrg7bL+RO2vEDLkgZuVgsVN/8nxGSkiBbRTWibmtENSxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uENvmKFU00VJ/I9Yx8gvEdh1Wa1Q/86ddPMC4BXkfxskwiKYDZ8
	TWsbvkF5i3IUr+16WoMCmIgeO1rVjmL8Pm6DqqCjH64UwsH6PrTlCTKs1OilethM3mE=
X-Gm-Gg: AZFdTZdTyXwzORII7IykLhenN6Qi/MC2HpJxi4OrsdKNiw1teq8JdrTfNWCAQIBLYQT
	BkQ056METCQgOSfxCvH4c8gRzZWOEDgMVDf5KzKWiGsIkOgCiMrKHj7jE+rPh3iEVwR28+/pCON
	d35QxBeSwb1FcaeVmj4erj9aCacvLyN7OzdwO9fu8/Gb4gVT/qzOd6SatA0HlIPlKg1lVfUv9Ca
	0OAJIaa7R5lKrjHa6Idk7BIXSKNL/J5xTIC7Z1Hr4Cz8CqHUEqbghSqUzMCbPohZclxQnAt8JUo
	S0u2+xz9zgSD+L1Oq1cKdwVsmEXZrkDf7E4g6hZnsnOqlsaufDyucO/r6baoaToCbEPHIGHl09L
	A2UXWzBkDdAFyAZxqf9xcAt36NrQCYUDje1vEr6OQG+d0y1UulBsqY7X+eXIN82bW62T7efkZt+
	farWYgJO1B92GCHmqVdoiFZmOGu9Gn0aXf1sdc50OEZ0qk0w977xevqjqjjIqhChWRS+z45HN8D
	JdATN29wgyEBgHD3HYNxjtDY3VivGjYfc/RG3jY+OIUBo0E1rKfIv9vhteap1KVJ4MtrlWERKMi
	+Lj0XRXHPzpTOby4pTJMzh3y/DNl/IPFrZqZnlFv8IItYkMOb6ozzN9wHHqSe/79wWpr5N7tRQl
	+eq/UaYoPzNJhtXtPQOAXdulVZVfrQsMO4Q==
X-Received: by 2002:a05:6a00:94c1:b0:8f2:39f0:5d86 with SMTP id d2e1a72fcca58-8f274dfbaf2mr2512097b3a.18.1797997396132;
        Tue, 22 Dec 2026 19:43:16 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.43.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:15 -0800 (PST)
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
Subject: [RFC PATCH v2 23/25] selftests: resctrl: Add a test for combining named policies
Date: Wed, 23 Dec 2026 11:39:18 +0800
Message-Id: <20261223033920.69380-24-cuiyunhui@bytedance.com>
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

Exercise policy composition through the resctrl filesystem. Verify that
edits reach all groups selecting a shared policy and that overlapping
controls are rejected.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 tools/testing/selftests/resctrl/policy_test.c | 301 ++++++++++++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |  16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |  49 +--
 4 files changed, 345 insertions(+), 27 deletions(-)
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

diff --git a/tools/testing/selftests/resctrl/policy_test.c b/tools/testing/selftests/resctrl/policy_test.c
new file mode 100644
index 000000000..b9fa48521
--- /dev/null
+++ b/tools/testing/selftests/resctrl/policy_test.c
@@ -0,0 +1,301 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <limits.h>
+
+#include "resctrl.h"
+
+#define POLICY_CACHE	RESCTRL_PATH "/policies/cache"
+#define POLICY_SECOND	RESCTRL_PATH "/policies/secondary"
+#define POLICY_OVERLAP	RESCTRL_PATH "/policies/overlap"
+#define POLICY_TEMP	RESCTRL_PATH "/policies/temp"
+#define GROUP_A		RESCTRL_PATH "/policy_groups/a"
+#define GROUP_B		RESCTRL_PATH "/policy_groups/b"
+#define LEGACY_GROUP	RESCTRL_PATH "/legacy"
+
+struct policy_setting {
+	char resource[3];
+	unsigned int domain;
+	unsigned long value;
+};
+
+static int read_settings(const char *group, struct policy_setting **settings,
+			 size_t *count)
+{
+	char path[PATH_MAX], *line = NULL;
+	size_t len = 0;
+	FILE *fp;
+	int ret = 0;
+
+	snprintf(path, sizeof(path), "%s/schemata", group);
+	fp = fopen(path, "r");
+	if (!fp)
+		return -errno;
+
+	while (getline(&line, &len, fp) > 0) {
+		char *fields = line, *resource, *field;
+		bool bandwidth;
+
+		resource = strsep(&fields, ":");
+		while (isspace((unsigned char)*resource))
+			resource++;
+		bandwidth = !strcmp(resource, "MB");
+		if (!bandwidth && strcmp(resource, "L2") && strcmp(resource, "L3"))
+			continue;
+
+		while ((field = strsep(&fields, ";\n"))) {
+			struct policy_setting setting;
+			struct policy_setting *next;
+			const char *fmt = bandwidth ? "%u=%lu" : "%u=%lx";
+
+			if (sscanf(field, fmt, &setting.domain, &setting.value) != 2)
+				continue;
+			snprintf(setting.resource, sizeof(setting.resource), "%s", resource);
+			next = realloc(*settings, (*count + 1) * sizeof(*next));
+			if (!next) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			*settings = next;
+			(*settings)[(*count)++] = setting;
+		}
+	}
+	if (ferror(fp))
+		ret = -EIO;
+out:
+	free(line);
+	fclose(fp);
+	return ret;
+}
+
+static int write_setting(const char *group, const struct policy_setting *setting,
+			 unsigned long value)
+{
+	char path[PATH_MAX], buf[64];
+	const char *fmt = !strcmp(setting->resource, "MB") ?
+			  "%s:%u=%lu\n" : "%s:%u=%lx\n";
+
+	snprintf(path, sizeof(path), "%s/schemata", group);
+	snprintf(buf, sizeof(buf), fmt, setting->resource, setting->domain, value);
+	return resctrl_write_file(path, buf);
+}
+
+static bool same_setting(const struct policy_setting *a, const struct policy_setting *b)
+{
+	return a->domain == b->domain && !strcmp(a->resource, b->resource);
+}
+
+static bool expect_setting(const char *group, const struct policy_setting *setting,
+			   unsigned long expected)
+{
+	struct policy_setting *actual = NULL;
+	size_t count = 0, i;
+	bool match = false;
+
+	if (!read_settings(group, &actual, &count)) {
+		for (i = 0; i < count; i++) {
+			if (!same_setting(setting, &actual[i]))
+				continue;
+			match = actual[i].value == expected;
+			break;
+		}
+	}
+	free(actual);
+	if (!match)
+		ksft_print_msg("%s: unexpected value for %s:%u\n",
+			       group, setting->resource, setting->domain);
+	return match;
+}
+
+static int pick_setting(const char *policy, const struct policy_setting *settings,
+			size_t count, const struct policy_setting *exclude,
+			bool bandwidth, struct policy_setting *selected,
+			unsigned long *value)
+{
+	size_t i;
+
+	for (i = 0; i < count; i++) {
+		const struct policy_setting *s = &settings[i];
+		unsigned long candidate;
+		unsigned int step;
+		int ret;
+
+		if (bandwidth != !strcmp(s->resource, "MB") ||
+		    (exclude && same_setting(exclude, s)))
+			continue;
+
+		if (bandwidth) {
+			unsigned int min_bw;
+
+			if (resource_info_unsigned_get("MB", "bandwidth_gran", &step))
+				return -EIO;
+			if (!step || s->value < step)
+				continue;
+			candidate = s->value - step;
+			if (resource_info_unsigned_get("MB", "min_bandwidth", &min_bw))
+				return -EIO;
+			if (candidate < min_bw)
+				continue;
+		} else {
+			if (resource_info_unsigned_get(s->resource, "min_cbm_bits", &step))
+				return -EIO;
+			/* Keep the test allocation nonempty when zero bits are allowed. */
+			if (!step)
+				step = 1;
+			if (step >= sizeof(candidate) * CHAR_BIT || !s->value)
+				continue;
+			candidate = create_bit_mask(__builtin_ctzl(s->value), step);
+			if (candidate == s->value || (candidate & s->value) != candidate)
+				continue;
+		}
+		ret = write_setting(policy, s, candidate);
+		if (ret == -EOPNOTSUPP || ret == -EINVAL)
+			continue;
+		if (ret)
+			return ret;
+		*selected = *s;
+		*value = candidate;
+		return 0;
+	}
+	return -EOPNOTSUPP;
+}
+
+static bool expect_text(const char *path, const char *expected)
+{
+	char line[128];
+	FILE *fp = fopen(path, "r");
+	bool match;
+
+	if (!fp)
+		return false;
+	match = fgets(line, sizeof(line), fp) && !strcmp(line, expected);
+	fclose(fp);
+	if (!match)
+		ksft_print_msg("%s: expected %s", path, expected);
+	return match;
+}
+
+static bool root_has_test_task(void)
+{
+	FILE *fp = fopen(RESCTRL_PATH "/tasks", "r");
+	int pid;
+	bool found = false;
+
+	if (!fp)
+		return false;
+	while (fscanf(fp, "%d", &pid) == 1) {
+		if (pid == getpid()) {
+			found = true;
+			break;
+		}
+	}
+	fclose(fp);
+	return found;
+}
+
+static bool policy_feature_check(const struct resctrl_test *test)
+{
+	return !access(RESCTRL_PATH "/policies", F_OK);
+}
+
+static int run_policy_test(const struct resctrl_test *test,
+			   const struct user_params *uparams)
+{
+	struct policy_setting *settings = NULL, cache, second;
+	unsigned long cache_val, second_val, wanted;
+	size_t count = 0;
+	int ret;
+
+	if (mkdir(POLICY_CACHE, 0755) || mkdir(POLICY_SECOND, 0755) ||
+	    mkdir(POLICY_OVERLAP, 0755))
+		return -errno;
+
+	ret = read_settings(RESCTRL_PATH, &settings, &count);
+	if (!ret)
+		ret = pick_setting(POLICY_CACHE, settings, count, NULL, false,
+				   &cache, &cache_val);
+	if (!ret) {
+		ret = pick_setting(POLICY_SECOND, settings, count, &cache, true,
+				   &second, &second_val);
+		if (ret == -EOPNOTSUPP)
+			ret = pick_setting(POLICY_SECOND, settings, count, &cache, false,
+					   &second, &second_val);
+	}
+	free(settings);
+	if (ret == -EOPNOTSUPP)
+		return KSFT_SKIP;
+	if (ret)
+		return ret;
+
+	if (resctrl_write_file(POLICY_CACHE "/schemata", "bad\n") != -EINVAL ||
+	    mkdir(POLICY_TEMP, 0755) || !expect_text(INFO_PATH "/last_cmd_status", "ok\n") ||
+	    resctrl_write_file(POLICY_CACHE "/schemata", "bad\n") != -EINVAL ||
+	    rmdir(POLICY_TEMP) || !expect_text(INFO_PATH "/last_cmd_status", "ok\n"))
+		return -EIO;
+
+	if (mkdir(GROUP_A, 0755) || mkdir(GROUP_B, 0755))
+		return errno == ENOSPC ? KSFT_SKIP : -errno;
+	if (!expect_text(GROUP_A "/policy", "default\n") ||
+	    !expect_text(GROUP_B "/policy", "default\n"))
+		return -EIO;
+
+	ret = resctrl_write_file(GROUP_A "/policy", "cache secondary\n");
+	if (!ret)
+		ret = resctrl_write_file(GROUP_B "/policy", "cache\n");
+	if (ret)
+		return ret == -ENOSPC ? KSFT_SKIP : ret;
+
+	if (!expect_setting(GROUP_A, &cache, cache_val) ||
+	    !expect_setting(GROUP_B, &cache, cache_val) ||
+	    !expect_setting(GROUP_A, &second, second_val) ||
+	    !expect_setting(GROUP_B, &second, second.value))
+		return -EIO;
+
+	if (write_setting(POLICY_OVERLAP, &cache, cache.value) ||
+	    resctrl_write_file(GROUP_A "/policy", "cache overlap\n") != -EINVAL ||
+	    !expect_text(GROUP_A "/policy", "cache secondary\n"))
+		return -EIO;
+	if (rmdir(POLICY_CACHE) != -1 || errno != EBUSY)
+		return -EIO;
+
+	wanted = cache.value;
+	ret = write_setting(POLICY_CACHE, &cache, cache.value);
+	if (ret == -ENOSPC) {
+		if (!expect_text(INFO_PATH "/last_cmd_status",
+				 "No free hardware policy entries\n"))
+			return -EIO;
+		wanted = cache_val;
+	} else if (ret) {
+		return ret;
+	}
+	if (!expect_setting(GROUP_A, &cache, wanted) ||
+	    !expect_setting(GROUP_B, &cache, wanted))
+		return -EIO;
+
+	if (resctrl_write_file(GROUP_A "/policy", "default\n") ||
+	    !expect_text(GROUP_A "/policy", "default\n") ||
+	    !expect_setting(GROUP_A, &cache, cache.value) ||
+	    !expect_setting(GROUP_A, &second, second.value))
+		return -EIO;
+
+	if (!mkdir(LEGACY_GROUP, 0755)) {
+		if (write_setting(LEGACY_GROUP, &cache, cache_val) ||
+		    !expect_setting(LEGACY_GROUP, &cache, cache_val) ||
+		    !expect_setting(GROUP_A, &cache, cache.value) ||
+		    rmdir(LEGACY_GROUP))
+			return -EIO;
+	} else if (errno != ENOSPC) {
+		return -errno;
+	}
+
+	if (resctrl_write_file(GROUP_A "/tasks", "0\n") ||
+	    rmdir(GROUP_A) || !root_has_test_task() || rmdir(GROUP_B) ||
+	    rmdir(POLICY_CACHE) || rmdir(POLICY_SECOND) || rmdir(POLICY_OVERLAP))
+		return -EIO;
+	return 0;
+}
+
+struct resctrl_test policy_test = {
+	.name = "policy",
+	.mount_options = "policy",
+	.feature_check = policy_feature_check,
+	.run_test = run_policy_test,
+};
diff --git a/tools/testing/selftests/resctrl/resctrl.h b/tools/testing/selftests/resctrl/resctrl.h
index 03b4500c1..6661fd71a 100644
--- a/tools/testing/selftests/resctrl/resctrl.h
+++ b/tools/testing/selftests/resctrl/resctrl.h
@@ -97,6 +97,7 @@ struct user_params {
  * @group:		Test group - a common name for tests that share some characteristic
  *			(e.g., L3 CAT test belongs to the CAT group). Can be NULL
  * @resource:		Resource to test (e.g., MB, L3, L2, etc.)
+ * @mount_options:	Options to pass when mounting resctrl
  * @vendor_specific:	Bitmask for vendor-specific tests (can be 0 for universal tests)
  * @disabled:		Test is disabled
  * @feature_check:	Callback to check required resctrl features
@@ -107,6 +108,7 @@ struct resctrl_test {
 	const char	*name;
 	const char	*group;
 	const char	*resource;
+	const char	*mount_options;
 	unsigned int	vendor_specific;
 	bool		disabled;
 	bool		(*feature_check)(const struct resctrl_test *test);
@@ -166,8 +168,9 @@ unsigned int get_vendor(void);
 bool check_resctrlfs_support(void);
 int filter_dmesg(void);
 int get_domain_id(const char *resource, int cpu_no, int *domain_id);
-int mount_resctrlfs(void);
+int mount_resctrlfs(const char *options);
 int umount_resctrlfs(void);
+int resctrl_write_file(const char *path, const char *text);
 bool resctrl_resource_exists(const char *resource);
 bool resctrl_mon_feature_exists(const char *resource, const char *feature);
 bool resource_info_file_exists(const char *resource, const char *file);
@@ -245,5 +248,6 @@ extern struct resctrl_test cmt_test;
 extern struct resctrl_test l3_cat_test;
 extern struct resctrl_test l3_noncont_cat_test;
 extern struct resctrl_test l2_noncont_cat_test;
+extern struct resctrl_test policy_test;
 
 #endif /* RESCTRL_H */
diff --git a/tools/testing/selftests/resctrl/resctrl_tests.c b/tools/testing/selftests/resctrl/resctrl_tests.c
index 02894ea79..6e887b84b 100644
--- a/tools/testing/selftests/resctrl/resctrl_tests.c
+++ b/tools/testing/selftests/resctrl/resctrl_tests.c
@@ -21,6 +21,7 @@ static struct resctrl_test *resctrl_tests[] = {
 	&l3_cat_test,
 	&l3_noncont_cat_test,
 	&l2_noncont_cat_test,
+	&policy_test,
 };
 
 static bool detect_aarch64(void)
@@ -124,7 +125,7 @@ static int test_prepare(const struct resctrl_test *test)
 		return res;
 	}
 
-	res = mount_resctrlfs();
+	res = mount_resctrlfs(test->mount_options);
 	if (res) {
 		signal_handler_unregister();
 		ksft_print_msg("Failed to mount resctrl FS\n");
@@ -170,7 +171,13 @@ static void run_single_test(const struct resctrl_test *test, const struct user_p
 		return;
 	}
 
-	if (test_prepare(test)) {
+	ret = test_prepare(test);
+	if (test->mount_options && (ret == -EOPNOTSUPP || ret == -ENODEV ||
+				    ret == -EINVAL)) {
+		ksft_test_result_skip("Mount options unavailable for %s\n", test->name);
+		return;
+	}
+	if (ret) {
 		ksft_exit_fail_msg("Abnormal failure when preparing for the test\n");
 		return;
 	}
@@ -182,7 +189,10 @@ static void run_single_test(const struct resctrl_test *test, const struct user_p
 	}
 
 	ret = test->run_test(test, uparams);
-	ksft_test_result(!ret, "%s: test\n", test->name);
+	if (ret == KSFT_SKIP)
+		ksft_test_result_skip("%s: required controls unavailable\n", test->name);
+	else
+		ksft_test_result(!ret, "%s: test\n", test->name);
 
 cleanup:
 	test_cleanup(test);
diff --git a/tools/testing/selftests/resctrl/resctrlfs.c b/tools/testing/selftests/resctrl/resctrlfs.c
index b9c1bfb6c..810e60dee 100644
--- a/tools/testing/selftests/resctrl/resctrlfs.c
+++ b/tools/testing/selftests/resctrl/resctrlfs.c
@@ -54,24 +54,27 @@ static int find_resctrl_mount(char *buffer)
 
 /*
  * mount_resctrlfs - Mount resctrl FS at /sys/fs/resctrl
+ * @options: mount options, or NULL for a default mount
  *
  * Mounts resctrl FS. Fails if resctrl FS is already mounted to avoid
  * pre-existing settings interfering with the test results.
  *
  * Return: 0 on success, < 0 on error.
  */
-int mount_resctrlfs(void)
+int mount_resctrlfs(const char *options)
 {
 	int ret;
 
 	ret = find_resctrl_mount(NULL);
 	if (ret != -ENOENT)
-		return -1;
+		return ret ?: -EBUSY;
 
 	ksft_print_msg("Mounting resctrl to \"%s\"\n", RESCTRL_PATH);
-	ret = mount("resctrl", RESCTRL_PATH, "resctrl", 0, NULL);
-	if (ret)
+	ret = mount("resctrl", RESCTRL_PATH, "resctrl", 0, options);
+	if (ret) {
+		ret = -errno;
 		ksft_perror("mount");
+	}
 
 	return ret;
 }
@@ -689,6 +692,21 @@ int write_bm_pid_to_resctrl(pid_t bm_pid, const char *ctrlgrp, const char *mongr
 	return ret;
 }
 
+int resctrl_write_file(const char *path, const char *text)
+{
+	size_t len = strlen(text);
+	int fd, ret;
+	ssize_t written;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+	written = write(fd, text, len);
+	ret = written < 0 ? -errno : written == len ? 0 : -EIO;
+	close(fd);
+	return ret;
+}
+
 /*
  * write_schemata - Update schemata of a con_mon grp
  * @ctrlgrp:		Name of the con_mon grp
@@ -705,7 +723,7 @@ int write_schemata(const char *ctrlgrp, char *schemata, int cpu_no,
 		   const char *resource)
 {
 	char controlgroup[1024], reason[128], schema[1024] = {};
-	int domain_id, fd, schema_len, ret = 0;
+	int domain_id, schema_len, ret = 0;
 
 	if (!schemata) {
 		ksft_print_msg("Skipping empty schemata update\n");
@@ -734,25 +752,10 @@ int write_schemata(const char *ctrlgrp, char *schemata, int cpu_no,
 		goto out;
 	}
 
-	fd = open(controlgroup, O_WRONLY);
-	if (fd < 0) {
-		snprintf(reason, sizeof(reason),
-			 "open() failed : %s", strerror(errno));
-		ret = -1;
-
-		goto err_schema_not_empty;
-	}
-	if (write(fd, schema, schema_len) < 0) {
+	ret = resctrl_write_file(controlgroup, schema);
+	if (ret)
 		snprintf(reason, sizeof(reason),
-			 "write() failed : %s", strerror(errno));
-		close(fd);
-		ret = -1;
-
-		goto err_schema_not_empty;
-	}
-	close(fd);
-
-err_schema_not_empty:
+			 "write failed: %s", strerror(-ret));
 	schema[schema_len - 1] = 0;
 out:
 	ksft_print_msg("Write schema \"%s\" to resctrl FS%s%s\n",
-- 
2.39.2 (Apple Git-143)

