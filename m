Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007142;
	b=CJT7XuO4hXvuzS0A+RQqLGPjPrZuxL2D2oZr6GVhyie8/IeLCIr6ChQD40eG5ljcCJWA
	 xL9gQra5KtB8U/8iFrrDoPiI6xGoqWHNxbKSX0HoASP7eR2DITWyr7KQ0GPiFcoKpmCJq
	 680MiBdoZ7m0hqEpuqeciHVDXyeFQ8K/hA5V3N4nSr5A5sxWXO3C7MQj5T7ofSmBDNir6
	 LB7la3SNg2POGuI6XTZtlJqH07PVBv5ZzPQdL/wFtrdoYilEGVZ2AgGJEfnXUiF4/x9B8
	 qaybhOQjx4cx/pgtKt1oc8ySh0Kp4hP6ooY3Esv/R0lT5MT8J5MDtDvqEHQPPn8tY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
	b=EyiR9IQlVp2rv0yoecewk9HY4eJPnoz5YxAC1Q3TJ+F8No7G8oHK2aQUrTudmd6oSGvI
	 Aqgerd3SQkSHn6IK+fcJtg5s1HnWJxlM08UyOHxbWIwls5O/L/BVWeglEPSVpRBT19oW0
	 F6AasrD+HZd1Y+oSGOcScUckoqW27rvKf22K80IJI/vrvQ/TXm2tOgSQ+oWRT7FAW3OK8
	 sKY991TMvUplO3VDal+xcDKYIW+Ir3LJD/3Z84ffyG96BP4iIha1Mif07LJcPbqBHFfDG
	 G9yzrmd6Tp/BtPNmYei5gA9hdl4PaiMhdKbV5Dy4fvAqz4tYZHkbuRG05greK+BoOWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lhgqNBUV;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E25606A681
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E25606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lhgqNBUV
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921e822b7f1so11870736d6.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007141; x=1797611941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
        b=lhgqNBUVsTY7wgqxWSxWJBMwzqHu+InXUaiLjDNhZ/H4tx1tH7mk0H8H8A01ewlM3k
         kvIO7V4HPjroipWdhD016cyABYH6aXFNaY4RAJbqtYghtZzFrpkdqbIKLxpZtcytUcvN
         JG7vner1JODXMXC1cRDWk/K/5rwW4X+rdsBj0bx+S+VNvIz82yhZrAKt294XD/HBEbn8
         O2x4zR1jlOngHD4c6rr8xJsrTDZmp+GVfFNa2TGfjXmz4/N3zDu2HcMnJR3ZXdnmFCzv
         rALiSdNl3l32rwbJOzATcks/NcIIXrKwEAw08UE7ZLOYFlPEQa/VljGc/gzBVca9bSbV
         aaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007141; x=1797611941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
        b=LhBaYYr9StXnT69VFejivhPmPyd8B8sYbbuiyy4xUZi896oUwfanTgWB05tzrrFHiP
         LbU6mFVRXhWWr7ZI+aPCwEJxkUPGJqazxcuCPO137hUIMBnkIYwwGrr3TnUKjI603d7I
         003SFhHZ8Pn8CmBKwa+wQOV3qz61HHbvq6pevonBSwIxC/QSm3ywa/53p/p+E7ZgPR1l
         jJgjKfLsy1eLvSrVd2lWPNmWysZUTTM6scVqevFgzbrAIwZVYRxMrlGyc+JAPKrs7ieg
         Vjw5RpcDZYV2D5ri/r1ecXyMCTvGbEiq/kOehwbZOzfJNLjYYPGWbzzZfrb5tjs1X2Su
         6bmA==
X-Forwarded-Encrypted: i=1; AL+hErEUjgWIDLC7ZfVGfBzQWbQX/asgr+BPj7I3AidaXggi6khjhyBTUihJ5Xk9Oa5v9fzRTzNyKukK9dNnSUj/0oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpkBhAU3sd3m/FoIWA4oQ6j7e6KKPrZSkD+K17Q0vYWVKAb9zE
	GxvDzkh6IAVtZt8XZMVs8QwMh7Cd1zntQwkgnLjOlcpFk2CP/KFWCE0nJD098JmIZ94=
