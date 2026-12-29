Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798522887;
	b=XfVg9Txypw27aLoSkPhG3iFkOy0H5RRI+TYtw4UyqID1SRCW6L0j+7a62VNDIfuClu0K
	 am+disT6mEmfCOP5+iMtHX6sWRz1t+QKAKgeAO24DESP3JDcw1B90LwC3qHJH1gScSfFC
	 idESwaQ+w3uc9svnj2EAIFhDrUFBc/5llxsL6Clz9jK+2XwItPDm4KPRkpqjx5aUT1Fyt
	 Dk7i4iBbqyLD/Kac4HhYQCbaCDHy+Z/vRPOBVVcJIYNUmkaxAnB955Uip2pmPJx9BiJoR
	 A05NGdSQMc/5EPZhriFgmkC5Bm7IyeSJDnmyTBGr8h6eFs11WR5nuOGdDkhHcXmXdPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522887;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	b=cN2FNe8FZcJKFxFb5kMCnBFMz6exxa+QKMFclEGWQUeGFFRJcyZUzj4pdUa88N/QlBJc
	 uKYYT8syQtn/k0FuOKWfLVZgAo05sFd8ykJ6iurK0dUwyC0r9oic/TAFZ7//sG7lCdQSI
	 1RCqc91+NyGtLufME/mQsxjqELuoxMRQKh5kdDZBWiS2XK2QqRcXup889zYSinSFJ9rpG
	 kq5B7VVORaWNlyX8CSfDqR9vn/Mm3/GuOvabBSFbPfqWjAXiQ9wxHUprR6RH7H7+X4X7n
	 zOp5KZCAPLAeOoZMRYR2DA5Wk3AaGa+9wygFEzLGtUvVt4IFQUFGTh37/gA4IfekTgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJhVHV1U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EB2606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJhVHV1U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798522886;
	b=vHFgSsXoXyIe6YoKnYvoUk+8JKIkCXIs3r7wVll8yZsp4ElJAcCg8spTbofDuSXX5DnC
	 OEFk9sfKCDsJEkhpB+1TNSDfcUP82jGyFX3S2URNhyYFW9uBDVj+vgI/0tAGQ/AW5qVkj
	 TrEE60vEoRYPMIbjPayLeC1I37mDyDmASyt4v5Ci4Pr0Nff9Nk1B5IZrXYKvkPrRv/yj/
	 AUp1h1SqVBIY1kuBhINdOyCeAlDTkSc27DWalNGcAmuLqtZAEPHloFw/NinQ0wvrOG+cF
	 q7yjXWzoLnLZqStFwtYiKIzoltZ/hXv1vUc5xkmu+COoCm0L2uq9/U6Cu1tnkzvPTaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798522886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	b=hoPQmsQSSg+M1qs8VzwdG4Lt4c9trEMr6Zm++p1kNXSxehpwI9ePqsXgh+DyUAbY5e1Z
	 8j4qbKtbgXzmy5loN4kR7hefidSFE3+AEvyEdfp1ve9gyiqdX7yMSJc73F8FX+XFbfBxI
	 Gs0YSE+wQHnXvBv6+OjuYuMdmYVU6vdpW6jrDJk/pJKoy3KOHZXZwV+X0ZyXFMj3eFknG
	 36XejT/UtlF9OG8HoJnz9NWGHJFxQ6jGn1yWOnqLXD2BUPdViEr25Ed18LBAvldRe6gyK
	 xQyPYxGsBZJG1ND4Lp3cciRd+jXmsW5PiUWh6rHhnYuWOgt7UNbKyynlITAkdCYtkDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F2DA1F000DA;
	Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522886;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XJhVHV1U8WPy8rCiIxOo204gHkVoM1FXjofT32IMBlR/zRoTcyWhAHpotGOnegSct
	 tkzVohIdN6WQ4GU5upJD4WLUaUqHEpviJVSj87nFCBYcsVy9dbBMSaLTQ3LcJarFJP
	 VYuPz67KODUzbx3ULedZ6RkmSmyNmSlu87Rmm14pDW9pBcNHueg9gRPQ4USM2FAXXl
	 uaC0yCBRLdcYNfm14BAZVBf+iLV7BIYeJ69X+Bn0FrOKyoeVXMxYs6S4kLfXHP5Gq+
	 x0wyvKbnlSaqraQ2R/Z4mSiu2i55ARs56BzblImuQn05wZbHoHKmkqNZd1gCHljb2q
	 NMvoQlvJq5yvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C339D58568;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Date: Mon, 28 Dec 2026 22:41:22 -0700
