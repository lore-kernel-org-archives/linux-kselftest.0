Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005913;
	b=NKUclpSwIHqjdvE1vmt0UOat+jjwPrqBYeFgESOSdU0LD1BnMf58lpUCKcobxWP0W/8K
	 2Om+A5Fet46C9kG9aYKGiYuGtWK96N2eFMGZrDRhV6mpUsX/IAkbqVXSVJei6qj8R62Gb
	 lVZifpaPedi7ZB+XZsmPkuTTFRfVC7hj9Jiq1zX2lSoUlUrw74fx3uUf8PR9jJWGbdX3a
	 r690vBb04MlpgEADCHCPMtTR1/AlswTe8T6cz5ODiMohm148qWvRnFdVjp0q4nD2OBepv
	 NbbuGpqUw4NNhrQVzPZymS3grEMaLey6aNWPODr2Ay1AELo7LUrXH4gQsSeCnJfkOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=;
	b=Ci9AEnWbVqiPAa0quRkEeCxv1vpX6eUFxlfxC0VYqWebUknX5r/v0b2DR6r6D+iGXtIB
	 r1rKTZ7R+sfKjw6OcUejXM8IsNkI32fL5Sw0SxX6TooPsaiLFC5aAwIRmlbm4+uWeG8kY
	 TlE8iSpmFOq+eaKac56VEpKkNmnEnyrlkmSit0rO6QJanorroAz+pXij94yX0UywOQuj+
	 fGolOx4ZlCLYaBqBrCLtnnGS747WfM2pDY2k+ktZVbyD1ZGP3yjA5vFeV+HN+ozhDw7pD
	 /GmPKu3NyZLs9nmL+Pn0eMS5P5G8EyFbyjRoW0Tfl6XHIfYtJzlfy9KQ6Ex0TiQfZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BS1gQTAG;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50B4606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50B4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BS1gQTAG
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2210811a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005912; x=1796610712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=;
        b=BS1gQTAGkK6zEU5Yw6DTs0I50BTINL+mlq7yDEiT7V0dZHbHS7KzH1QybPGC3VtOzm
         8DPlXBQLKtTQiPDoDZfhcU3XVPQgZtUSl60p9V2CdZHJnI/hGIIG57rJXvQz23mo+PAb
         FmArfccRAEEbv98QIfgGNpTeGlh7+DnOP9UD6MkNT0OBwmEs+nbQC4tf262D0NTN9Eqo
         o2rw31ysguos7cz8z+faLD2iOBrqapXNukUnmT+qCy7YoJOT272QYB6txC7YNcZaloHN
         YBdhd0umO3ewYXjNAPus0S2OBFrW2gbyVWurPEhbRB9yaIjz9T7M7ws2y7xah7rXLCZZ
         zWaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005912; x=1796610712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=;
        b=rrehYoQ7Ok1a/1SnzAVxo7z6MuQQBkFSyCniBeQaxtWUD2oEoM0iI7rVzEB0STbXJs
         Bu700suyiAbJKLxd4mGyllpMiK12dPiYoFhbC8LzEKACEbTXCF3u0yq3iQ4bk7Z50jHu
         u8D8VYek/q0Ijmgx4O+d1ns3IpJax2ucMS1Ctyf3J+IGaSXSkCztJ912sHrEqjQGAN4G
         pXgKgLs61xnSzvabGAY31/eylomSthKlzU4fiazcpaY5FB3xHA5X+rw80HMBHAxhVhtM
         juxORO4McUwmbvvfesS6dc8pDFzFuPp/ATxi2w6PVuY9iJs+A5GPbj68LN9XHGpBCjJg
         Pr6A==
X-Forwarded-Encrypted: i=1; AL+hErEHneh49KOAY8KBH+kARQcHVD8CHg6jaXY3phPtQAzhqnpmxK2uae3Gla4joyGzU3CE5bV0Iw8iQs8mD/1CaWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iUYZTjBvvFsbdN8THrtIaglxxnfk91Ag9c71jLmpIfJaDM+0P
	Ppwirg8DmEJddnMbU3HPzKdH7xwJCfTowgrIwKdfdmusbKX7UbB1j0WfCp+iUNFXCbg=