X-Gm-Gg: AZFdTZcYmE623KDQBXz+BJi4EQdtmHgIGV0S2MjLXt5OSgbr4wQIekNTwchK2tD9RdR
	y05B4jCfeDYB1oXxF7TK2uvMjbaSQIhr1NzZR992Nyz7HaHgfIiPYOeLsSQB1jpz+xF45o0uQrR
	eALEvLG3uSv0W6IY+QVJgSKYV2eJ7EdphL/thu4l0oWN+pSx5F276xbUPdR/X+cnEnRJq4UZwt8
	zEwZBKSlz8DbWkCJihIEXJm1EvOEbPrZNcNv8eI5Ca+v/iEYM7fZDtt10QZSw4glOvYSBTNevI1
	HF+/3s7UjRHyWzeJs62pYzhNa276K7/sJt1puOYoDfxz9vGwzvtzFKFh5BKrnbtDg4zpFFs9SSQ
	mLqZbgxGFEsxZD5+wtozLyVTzs/ZxcEmZR23jvsdM3qd8G28mgjuiTsgFvO1fAPM7WB7nTEjfBp
	HFDwsaXehYPOKFZNwN+P/Y0kdvjtEslwFBKE6xiB3RtNXwtekCl2vsQkWBS5OcNC68uPBHuKBqT
	n8P1cIPG9tRfopTZlcMGS0cQszsgfqOpo9oQoSnm9gVZ+CXjwNmUClehASVI1bG4o77pIgEKaCL
	Q4wlpTW/WSaUEZXik0BC2n7CoggkrBneRWPyiobAF43TKTFWhnQYT74Ti1eirLDIQWkH7+kediL
	FnZj8rd6XkiRBZT59uywggpkgcJi1
X-Received: by 2002:a05:6214:320f:b0:921:e061:fe1f with SMTP id 6a1803df08f44-923e574ab80mr43247126d6.41.1797007141486;
        Fri, 11 Dec 2026 08:39:01 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:01 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:42 -0500
Subject: [PATCH 6/6] selftests/mm: cover mempolicy nodemask bounds
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=6023;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=kINHdN5etzDspKFNPhPN7Y3mea7rDiKxW4Pg3EW6Fkw=;
 b=fuMGW+1gVehMOrXIzRq1Sp8dfpYlusMjQQTBsCNHT2uHATA9mhd/UHf7FI35Fo+hTSrQ42jma
 B7wTImn6VKnB20PHYn2St6qFQBy3ng7LFrWZ9vgIqRZEvJeQWfO9Y1V
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

Exercise the variable-sized nodemask ABI with set_mempolicy() and
get_mempolicy(). Check that input padding is ignored, significant bits
are validated, and masks ending at a guard page are not overread. Check
the largest permitted output buffer and oversized lengths that can
wrap the output-size calculation.

