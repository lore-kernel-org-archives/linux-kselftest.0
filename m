Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915141;
	b=Ad+fXJXZEAjjAcqap5B5ghcKIQKvkQyzOd1nu9DiDpEk/gfD7IDAtNvr316rkvd13nbr
	 TTr7/32erK+xsIGNBonE2IYKzwC+O+uNW2fYpFXoLzuxrwNcWB9/6csaP2yPeKbnNHG4m
	 it+JVKyd9iehbQRH6N9iEyKdw8RtboBffaLb4Itmu1p57YPG4n6l9jCq25ZqSn2rJ2L2V
	 wHk5diVjACvUI2iTXwnVGKRDEgkahmqNxgzXqHwfnox68LRDuN6QqF8XDdLKJXwxqNkEE
	 7cbWBKyn74PjrxQruRl3OauaFesWS5pHx/QMzn9xPZX5hB6nMaReCP8VkmFv3OskdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915141;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YsDR6V+kurflc7huBfsQsU6KN2Fy73x2G7kSS3fNucQ=;
	b=Iu/Gt3Yjtd+5hOeryIMpE+PhYpHoYYAQl4P5KiJgudfSeMc05cbJLZUtZEIi1+n5Nr96
	 h3s25Ghyo8yPpNIF6+KVJu5p7Uh9OiHsRxrNvSfNJPZFaPuwaYCZg2OROwdyl9unFc1RL
	 sZAeqEqiWBn1zY7Dgxe67WIx9eRi5lyckFghati8CDaW0vl5Sjgo93SXWxqVg8VEyfY/v
	 h9glRM3z2X9WHoTutTZAuKllqL/ygy+f6SnZfb2LY/5HJU3P/0M0ohpAFWwzqjDHOWuVB
	 TspbE+YGb7ygaKNm7eqeGqeZhmHMZ5wARjnb9iliGUM2+JDKT+HZ4sbBAy+x9d+Uc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=stld7HW7;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D8C606A31A;
	Tue, 22 Dec 2026 04:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=stld7HW7
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YsDR6V+kurflc7huBfsQsU6KN2Fy73x2G7kSS3fNucQ=;
	b=stld7HW7CkdqngRkQZnJLNmFleeJm/81T+RwoDFlqwpDQ1VDLfg1Oh/Af1Wr+1htOm5gWTlN7
	6hYX2ZcT/7A9PySHsn74QzQluKbnakahimmSLn85T23f5UgvDQShbvNzVrGukmDY4j9uLAM+2Rm
	7sGoaXw66ewzl+4V3UFyk74=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPF74cYz1K9XB;
	Tue, 22 Dec 2026 12:50:41 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id E505440586;
	Tue, 22 Dec 2026 12:52:17 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:17 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>, Pasha Tatashin
	<tatashin@kernel.org>
Subject: [PATCH v5 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Tue, 22 Dec 2026 12:50:05 +0800
Message-ID: <20261222045005.1049317-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
References: <20261222045005.1049317-1-longwei27@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)

While a memfd is preserved, adding a new seal must fail with -EBUSY;
re-adding a seal it already has must succeed as a no-op; adding any
seal to a memfd that already has F_SEAL_SEAL must fail with -EPERM,
which takes precedence over the frozen state.  Sealing must work
again after the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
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

