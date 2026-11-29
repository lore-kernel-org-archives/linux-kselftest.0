Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917630;
	b=1f+7p7+Xaw2eHGvOPwk9aHbJMHuXA7M7rvrRihjeTh25ap/SRUPb09dia5cbbbdfbQv4
	 TNkM9D7GFxdPm7JMk4dQytz8bQkqG0LkvVPiT0u3MgxsCGBv0qh4H2lf6hs6wVObyOvyZ
	 l4wOlOdkZ0Pmtm6tGuppZBNUKU82RoNmMlBAwk4sAFyqt4R8irWMgRl4UsRqmGjqwwqLy
	 6emd9ktBvx+hHjswoY7ZkLocWYnPAKYVr3aKroTgntNjc/WCmQI/04CRHskowOXOgGeDY
	 n2qWga32XdM6+bsNYKpa4YUgZafziLw6YqBmxi+VhccHWh1wlmf3vXbV0LifKfLH2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917630;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DRvYc0T1zZts3cfq2IhCZmKtTnGF7ARiV/bz06CzB9s=;
	b=ZADzss3y7HAd2+Jml75+FYFMLESFtB6pvLCeTQfvG2/rMIrna5Rw6dp/E77pPtUiCQZj
	 alQhgnDzQKVG1K9U8zAS3w7L1AZ1Emjz5FuuBrWUXPTevqvUXZ9eN0OHkgcJupw5XkP2A
	 T43NOsj95pXVNiTQSv1L/2XDUja1auC9EDmMvtslVaegcrX/zN85FShSbJnvtk7vRWKMU
	 QdIt0V6s9+2V6vaf305Y/56B8h/e+r2nbjZ/y4s7gFOgt7Y3yqK/TKxj+gah+FhERP2+M
	 dreBwQQOMIegX1B0n8VcR0Ts2s9mVk2Luqwta2uxHLecKMWiF+M4IFakol8kcri1Wlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tnzWVipX;
	arc=none smtp.remote-ip=91.218.175.52
Received: from mta0.migadu.com (out-52.mta0.migadu.com [91.218.175.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C75606A323
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 02:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C75606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tnzWVipX
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z6+UGli538mfhIPhIp4SXrn7ab639Kiq6kQwhS5tx8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795917628; v=1; x=1796522428;
 b=tnzWVipXq7X1xLAif322rr4WDC78XilUmKZbC4zwehFIqCpNxq193S+X6fyb+0AyaViIJ1Kr
 fY+kDtsdIL1pfXelKl0RxnsOodUheBabU/HHwinGs3HtB6d8I36XllGQBjixGHoJp2rQI+n4djK
 qbYTMbwYGcjVd1Nw48JsU4Xs=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2bc8921b53da02d8;
	Sun, 29 Nov 2026 02:00:27 +0000
X-Mizu-Trace-ID: 2bc8921b53da02d8
X-Migadu-Flow: FLOW_OUT
From: Enze Li <enze.li@linux.dev>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Sun, 29 Nov 2026 10:00:03 +0800
Message-ID: <20261129020003.45921-1-enze.li@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Enze Li <lienze@kylinos.cn>

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
index d407dddb879e..23e4940d7843 100755
--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.53.0

