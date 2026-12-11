Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952280;
	b=tDGzh6VFc68uGNkxB2lFDQYI1FEmgsvKEbhqpEiuLjF1I/7AiyxJM2G/A15517UEmuKI
	 QStIyntVvMpvNKed4Aez9y4zxVTa/NeYFtoz1fwHfiWP3OUcKkDVsA9PpPKPgPFJNebFr
	 cf3X8Js1cMxvVr/rz8COni3fnyJ7n1vycascX9+WDnZaEAwHUMrJciJWbfdimStaP8L3W
	 xHUxWoOGrDG87eM3aBKn3i1GSzpEfeG7wjM8w9F09R7rRho/fBu4tQO+3DoJnpoj5np0w
	 IvPzcinwD1nz/8VwQHvunoUsVmXt9PPDzVzbxFJ8oNjeIQlNR0zWzQCDYmxWpdbkmiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5vdXQ/TwR2i4R2JaLETLPSE6RVQQ/jfZ8uQhCqG/ix0=;
	b=ouPUjMCaYwg68eHzkNfUFYH3Og3FPneXERYIHhLnHyjZ72FIgzaEVf7tTJz1mvicPKX0
	 dxnhh7ZUA90i1QM1hOjtcJ+9paevPegIghP7loNNrfLE/sQFMX9/aWQ3MhN5yBYsckbIh
	 1UK8xijmpP21Eqt3KQKzqfIS9s53tZDBjkpijSsNEwIHMYO35MNMTRp0UXC/DtFITZhaZ
	 fqUcPHEYuCs2qYijuke0Ibcr9XypZSNGfejoEwrWQZTkNRKPR9GA6jTJO5YM0ptNeMfar
	 1trLPHq95km2aWp+HoCIfffQwIfc3qhXNlIq83Ut3Z2uXnFByH+7eQrwYcZwKbA5SIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LGGwB1lg;
	arc=none smtp.remote-ip=91.218.175.144
Received: from mta0.migadu.com (out-144.mta0.migadu.com [91.218.175.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D67606A329
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LGGwB1lg
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1sHr0zq2pCy6D0mIcjmfP+U1+s7Rif127rvXnRUmZ2k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952276; v=1; x=1797557076;
 b=LGGwB1lgeptfOvhBgij0+1ztu1wOf8rQMt9EGlp532F31NI/Pn4qX654lWWnQnqL5/Out+fp
 WPM4CEjqOBChUhXtsnfFX35HadUUYM6zwgJinvVfJ8v87FAatj/sE/3Pub5JpSWIXt/rvFlS2Fw
 lj8viWnsSG4g3Rw1EeexJP1Q=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5707c4ca9cf1a3c;
	Fri, 11 Dec 2026 01:24:36 +0000
X-Mizu-Trace-ID: c5707c4ca9cf1a3c
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:23:59 +0800
Subject: [PATCH v2 1/4] selftests: cgroup: fix unsigned comparison in the
 50M charge checks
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
Message-Id: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1651;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=LBLJtdU9zCEIQnGgwq3188uWYBiYrX3aMv5NVrxQyLs=;
 b=Whxds2Qi0BF4j3Qj0KryZoe7uYxrIVRDqMBOYusg8jRWCSdzTld3pYY5MIBUu764d95I++Lct
 9xT/La11ToYC2BPNuGJDZxQswAmlVlEpvjVg2C8T7ssfNYTH8cLsH5E
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
signed long value returned by cg_read_long() against size, which is a
size_t. The usual arithmetic conversions turn the comparison into an
unsigned one, so a failed read (cg_read_long() returns -1) is promoted
to ULONG_MAX and the "current < size" check is bypassed. The test then
compares the charge against an invalid value and fails for the wrong
reason.

Keep the comparison signed so a read error takes the cleanup path.

Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..e91bd6f452a1 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -203,7 +203,7 @@ static int alloc_anon_50M_check(const char *cgroup, void *arg)
 		return -1;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	if (!values_close(size, current, 3))
@@ -237,7 +237,7 @@ static int alloc_pagecache_50M_check(const char *cgroup, void *arg)
 		goto cleanup;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	file = cg_read_key_long(cgroup, "memory.stat", "file ");

-- 
2.54.0

