Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865956;
	b=09O2nYLhcgEsfEqZ6Cy9mPI5gAJLAUGLQoCkmW5t5sR8amupYX9t83HZssLhO/xYjJNW
	 bLDz3nJJyXC+KzTH7EyDDcxWsCwJKfkt/FALFVNdCok2V4gb5y4pWfZ5G8txxUJK/ABzu
	 m4dCecqqd41U5vT7H4+CCnnhjVzCNx9FJpFUwb0HC+De78NC2C/CPj92NLP9cqqL8rdrI
	 mvyxPXFgGJjmrLGO5yb19u6E44mbqMWtv0rk2Vl59Wmhi+PPNn2xYvywW/nYvjhYS6VxA
	 wEqr1DvyQ8WrHfuO8Al6E25+0au0jQw54+3dN3UuBiJsEASwK8kkjM4gkIvvzMs8MsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865956;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZPN3mGg9gsVbD/k2kyFMEy1L1uT9tshayltfLeBER1E=;
	b=pq4KRjfpbvJRycYrEpjGPScPZLEUhD6GCDrD3tiF00eO+59t6Tq/4WJ6MzLuOPle26ni
	 SMX8ZBtRmynBVA8P4neHmMTV9ZdBRsTUPoPeoRpsD2mVZedD3TdVz1lHo2/hf/H8L6F1F
	 GJvXCclkcE3ErJO0rpjI19LxBerrLxY6DDAW9FKujO19G6LPHXJ8oaDrHfIqzLTWy1LGd
	 tS9xStIGsyrVpatQfuAHonw5PsLQRaCYqbaeLYAtfbv8yjO/ghBh2eGdt2HwURSqQOoJ4
	 daU+kIUCh5JvzqFNd9lYu4Ueuh5x1oXLpCXsXmZgJhqwE7SBT/VUKfX6ls24RDPzQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ePedanAP;
	arc=none smtp.remote-ip=91.218.175.79
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48604606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48604606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ePedanAP
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xBg93fNBUirQs2kxKzRr4ngS5PjlgchltR3yadN5o+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865954; v=1; x=1797470754;
 b=ePedanAPg0lOQt+ZNRXvmu1RscgpOOSw3inl54fbx6bKmqoygzvftDcrQICvDDWSILYFoEAm
 +7loqlzZXtlys1LIjCaDYDEC0zMWChSB0IsT3Owt2ItyE7s5mJ36BQMUq3pZI+QQNUozI6wIpNV
 8q3+KIysTMHk/fFtYHDTRUtw=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0239bba9a1685259;
	Thu, 10 Dec 2026 01:25:54 +0000
X-Mizu-Trace-ID: 0239bba9a1685259
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:32 +0800
Subject: [PATCH 1/4] selftests: cgroup: fix unsigned comparison in the 50M
 charge checks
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
Message-Id: <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1592;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ZjlPVBrVNXG3y4syKeioQMWIuizKlvWzZ2IbGejBMXE=;
 b=uK+W6ozkh6/MMgK40o4O0HJxRIWaIMcAk1lJ5429pyCLWYoLMbX5IqNUojae+q/NUCV4kVfl1
 u4tZr5ao14qDf78iPHqEmKv/Yu/p1zJDukKbzK9DQEL+uWF52oLPNfD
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

