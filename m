Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677025;
	b=ZJDHa2YT9oGVg2QpEzdFIssP/bldy/g58muNGmGzAhpEQ5YeLt/5MrlbMeovq9aclS1A
	 aHhxpN7+SqDnzVyUHZGKt83xiyxEAuNe0nfZo9fHrdnaKoFuXfWv597LkjYOXKLcUm9I6
	 jlHYZ7qLBhh0hwMtermGOiY8OrEXL2/z2c5czkpvZP7bAoraYgVBntsJjIVQQprQOuIAV
	 g8arH1EfKXb6w/VmIweFHQwTGTHXYctClWqaONYoVsaVJwLzAq/pqqIvk/y5GhzImYb8Y
	 mHQ4RQzZryoPlcvTb3nyL0REK1VxIduJR+EGMxwgfmfIet1j7MzuB+a2//n50IDdgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677025;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=;
	b=gVmmY87kxjVdF6Hg40kxXi8oSd6u5y7emwjnGkSeksZ3oLJsNRRTpty7nvydipFCWRnv
	 8/3GBBENxovln1US2eCDJTD+wQiJr6+x+HtDnpiaX/L1w/tseQvKdGEltvIUoOMq6WpOI
	 61FlLCGUczDkEXfxrZza20OcSURlwO0SHggH0OzMrjHxCGtjsJcYaZvCaFbrAVjgNdW4c
	 efQprhq3DY7ZtRsf69BvhD59e0cdNwPLAtHzUH/hAl9vHzkThkJJGIFSKy27ejPKh8pLj
	 jD5t3gTz/fh1RtPQ+DZ6ONYy/lJ95iuz7ZT/fVFlUSN4zi3svG/geGY5trdNXUZ9Ntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GEmVUwii;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51704606A331;
	Sat, 19 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51704606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GEmVUwii
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=;
	b=GEmVUwiigLh152ITRpuBZGTsmrc9Ob4abxL4PzjFo6LDsXfSDM13Lj9GbC8yzk7eM3S4IVCgV
	XuFr0WdHDYGYaDo8ZgxN97QZtdFjzY+1z56ObITmyYZ30hkbUZbVOaM/RF2bE9W7h9nJ++Uh+7j
	OpF//KqQ3jbZ3OCvSGwXHCI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4js1LH3Kbyz1T4GL;
	Sat, 19 Dec 2026 18:42:15 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id AB63A202E6;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:35 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Sat, 19 Dec 2026 18:40:39 +0800
Message-ID: <20261219104039.40070-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219104039.40070-1-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo200009.china.huawei.com (7.202.195.26)

Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
adding a new seal must fail with -EBUSY; re-adding a seal it
already has must succeed as a no-op; adding any seal to a memfd
that already has F_SEAL_SEAL must fail with -EPERM, which takes
precedence over the frozen state.  Sealing must work again after
the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
---
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..cbd05e04c023 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -359,6 +359,68 @@ TEST_F(liveupdate_device, prevent_double_preservation)
 	ASSERT_EQ(close(session_fd2), 0);
 }
 
+/*
+ * Test Case: Prevent Seal Addition While Preserved
+ *
+ * Verifies that seals cannot be added to a memfd while it is preserved with
+ * a liveupdate session: F_ADD_SEALS fails with EBUSY. Sealing must work
+ * again after the session is closed and the memfd is unpreserved.
+ */
+TEST_F(liveupdate_device, no_seal_while_preserved)
+{
+	int session_fd, mem_fd, seal_fd, ret;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved");
+	ASSERT_GE(session_fd, 0);
+
+	mem_fd = memfd_create("test-memfd", MFD_ALLOW_SEALING);
+	ASSERT_GE(mem_fd, 0);
+
+	/* Seals that are already present stay addable as a no-op */
+	ASSERT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd, 0x1234), 0);
+
+	/* Adding a new seal is not allowed while the memfd is preserved */
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EBUSY);
+
+	/* Re-adding a seal the memfd already has is a no-op */
+	EXPECT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	/* Closing the session unpreserves the memfd */
+	ASSERT_EQ(close(session_fd), 0);
+
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, 0);
+
+	ASSERT_EQ(close(mem_fd), 0);
+
+	/* F_SEAL_SEAL keeps failing with EPERM while preserved */
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved-2");
+	ASSERT_GE(session_fd, 0);
+
+	seal_fd = memfd_create("test-seal-seal", MFD_ALLOW_SEALING);
+	ASSERT_GE(seal_fd, 0);
+
+	ASSERT_EQ(fcntl(seal_fd, F_ADD_SEALS, F_SEAL_SEAL), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, seal_fd, 0x5678), 0);
+
+	ret = fcntl(seal_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EPERM);
+
+	ASSERT_EQ(close(session_fd), 0);
+	ASSERT_EQ(close(seal_fd), 0);
+}
+
 /*
  * Test Case: Create Session with No Null Termination
  *
-- 
2.43.0