Run the same tests as a 32-bit binary on x86_64 when the existing
multilib probe succeeds. The guard-page case then covers odd numbers
of compat words without depending on the kernel's configured node
limit.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 3 files changed, 124 insertions(+)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..4617fd808076 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -76,6 +76,7 @@ ifneq (,$(filter $(ARCH),arm64 riscv riscv64 x86 x86_64 loongarch32 loongarch64)
 TEST_GEN_FILES += memfd_secret
 endif
 TEST_GEN_FILES += memory-failure
+TEST_GEN_FILES += mempolicy
 TEST_GEN_FILES += migration
 TEST_GEN_FILES += mkdirty
 TEST_GEN_FILES += mlock-random-test
@@ -127,6 +128,7 @@ endif
 
 ifeq ($(CAN_BUILD_I386),1)
 TEST_GEN_FILES += $(BINARIES_32)
+TEST_GEN_FILES += mempolicy_32
 endif
 
 ifeq ($(CAN_BUILD_X86_64),1)
@@ -201,6 +203,11 @@ $(OUTPUT)/uffd-wp-mremap: uffd-common.c
 $(OUTPUT)/protection_keys: pkey_util.c
 $(OUTPUT)/pkey_sighandler_tests: pkey_util.c
 
+$(OUTPUT)/mempolicy_32: CFLAGS += -m32
+$(OUTPUT)/mempolicy_32: mempolicy.c
+	$(call msg,CC,,$@)
+	$(Q)$(CC) $(CFLAGS) $^ $(LDLIBS) -o $@
+
 ifeq ($(ARCH),x86_64)
 BINARIES_32 := $(patsubst %,$(OUTPUT)/%,$(BINARIES_32))
 BINARIES_64 := $(patsubst %,$(OUTPUT)/%,$(BINARIES_64))
diff --git a/tools/testing/selftests/mm/mempolicy.c b/tools/testing/selftests/mm/mempolicy.c
new file mode 100644
index 000000000000..acf8ab090707
--- /dev/null
+++ b/tools/testing/selftests/mm/mempolicy.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <linux/mempolicy.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define BITS_PER_LONG (sizeof(unsigned long) * CHAR_BIT)
+
+FIXTURE(mempolicy)
+{
+	unsigned long page_size;
+	unsigned long *mask;
+};
+
+FIXTURE_SETUP(mempolicy)
+{
+	int ret;
+
+	self->page_size = sysconf(_SC_PAGESIZE);
+	self->mask = mmap(NULL, self->page_size * 2, PROT_READ | PROT_WRITE,
+			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(MAP_FAILED, self->mask);
+	ASSERT_EQ(0, mprotect((char *)self->mask + self->page_size,
+			      self->page_size, PROT_NONE));
+
+	ret = syscall(SYS_set_mempolicy, MPOL_LOCAL, self->mask, 2);
+	if (ret && (errno == ENOSYS || errno == EPERM))
+		SKIP(return, "NUMA policy syscalls unavailable");
+	ASSERT_EQ(0, ret);
+}
+
+FIXTURE_TEARDOWN(mempolicy)
+{
+	munmap(self->mask, self->page_size * 2);
+}
+
+TEST_F(mempolicy, input_padding)
+{
+	unsigned long bits, limit = self->page_size * CHAR_BIT;
+
+	/* The input ABI uses maxnode - 1 significant bits. */
+	for (bits = 1; bits < limit; bits++) {
+		self->mask[bits / BITS_PER_LONG] =
+			1UL << (bits % BITS_PER_LONG);
+		ASSERT_EQ(0, syscall(SYS_set_mempolicy, MPOL_LOCAL,
+				     self->mask, bits + 1)) {
+			TH_LOG("padding at bit %lu was not ignored", bits);
+		}
+		self->mask[bits / BITS_PER_LONG] = 0;
+	}
+}
+
+TEST_F(mempolicy, input_significant_bits)
+{
+	unsigned long bit, bits, limit = self->page_size * CHAR_BIT;
+
+	/* MPOL_LOCAL rejects every nonempty mask, supported nodes or not. */
+	for (bit = 0; bit < limit - 64; bit++) {
+		bits = (bit / 64 + 1) * 64 + 1;
+		self->mask[bit / BITS_PER_LONG] =
+			1UL << (bit % BITS_PER_LONG);
+		errno = 0;
+		ASSERT_EQ(-1, syscall(SYS_set_mempolicy, MPOL_LOCAL,
+				      self->mask, bits + 1)) {
+			TH_LOG("significant bit %lu was ignored", bit);
+		}
+		ASSERT_EQ(EINVAL, errno);
+		self->mask[bit / BITS_PER_LONG] = 0;
+	}
+}
+
+TEST_F(mempolicy, input_guard_page)
+{
+	unsigned long words, *mask;
+	char *end = (char *)self->mask + self->page_size;
+
+	/* Also exercise an odd number of compat words in a 32-bit build. */
+	for (words = 1; words <= self->page_size / sizeof(long); words += 2) {
+		mask = (unsigned long *)end - words;
+		ASSERT_EQ(0, syscall(SYS_set_mempolicy, MPOL_LOCAL, mask,
+				     words * BITS_PER_LONG + 1)) {
+			TH_LOG("read beyond %lu words", words);
+		}
+	}
+}
+
+TEST_F(mempolicy, output_bounds)
+{
+	unsigned long limit = self->page_size * CHAR_BIT;
+	unsigned long invalid[] = { limit + 2, ULONG_MAX - 61, ULONG_MAX };
+	unsigned int i;
+
+	memset(self->mask, 0xff, self->page_size);
+	ASSERT_EQ(0, syscall(SYS_get_mempolicy, NULL, self->mask,
+			     limit + 1, NULL, 0));
+	for (i = 0; i < self->page_size / sizeof(long); i++)
+		ASSERT_EQ(0UL, self->mask[i]);
+
+	for (i = 0; i < ARRAY_SIZE(invalid); i++) {
+		errno = 0;
+		ASSERT_EQ(-1, syscall(SYS_get_mempolicy, NULL, self->mask,
+				      invalid[i], NULL, 0));
+		ASSERT_EQ(EINVAL, errno);
+	}
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..3e554bf806bd 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -453,6 +453,10 @@ CATEGORY="thp" run_test ./transhuge-stress -d 20
 CATEGORY="thp" run_test ./folio_split_race_test
 
 CATEGORY="migration" run_test ./migration
+CATEGORY="migration" run_test ./mempolicy
+if [ -x ./mempolicy_32 ]; then
+	CATEGORY="migration" run_test ./mempolicy_32
+fi
 
 CATEGORY="mkdirty" run_test ./mkdirty
 

-- 
2.56.1

