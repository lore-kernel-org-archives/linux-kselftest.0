Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468170;
	b=AorrFdB5sSKQp9KcXfVz932uQdO194WS7qZv9Oq8xzu6GI5aWuT5wQelzhk4sEUAAsEs
	 6XBAz3AAftT+vbNur9Let8E9P2QBCqtdeI7NhZmtFalK19I35rAKlW5EaiAtQGhkgEVqG
	 U2nALb6+uOgysAiytZoCpHo1Oe/3AHnCdUkhP2yMaNENsPYWk3ddt0+HDNyog6iduNigP
	 ca+0d3vXCqkyrzup/YczvUCE2vadnRCD8qoV+nbKIptubXqFR+emXNMLEoB0DLR1+LnZL
	 BRnKosDgCDyLZDtPyA13GvrC8u9kBbJmoW4jmgAJtEnToayhEb4nmqso02gXTKqdybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
	b=dfnYWjc6z+sFXOZcutL00QxScxbDyTy1rcYYqbvqoyXq5YpKKdvvfnFR4OE9zgalAMUD
	 KqCF+Nf3lLIH9BKWdDj2ylPMA5DBgt8SOrS7gwpgm+GoWsO+RlYkQsH9U8MTYGtFRgbaL
	 d+0GTZZrtX+VMS1fpnFyYLQArQbge1vcf4QJdCGiZTlWLrAMNK9qaDafMl/TDgW6riYhp
	 UiTGXz1ATsNYOajVf8SKStgsD4ZirAcDE2Du/CMCQxUcI0x+aBaaoU6ozDgUw8+g7/vBK
	 eEO4dLPo7eyxdwRR8QqrzcI3j7TF1tz6NX+UyRE71tmwjxZSK1yVgudkfOjZRl3SFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJsToVQU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0B9606A330
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJsToVQU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso2448583eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468170; x=1797072970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=yJsToVQUX7bl8CT6kuP6yt/6CVhMiN2mhxjlkphbme8hrJCR+f6+u2kyLJnoFdgs68
         oPUOMwLvnkcqvh2z+NdXOrSMrj1hew8kOWIfYUNYT4WaprhgJcB6sHnPlN9wfpFtVpCu
         YzX7XQkkoMTXgGe7FPe8Wg89wBGWQkBSw4xOeqvCfTb3B5ihSc8MlA1kSTENl6pxTf6D
         VxLICa5LgFOIMu0anQ0zIDYGIPXN9GV9awJWhLLwt53a+ItMIiQOtDe6Tr0/z3b7kLwv
         V1aN14ZbmmPShNwk/UXe3VNbfI/e5X8NCxMOqRdKqO4p/W6ktY3gWXzCHFqadKJM1rGZ
         Eifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468170; x=1797072970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=CeVOX6LKb8zBbYCOPIWxSImNuttPY8JnWy/07WuoXpEnFNJpG/FfjRPStWYkM7rW+1
         1YZS8yOeLrMP8/9HZTxmMz+nUHSgpgbyWLU60Frzg14PnpYVYHjjlcc/WZLrcFaRJp5t
         eEKqIFVg5UqL8OCVwEd+HZT+pA1e20NzY2fajtGWCJ2Zi49EAaEYSNR7huQ3svmkIxEj
         P7HLpTQJYvQHEW/dRpBHbPjMpcQNTH/HWv4RUzx4nKsOC+0mMqChIGaH0hFk1yjHTK2n
         OEN5jw7wiCyveXwzXI3aRd4GNLX5qS1VzTrtB/1E/SItCigC8VRVGdpTV8DFKl1Ya1o0
         ueEA==
X-Forwarded-Encrypted: i=1; AL+hErEK4gcCc1eNU7ERs3s75fMXQLRBQrdbPqchp7n48x3wCOd2lUT1Wmcu5mksiY5S/S8Gt6IpVgFSHY6PlNtYv4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYzqYICHOEWgoEE5uKlAgjzwDmLyXLOPTiL3n3zOPpyaVjEmwm
	p8ZPWrODQIWL7gmAXjVueLOYOVYc45DLt6xxqfDwALIumNG+AvMftDM8
X-Gm-Gg: AZFdTZdECeQlBX66ibW+vyf05fCiXD/t0FNX42ADd7R67wnvE24NjDoWNpVaR7j1TsZ
	5U3vWo+iACx++aaBFY+H3QPa/0Q8qpxSp0AXdN1ZXdaDbAeQbhnHibQvwgGA+u7OWJ8xmr1dctm
	xgMJeaIpIEWYYTjkDr4EfEvqNdOWOuuEDORkEZI2k0zQQzBpGd0h8HwPTikKfXfuvs2C+ktWyJJ
	2W2EEBARV1Ay8MZxj6YnP9M22802AJWx4CHYYi8J6lIWhL8ig6aioDT866CjJmuOf95e+mQ19Sf
	Gtnv2fsq4XjQF4hI5T/rw+c6XPepatP3XNdOlHwrq4wRZXu4NHKVemp1MbKqKwPoegp4Dpl6mh3
	2OUbLWSvJ/qGGcFoAFscCIORtwz3yoaWUwWeeg4JtDWgbfhRpZFv6iwKv+in11cv8wJmYljVISz
	IWxy8jxdUnpY7CmWC3on4HeGqnwT4KyIH6LCOi41sJfhrV/pibFt4V90xueAe0xi6UrPb/ddrrH
	waz/sFZEcBfZTbZXE9ZK2y8BKl2vzVVCeQ7kKsppr4SoF07j7RRMiNV9l1leKT77Sw+TuyVxwxo
	Q/MrVJkXq2mk0g90aUc3KvnMwiwR78Wxw/IDDHXto6qJ7it2QdRteIbpAHFlQ8sEZQ==