X-Gm-Gg: AZFdTZfmyPEVmaKw1K/L5o4U+JlRiAERqOjsqk8Jjc3++mBXnssKGs3541heot5bNB8
	M6Dp0qtD9+ruGoV2DbH5JtD/G1WA0zXyWAwFdV/643DOJ29UJYDWBjtrCscfJexykwQD4/3Y4TM
	2lp6QKLcSLoRofEDe5QbwQsJywJpfMaI8ZBQigTovxs6Z7QXJegjOIrTOz2yRNk7kbkQO3dG/l8
	f8HwfNklYMSCUlvh24UnDHcMSnRlUgRN9YdWY76YhRBQ9tbazyLtG+yefc4e2JhKJcafUu0+ESL
	JgCns+FQ2ItcrUTKWfzJqS1di6Lv1fLFJXDzFpHwFu7XvGI/fWVvkmh40ckp7XlhuOdKtCS2aSl
	+dJIUrzCq7UsOHyeUzP48nYnPbAtOQYziQslEMvxqaJ8mBKY1UuhqR3g4qesgHs7Z0laB9kGQwR
	ZXkHPZDjxUgcxJ9sPwshzBE9qPtwmnIg+a8nDrsjjNj2DArptYVDBcA0uZkZlD046GxmFXyIB6j
	wpwyuBCdoFm2DDWH52blyzR/nYCUK6quWz1B6Wzx6MSkKjlNUQfzNlQdHgwk8FM+V1jF/tRYwn9
	OKFPqQp3Bhja7j22J+rg+CW5LVZ3kvrCYbiRFAzfXSAM/fB3iJAmCs8fHS3ypnwixBe4
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr23110615a91.3.1796005911990;
        Sun, 29 Nov 2026 18:31:51 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:51 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 12/13] selftests/resctrl: Add a test for control ID allocation and reuse
Date: Mon, 30 Nov 2026 10:29:28 +0800
Message-Id: <20261130022929.71748-13-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

A control group that reads the root policy may either share the root
entry or own a private entry with the same value. Add a CTRL_ID test that
distinguishes controller-local and identity modes with a root policy
update, checks that same-value writes allocate private entries, releases
and reuses an entry after exhaustion, and verifies that a reused direct
ID does not retain the previous policy.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++++++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   1 +
 .../testing/selftests/resctrl/resctrl_tests.c |   1 +
 3 files changed, 382 insertions(+)
 create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c

