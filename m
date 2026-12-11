Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952273;
	b=yQvecy8h/LkPpVJsqMkKDemXAaYbmKb+ONulQSxN8IvouJGxja7lK1j6fvvEaSJEFMVg
	 cL7l9cDAjdFl5wtNr5xfA0Wjilj7kxW9knXgySNQ3eR+U4ETWL8GLiDs801rokeIZa9qw
	 sk+UMbW2fdrwMgCC8x91oN+ALQWcpWlH5muEzGvGRRS8+KRrJY3wLpHwlx8GbUcCjFqqh
	 PCEIVLCAMw7QJKYqsjQnbJvd9r2CWwT6rw8Ru+BwYrfyPUg68bcpndOX3UfpvBO4acHq0
	 3xCyUna1zqYvJ101zWw5rgYize3H6ZeCt/zOzL602leFAme3XqtxGVRzULVRMmM2rAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952273;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6TjXhpwIYFWArmEG97KjuQhtbnUHY+0oxCV33mCpoFo=;
	b=FYdZIGJiPWC4F0TGCNvix7j7n+75br9+NWDZA5N59RSLsy7hUEFhFaRwcsiNCNQn10LZ
	 24dhUFjfnxjR1SA6fV/22O5DJv8v27kUeu1dNr/ts0tcENK0C6qupFnQ7SskkSl4kRgPf
	 VH0hp2gJTio2NW60kyE7089NswyGwNVaxyHd4/8teSei5We0It0PUgfYkLwRVExdrSbJM
	 +Y3Iv5DNWyt1LdXAEpaldvUEVTWv0ithL5FMs5Ef9jfD1LK3mGfKUZRzAI7DlIsfh1NKT
	 bd/I++0wFlS4jT6EzbPX23g6TsPxqeTnwMbMEUQDYakNIm3di9Qsl2GaGHvny7AMFNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JTYweBZ7;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE6B606A325
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JTYweBZ7
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952269; v=1; x=1797557069;
 b=JTYweBZ73VJTXk6U9ypLEfxKiXiEcRkxcaM0Djd97dVe4j3veDNq/2sbypzgDLQpWXOECAc5
 AR2h0X8L2hgKyQsNnK7aWmyYqLmIx4pIVzCSGwhCcSq3ELRYpVtqZrO965YXf0uX6jNzb6tPln0
 3SAue24qwtoZCzLukWEi0ffU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f5866a1049a8d60b;
	Fri, 11 Dec 2026 01:24:29 +0000
X-Mizu-Trace-ID: f5866a1049a8d60b
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Date: Fri, 11 Dec 2026 09:23:58 +0800
Message-Id: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6dkxbiAFX3sOwkGEKVdKSTmkkh
 LsL6NLlS/5/bxFMwRKLa7aIQMmy9W4DfcoE9g/XEdh2Y6GlvigtSzA+ANNgInFkwC74aQTCihA
 LU5WGxHYdAxn7PrT3+ss8NU/CuLv2RW85+jAf3aT23S+h5P9EUiChKfK8RV202NDtNQ/WeT6jE
 /W6rh+liURmywAAAA==
X-Change-ID: 20261208-for-selftests-cgroup-ec9ecc4f98fe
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1271;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 b=v1PDKVhhzHLL+9zM4VYIS6uNlaMdAysHAwFUowieGBb0ZHpURb8gI1fQc3T+/Kub7Mj2TqIyy
 LcJ0mQH6qvPAB6J57E22xUiCRtR3QPuWzoUT1WVNeHC7CRew1rPoRJ6
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.

Patches:
1/4 keep the 50M charge comparisons signed
2/4 stop sending uninitialized stack memory from tcp_server()
3/4 fail when the initial memory.current read fails
4/4 report failure when socket() fails in tcp_client()

---
Changes in v2:
- Patch 2/4: drop const from the static buffer, which avoids a 1 MiB
  page cache charge to the test memcg on a cold cache.
- Collected Acked-by tags.

---
Hongfu Li (4):
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()

 tools/testing/selftests/cgroup/test_memcontrol.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d
change-id: 20261208-for-selftests-cgroup-ec9ecc4f98fe

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