X-Received: by 2002:a05:7300:7b27:b0:386:b494:8642 with SMTP id 5a478bee46e88-38762d2be7dmr1863298eec.13.1796468169404;
        Sat, 05 Dec 2026 02:56:09 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:08 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE
Date: Sat,  5 Dec 2026 10:55:47 +0000
Message-ID: <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

Add mdwe_execstack, a helper linked with -z execstack. It exits 1 if
its stack is writable and executable, and 0 if not. Add an exec_stack
test that runs it in each mdwe variant. Where MDWE is inherited across
exec ("enabled" and "inherited"), the stack must not be writable and
executable. In the other variants it must be, as the marking asks.

The helper checks that its own PT_GNU_STACK has PF_X, and the test is
skipped if not. So a build that loses -z execstack can't pass the test.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..5e0de1666e2f 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -98,6 +98,7 @@ TEST_GEN_FILES += split_huge_page_test
 TEST_GEN_FILES += ksm_tests
 TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
+TEST_GEN_FILES += mdwe_execstack
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
 TEST_GEN_FILES += hugetlb_dio
@@ -267,6 +268,8 @@ $(OUTPUT)/migration: LDLIBS += -lnuma
 
 $(OUTPUT)/rmap: LDLIBS += -lnuma
 
+$(OUTPUT)/mdwe_execstack: LDFLAGS += -z execstack
+
 local_config.mk local_config.h_gen: check_config.sh
 	@{ $(patsubst @%,%,$(call msg,CHK,config,$@)) :; } >&2
 	$(Q)CC="$(CC)" CFLAGS="$(CFLAGS)" ./check_config.sh
diff --git a/tools/testing/selftests/mm/mdwe_execstack.c b/tools/testing/selftests/mm/mdwe_execstack.c
new file mode 100644
index 000000000000..820d8821d650
--- /dev/null
+++ b/tools/testing/selftests/mm/mdwe_execstack.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for mdwe_test, linked with -z execstack so that its PT_GNU_STACK
+ * asks for an executable stack. Exits 1 if its stack is writable and
+ * executable, 0 if not, 2 if it can't tell, and 4 (KSFT_SKIP) if it wasn't
+ * linked with -z execstack after all.
+ */
+#include <link.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/auxv.h>
+
+static int asks_for_exec_stack(void)
+{
+	const ElfW(Phdr) *phdr = (const void *)getauxval(AT_PHDR);
+	unsigned long i, n = getauxval(AT_PHNUM);
+
+	for (i = 0; phdr && i < n; i++)
+		if (phdr[i].p_type == PT_GNU_STACK)
+			return !!(phdr[i].p_flags & PF_X);
+	return 0;
+}
+
+int main(void)
+{
+	char line[256], perms[5];
+	FILE *f;
+
+	if (!asks_for_exec_stack())
+		return 4;
+	f = fopen("/proc/self/maps", "r");
+	if (!f)
+		return 2;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strstr(line, "[stack]"))
+			continue;
+		fclose(f);
+		if (sscanf(line, "%*s %4s", perms) != 1)
+			return 2;
+		return perms[1] == 'w' && perms[2] == 'x';
+	}
+	fclose(f);
+	return 2;
+}
diff --git a/tools/testing/selftests/mm/mdwe_test.c b/tools/testing/selftests/mm/mdwe_test.c
index 647779653da0..3d79d370d702 100644
--- a/tools/testing/selftests/mm/mdwe_test.c
+++ b/tools/testing/selftests/mm/mdwe_test.c
@@ -7,8 +7,10 @@
 #include <linux/mman.h>
 #include <linux/prctl.h>
 
+#include <limits.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <sys/auxv.h>
 #include <sys/prctl.h>
 #include <sys/wait.h>
@@ -284,6 +286,47 @@ TEST_F(mdwe, mmap_FIXED)
 	EXPECT_EQ(p, self->p);
 }
 
+TEST_F(mdwe, exec_stack)
+{
+	/* Without MDWE after exec, the marking gives a writable executable stack */
+	int expect_wx = !(variant->enabled && variant->inherit);
+	char helper[PATH_MAX], *slash;
+	ssize_t len;
+	pid_t pid;
+	int status;
+
+	len = readlink("/proc/self/exe", helper, sizeof(helper) - sizeof("mdwe_execstack"));
+	if (len <= 0)
+		SKIP(return, "can't read /proc/self/exe");
+	helper[len] = '\0';
+	slash = strrchr(helper, '/');
+	ASSERT_NE(slash, NULL);
+	strcpy(slash + 1, "mdwe_execstack");
+	if (access(helper, X_OK))
+		SKIP(return, "mdwe_execstack not found");
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		execl(helper, helper, (char *)NULL);
+		perror("execl mdwe_execstack");
+		_exit(126);
+	}
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status)) {
+		TH_LOG("mdwe_execstack killed by signal %d", WTERMSIG(status));
+	}
+	if (WEXITSTATUS(status) == KSFT_SKIP)
+		SKIP(return, "mdwe_execstack wasn't linked with -z execstack");
+	ASSERT_LT(WEXITSTATUS(status), 2) {
+		TH_LOG("mdwe_execstack failed with %d", WEXITSTATUS(status));
+	}
+	EXPECT_EQ(WEXITSTATUS(status), expect_wx) {
+		TH_LOG("the stack is %swritable and executable after exec",
+		       WEXITSTATUS(status) ? "" : "not ");
+	}
+}
+
 TEST_F(mdwe, arm64_BTI)
 {
 	int ret;
-- 
2.53.0