diff --git a/tools/testing/selftests/resctrl/ctrl_id_test.c b/tools/testing/selftests/resctrl/ctrl_id_test.c
new file mode 100644
index 0000000000000..e9b26ff2d6b5e
--- /dev/null
+++ b/tools/testing/selftests/resctrl/ctrl_id_test.c
@@ -0,0 +1,380 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test the relationship between resctrl control groups and hardware entries.
+ */
+#include "resctrl.h"
+
+#include <fcntl.h>
+
+#define CTRL_ID_MAX_GROUPS	64
+#define CTRL_ID_NAME_LEN	64
+#define CTRL_ID_VALUE_LEN	64
+
+struct ctrl_id_group {
+	char name[CTRL_ID_NAME_LEN];
+	bool created;
+};
+
+struct ctrl_id_ctx {
+	struct ctrl_id_group groups[CTRL_ID_MAX_GROUPS];
+	char root_value[CTRL_ID_VALUE_LEN];
+	const char *resource;
+	int domain_id;
+	bool root_changed;
+};
+
+static struct ctrl_id_ctx ctrl_id_ctx;
+
+static int ctrl_id_schemata_path(char *path, size_t size, const char *group)
+{
+	int len;
+
+	if (group)
+		len = snprintf(path, size, "%s/%s/schemata", RESCTRL_PATH,
+			       group);
+	else
+		len = snprintf(path, size, "%s/schemata", RESCTRL_PATH);
+
+	if (len < 0 || (size_t)len >= size)
+		return -ENAMETOOLONG;
+
+	return 0;
+}
+
+static int ctrl_id_read_policy(const char *group, char *value, size_t size)
+{
+	char path[PATH_MAX];
+	char *line = NULL;
+	size_t line_size = 0;
+	FILE *fp;
+	int ret;
+
+	ret = ctrl_id_schemata_path(path, sizeof(path), group);
+	if (ret)
+		return ret;
+
+	fp = fopen(path, "r");
+	if (!fp)
+		return -errno;
+
+	ret = -ENOENT;
+	while (getline(&line, &line_size, fp) >= 0) {
+		char *entry;
+		char *resource_line = line;
+		char *saveptr;
+		size_t resource_len;
+
+		while (isspace(*resource_line))
+			resource_line++;
+		resource_len = strlen(ctrl_id_ctx.resource);
+		if (strncmp(resource_line, ctrl_id_ctx.resource, resource_len) ||
+		    resource_line[resource_len] != ':')
+			continue;
+
+		entry = strtok_r(resource_line + resource_len + 1, ";\n",
+				 &saveptr);
+		while (entry) {
+			char current[CTRL_ID_VALUE_LEN];
+			unsigned int domain;
+			int len;
+
+			if (sscanf(entry, "%u=%63s", &domain, current) == 2 &&
+			    domain == ctrl_id_ctx.domain_id) {
+				len = snprintf(value, size, "%s", current);
+				if (len < 0 || (size_t)len >= size)
+					ret = -ENOSPC;
+				else
+					ret = 0;
+				goto out;
+			}
+			entry = strtok_r(NULL, ";\n", &saveptr);
+		}
+	}
+
+out:
+	free(line);
+	fclose(fp);
+	return ret;
+}
+
+static int ctrl_id_write_policy(const char *group, const char *value)
+{
+	char path[PATH_MAX];
+	char schemata[256];
+	ssize_t written;
+	int fd;
+	int len;
+	int ret;
+
+	ret = ctrl_id_schemata_path(path, sizeof(path), group);
+	if (ret)
+		return ret;
+
+	len = snprintf(schemata, sizeof(schemata), "%s:%d=%s\n",
+		       ctrl_id_ctx.resource, ctrl_id_ctx.domain_id, value);
+	if (len < 0 || len >= sizeof(schemata))
+		return -ENAMETOOLONG;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+
+	written = write(fd, schemata, len);
+	ret = written < 0 ? -errno : 0;
+	close(fd);
+	if (!ret && written != len)
+		ret = -EIO;
+
+	return ret;
+}
+
+static int ctrl_id_create_group(unsigned int index)
+{
+	struct ctrl_id_group *group = &ctrl_id_ctx.groups[index];
+	char path[PATH_MAX];
+	int len;
+
+	len = snprintf(group->name, sizeof(group->name), "ctrl-id-%d-%u",
+		       getpid(), index);
+	if (len < 0 || len >= sizeof(group->name))
+		return -ENAMETOOLONG;
+
+	len = snprintf(path, sizeof(path), "%s/%s", RESCTRL_PATH,
+		       group->name);
+	if (len < 0 || len >= sizeof(path))
+		return -ENAMETOOLONG;
+
+	if (mkdir(path, 0755))
+		return -errno;
+
+	group->created = true;
+	return 0;
+}
+
+static int ctrl_id_remove_group(unsigned int index)
+{
+	struct ctrl_id_group *group = &ctrl_id_ctx.groups[index];
+	char path[PATH_MAX];
+	int len;
+
+	if (!group->created)
+		return 0;
+
+	len = snprintf(path, sizeof(path), "%s/%s", RESCTRL_PATH,
+		       group->name);
+	if (len < 0 || len >= sizeof(path))
+		return -ENAMETOOLONG;
+
+	if (rmdir(path))
+		return -errno;
+
+	group->created = false;
+	return 0;
+}
+
+static void ctrl_id_cleanup(void)
+{
+	int i;
+
+	if (ctrl_id_ctx.root_changed) {
+		ctrl_id_write_policy(NULL, ctrl_id_ctx.root_value);
+		ctrl_id_ctx.root_changed = false;
+	}
+
+	for (i = CTRL_ID_MAX_GROUPS - 1; i >= 0; i--)
+		ctrl_id_remove_group(i);
+
+	memset(&ctrl_id_ctx, 0, sizeof(ctrl_id_ctx));
+}
+
+static int ctrl_id_changed_policy(const char *original, char *changed,
+				  size_t size)
+{
+	unsigned int min_bits;
+	unsigned long candidate;
+	unsigned long mask;
+	unsigned int first;
+	char *end;
+	int len;
+
+	if (resource_info_unsigned_get(ctrl_id_ctx.resource, "min_cbm_bits",
+				       &min_bits))
+		return -ENOENT;
+
+	errno = 0;
+	mask = strtoul(original, &end, 16);
+	if (errno || *end || !mask)
+		return -EINVAL;
+
+	first = __builtin_ctzl(mask);
+	if (min_bits >= sizeof(mask) * 8 - first)
+		return -ERANGE;
+
+	candidate = ((1UL << min_bits) - 1) << first;
+	if (candidate == mask || (candidate & mask) != candidate)
+		return -ERANGE;
+
+	len = snprintf(changed, size, "%lx", candidate);
+	if (len < 0 || (size_t)len >= size)
+		return -ENAMETOOLONG;
+
+	return 0;
+}
+
+static bool ctrl_id_feature_check(const struct resctrl_test *test)
+{
+	unsigned int num_closids;
+
+	if (!resctrl_resource_exists(test->resource))
+		return false;
+
+	if (resource_info_unsigned_get(test->resource, "num_closids",
+				       &num_closids))
+		return false;
+
+	return num_closids >= 3;
+}
+
+static int ctrl_id_run_test(const struct resctrl_test *test,
+			    const struct user_params *uparams)
+{
+	char changed[CTRL_ID_VALUE_LEN];
+	char current[CTRL_ID_VALUE_LEN];
+	unsigned int num_closids;
+	unsigned int group_count;
+	unsigned int pending = 0;
+	bool local_mapping;
+	int ret;
+	unsigned int i;
+
+	memset(&ctrl_id_ctx, 0, sizeof(ctrl_id_ctx));
+	ctrl_id_ctx.resource = test->resource;
+
+	ret = get_domain_id(test->resource, uparams->cpu,
+			    &ctrl_id_ctx.domain_id);
+	if (ret)
+		return ret;
+
+	ret = resource_info_unsigned_get(test->resource, "num_closids",
+					 &num_closids);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_read_policy(NULL, ctrl_id_ctx.root_value,
+				  sizeof(ctrl_id_ctx.root_value));
+	if (ret)
+		return ret;
+
+	group_count = num_closids - 1;
+	if (group_count > CTRL_ID_MAX_GROUPS)
+		group_count = CTRL_ID_MAX_GROUPS;
+
+	for (i = 0; i < group_count; i++) {
+		ret = ctrl_id_create_group(i);
+		if (ret == -ENOSPC && i >= 2) {
+			group_count = i;
+			break;
+		}
+		if (ret)
+			return ret;
+		ret = ctrl_id_read_policy(ctrl_id_ctx.groups[i].name, current,
+					  sizeof(current));
+		if (ret || strcmp(current, ctrl_id_ctx.root_value))
+			return ret ?: -EINVAL;
+	}
+
+	ret = ctrl_id_write_policy(ctrl_id_ctx.groups[0].name,
+				   ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_changed_policy(ctrl_id_ctx.root_value, changed,
+				     sizeof(changed));
+	if (ret)
+		return ret;
+
+	ctrl_id_ctx.root_changed = true;
+	ret = ctrl_id_write_policy(NULL, changed);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_read_policy(ctrl_id_ctx.groups[0].name, current,
+				  sizeof(current));
+	if (ret || strcmp(current, ctrl_id_ctx.root_value))
+		return ret ?: -EINVAL;
+
+	ret = ctrl_id_read_policy(ctrl_id_ctx.groups[1].name, current,
+				  sizeof(current));
+	if (ret)
+		return ret;
+	if (!strcmp(current, changed))
+		local_mapping = true;
+	else if (!strcmp(current, ctrl_id_ctx.root_value))
+		local_mapping = false;
+	else
+		return -EINVAL;
+	ksft_print_msg("Detected %s control ID mode\n",
+		       local_mapping ? "controller-local" : "identity");
+
+	ret = ctrl_id_write_policy(NULL, ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+	ctrl_id_ctx.root_changed = false;
+
+	if (!local_mapping) {
+		ret = ctrl_id_write_policy(ctrl_id_ctx.groups[0].name,
+					   changed);
+		if (ret)
+			return ret;
+		ret = ctrl_id_remove_group(0);
+		if (ret)
+			return ret;
+		ret = ctrl_id_create_group(0);
+		if (ret)
+			return ret;
+		ret = ctrl_id_read_policy(ctrl_id_ctx.groups[0].name,
+					  current, sizeof(current));
+		if (ret)
+			return ret;
+		return strcmp(current, ctrl_id_ctx.root_value) ? -EINVAL : 0;
+	}
+
+	for (i = 1; i < group_count; i++) {
+		ret = ctrl_id_write_policy(ctrl_id_ctx.groups[i].name,
+					   ctrl_id_ctx.root_value);
+		if (ret == -ENOSPC) {
+			pending = i;
+			break;
+		}
+		if (ret)
+			return ret;
+	}
+
+	if (!pending) {
+		ksft_print_msg("Physical control entry exhaustion was not reached\n");
+		return 0;
+	}
+	ksft_print_msg("Physical entry exhaustion reached at test group %u\n",
+		       pending);
+
+	ret = ctrl_id_remove_group(0);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_write_policy(ctrl_id_ctx.groups[pending].name,
+				   ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+	ksft_print_msg("Released entry reused by test group %u\n", pending);
+
+	return 0;
+}
+
+struct resctrl_test ctrl_id_test = {
+	.name = "CTRL_ID",
+	.group = "CTRL_ID",
+	.resource = "L3",
+	.feature_check = ctrl_id_feature_check,
+	.run_test = ctrl_id_run_test,
+	.cleanup = ctrl_id_cleanup,
+};
diff --git a/tools/testing/selftests/resctrl/resctrl.h b/tools/testing/selftests/resctrl/resctrl.h
index a7556cdae0de3..6b727b080e0b8 100644
--- a/tools/testing/selftests/resctrl/resctrl.h
+++ b/tools/testing/selftests/resctrl/resctrl.h
@@ -244,5 +244,6 @@ extern struct resctrl_test cmt_test;
 extern struct resctrl_test l3_cat_test;
 extern struct resctrl_test l3_noncont_cat_test;
 extern struct resctrl_test l2_noncont_cat_test;
+extern struct resctrl_test ctrl_id_test;
 
 #endif /* RESCTRL_H */
diff --git a/tools/testing/selftests/resctrl/resctrl_tests.c b/tools/testing/selftests/resctrl/resctrl_tests.c
index dbcd5eea9fbc9..c706912b5ae3d 100644
--- a/tools/testing/selftests/resctrl/resctrl_tests.c
+++ b/tools/testing/selftests/resctrl/resctrl_tests.c
@@ -21,6 +21,7 @@ static struct resctrl_test *resctrl_tests[] = {
 	&l3_cat_test,
 	&l3_noncont_cat_test,
 	&l2_noncont_cat_test,
+	&ctrl_id_test,
 };
 
 static unsigned int detect_vendor(void)
-- 
2.39.2 (Apple Git-143)

