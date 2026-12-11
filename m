Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952292;
	b=HT7g/g+w6HDKKbCkmMH2hwl/gRBblJ/jF468MEW3HX1Wq2yx3UUcwHuC6rxMqm4xd7oY
	 xtfEqLyS/O8egZ50t06lpmtv8ufe6nfHTrExsPH/0DhsT8ZiHWU32kJpJIIsyTrAz4EOJ
	 16gzlp//r03IFS53Cri1/LhN+SbC6xVza5lugwpaacN7dM2vLYK17TzNQ8pBktaY++xJn
	 9y1AHl0T8uXOQIAOac53QW5Q3vZnUcDT0zF8Fy9tRX5xLQnVLg1lCdjO9Xmc5ALVx6Oa9
	 Mk0uaVTwDkpAQCf9AZNgmZlXQu+g7ls7oSrOvjM8Oy+CXK58qoH110fiRxH1BZXgKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952292;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hOz1MIPva5ZJ8KjpERj4Js64oZiAGcMx/RcScJ0deVE=;
	b=IdXh7S79Nq4MhALIPWgMGJDeJzLpz7Tuu5Bi7xBFQ77lWxYEyBD4CGcH1uag6rmUBa0J
	 Z3LgieC6w7n8GDEC8AaGvk0ubV56OHZwFihtxgtIy4pVyAYOfa4btQZVH9LALxgM5lLXP
	 eyvNQz8AAuQy3VE4gMHR2HX+VsJAgtxyoltIUZ4WUxZoP8Goiz1H2uAVOFXx6Uv5OCdRa
	 1b+mStFoTI3zBMgCmYP2Bd6JN+K3TTD2qf8YChA83zu1R+MLWg34TcWRaJdcx/d9S2KZP
	 6R5QjT/EXtd0PQzpn3vg/cly7RVfwQ/4mzWehhHAuO+rkCwWp/Hh3ecLXYB0Y6wOlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4UUen7P;
	arc=none smtp.remote-ip=95.215.58.151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552DB606A325
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4UUen7P
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yzgJRn7ql8hrVXoGETBfeOuVklw7a2ULxfZmAQnhZWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952289; v=1; x=1797557089;
 b=v4UUen7PTOQRLLUxwAy1dz8gcbN8zodZedUP5YLfcrj2P0olBT3KAika6YV6RNFhn4qnoYu/
 ppDSjPz+XoCzQYZsxbAOYZ3/1JqPGcCj4nFXie50FjlaYelVuPdZ1GrraIwNWnmjVzy4187i3ay
 EJtJXqs3QLrs9fcGbfy402OQ=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b49c681cd6f64c47;
	Fri, 11 Dec 2026 01:24:49 +0000
X-Mizu-Trace-ID: b49c681cd6f64c47
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:01 +0800
Subject: [PATCH v2 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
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
Message-Id: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1294;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=hfw/UnjLPGl7HbxpJCKdOsdcPX0xJq+bP6jn1RcP7xM=;
 b=uuv8HJ020peumla4IhSuFT0gT2Vi1m1dGfbQcHeFPC+PckePcwjsu8u05gY3SO+vtGKhCj10D
 iImLTxCERkDAxvr4iaOkbx14rI7dWV0HPeldRpbG4bC6BEoVXS5JlnU
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_client() stores the result of cg_read_long(cgroup,
"memory.current") in the local variable allocated without checking
it. cg_read_long() returns -1 on a failed read, and that value is
then used as the baseline in "current - allocated", which becomes
current + 1 and shifts the socket accounting comparison by one byte.

Bail out with KSFT_FAIL if the baseline could not be read.

Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on test_memcg_sock")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 639aaac03948..4407610a002b 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1342,6 +1342,9 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	long allocated;
 
 	allocated = cg_read_long(cgroup, "memory.current");
+	if (allocated < 0)
+		return KSFT_FAIL;
+
 	snprintf(servport, sizeof(servport), "%hd", port);
 	ret = getaddrinfo(server, servport, NULL, &ai);
 	if (ret)

-- 
2.54.0