Subject: [PATCH 2/2] selftests/mm: test soft-dirty after moving a page
 table with mremap()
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
Message-Id: <20261228-mremap-softdirty-v1-2-3c73d5dfbedc@dz.ax>
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
In-Reply-To: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 David Zhuang <i@dz.ax>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798522884; l=3537;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=0PF7xJ+M/VdGU3haJk2iKlwKBp4zNY/0iWlfxQ0TRqQ=;
 b=UTgF/cx2I3DQDWG3J/Q0koQG0OehA/6MVPjOF0JjacWT/2Zhma5HZtmadHqDDZRKzj58usX/A
 4XhH/+CMWp/AU0dKB3vfLSrckPbsMtXnIA1bl1V8sr3PQDalOUyET45
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
Content-Transfer-Encoding: 7bit

From: David Zhuang <i@dz.ax>

Move one PMD worth of base pages to a PMD-aligned address, with and without
MREMAP_DONTUNMAP, and check that every moved page is reported as
soft-dirty. In both cases mremap() can move the page table as a whole.

Also move the same range to an address that is not PMD-aligned. That
forces mremap() to move the PTEs one by one and serves as a control.

Without the preceding fix, the two aligned cases fail with none of the
moved pages reported, and the control passes.

This test was written with the help of AI coding assistants (Claude Code
among them).

Signed-off-by: David Zhuang <i@dz.ax>
---
 tools/testing/selftests/mm/soft-dirty.c | 54 ++++++++++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/soft-dirty.c b/tools/testing/selftests/mm/soft-dirty.c
index f9fdf0298..0d3ee7c9e 100644
--- a/tools/testing/selftests/mm/soft-dirty.c
+++ b/tools/testing/selftests/mm/soft-dirty.c
@@ -312,6 +312,54 @@ static void test_merge(int pagemap_fd, int pagesize)
 	munmap(map, 2 * pagesize);
 }
 
+/*
+ * When source and destination are both PMD-aligned, mremap() can move a whole
+ * page table without walking its PTEs. The moved pages must still be reported
+ * soft-dirty, just like when the PTEs are moved one by one.
+ */
+static void test_mremap(int pagemap_fd, int pagesize, int flags, int offset,
+			const char *name)
+{
+	const size_t len = pmd_psize();
+	char *area, *src, *dst;
+	size_t i, nr_dirty = 0;
+
+	if (!len) {
+		ksft_test_result_skip("Test %s %s\n", __func__, name);
+		return;
+	}
+
+	/* Leave room to align src, and a gap between src and dst. */
+	area = mmap(NULL, 4 * len, PROT_READ | PROT_WRITE,
+		    MAP_ANON | MAP_PRIVATE, -1, 0);
+	if (area == MAP_FAILED)
+		ksft_exit_fail_msg("mmap failed\n");
+	src = (char *)(((uintptr_t)area + len - 1) & ~(len - 1));
+	dst = src + 2 * len + offset;
+
+	/* A PMD-mapped THP is moved differently, so use base pages. */
+	if (madvise(src, len, MADV_NOHUGEPAGE))
+		ksft_exit_fail_msg("madvise failed\n");
+	memset(src, 1, len);
+
+	/* This will clear VM_SOFTDIRTY too. */
+	clear_softdirty();
+
+	if (mremap(src, len, len, MREMAP_FIXED | MREMAP_MAYMOVE | flags,
+		   dst) == MAP_FAILED)
+		ksft_exit_fail_msg("mremap failed\n");
+
+	for (i = 0; i < len; i += pagesize)
+		nr_dirty += pagemap_is_softdirty(pagemap_fd, dst + i);
+
+	ksft_print_msg("%zu of %zu moved pages are soft-dirty\n",
+		       nr_dirty, len / pagesize);
+	ksft_test_result(nr_dirty == len / pagesize, "Test %s %s\n",
+			 __func__, name);
+
+	munmap(area, 4 * len);
+}
+
 static void test_mprotect_anon(int pagemap_fd, int pagesize)
 {
 	test_mprotect(pagemap_fd, pagesize, true);
@@ -332,7 +380,7 @@ int main(int argc, char **argv)
 	if (!softdirty_supported())
 		ksft_exit_skip("soft-dirty is not support\n");
 
-	ksft_set_plan(19);
+	ksft_set_plan(22);
 	pagemap_fd = open(PAGEMAP_FILE_PATH, O_RDONLY);
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("Failed to open %s\n", PAGEMAP_FILE_PATH);
@@ -345,6 +393,10 @@ int main(int argc, char **argv)
 	test_mprotect_anon(pagemap_fd, pagesize);
 	test_mprotect_file(pagemap_fd, pagesize);
 	test_merge(pagemap_fd, pagesize);
+	test_mremap(pagemap_fd, pagesize, 0, 0, "PMD-aligned");
+	test_mremap(pagemap_fd, pagesize, MREMAP_DONTUNMAP, 0,
+		    "PMD-aligned, MREMAP_DONTUNMAP");
+	test_mremap(pagemap_fd, pagesize, 0, pagesize, "not PMD-aligned");
 
 	close(pagemap_fd);
 

-- 
2.47.3


