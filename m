Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865979;
	b=l/x0ZvT6ipa5bwx/v4j3tA3tz26eOr5XzZyqGyzdT73sZl+BQTE7Dr2tANyGB/RnAgWM
	 KKsezvnHi/PGJVQLgdsnifvDiEz1eWDIMyxZhVq1A8+iX52Npy0A5jFm0Xr+HLmk9WO6Z
	 IFBlwwQKeJfAfZDwQBImOZvNkN+PUXWXw97kmiZwtovzGXhZ/fZBZ0uWMHsRzGQQhh8BZ
	 cS/Bjs3wIAs2bhCtzF4IpuqP/8IHQrk9upwvPf7+MGJBvIk3dLpBnsn7SyG+iJjHmbEB0
	 6VKFxIPhBamW1rM2eu2/YsmJACROTErefjc2K0Ediluovg2j634/WQYpvXddELBSyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865979;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KA8f3P/yWV4NAIE9k7FX8+llbuqaklyGPT2XIpIG5pI=;
	b=KRgGZ5EejFqYhDTcvpfOo97SEUnHr0aa3Fnea084rGYgRNpzq0o6n7O49xAyEw/U4c8G
	 868fnO3Uztxjl32zhhwtXd7Q+BY/xtnf3AwlbFKkEv2fx5of95JgWJus44BUmf5AOmgLi
	 Qwj0JQSJWBlvQzzhvtXjcyjwaUr2blrSrVrXULXwTOfAZCdsRrqxRiGEm9iCsjen0bWXc
	 GIH66Qz6Wb+vP3IREbMumPgaiMG3m0aBb9T8TiGrcN44GyeffAQ4dstXlnzS8hxjCp/nh
	 ZQJ1besaFwXrY6nDYX+IWOstC4Cl+UiJhyIY68ro22v/XHD0nKqhHQ63COrGyGxFm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IXZJNPVk;
	arc=none smtp.remote-ip=91.218.175.92
Received: from mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3A8606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IXZJNPVk
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f2jCVo7UfLi4f/Jf2PnOtHQk07FYQLsLRaBxdvRs/hY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865976; v=1; x=1797470776;
 b=IXZJNPVkBthxom8658E9m5Rka+IxV02cUv1FplWSYZcTsmuJW6oRX8Ezm+e0mPOJfb8Qx74L
 rAFp+t6QFA1ktZ5W2FnVUgjcR8j5FPg4cowf/uW4+lbuD7BayCTZKwrJyWfHszjltt4wJCiem2N
 t4Oct8LxwIDrg4BXHrGb7NFU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1edf98223a7361ab;
	Thu, 10 Dec 2026 01:26:16 +0000
X-Mizu-Trace-ID: 1edf98223a7361ab
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:35 +0800
Subject: [PATCH 4/4] selftests: cgroup: don't report success when socket()
 fails in tcp_client()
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
Message-Id: <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1280;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=WnmQGM5oxIwNFI8jiIk80ZSrNXTlEi23nnjThj6j9qI=;
 b=Z0dfXPIpPsDe4iYWLbcHkA+RG2pVOnSR/iONXITO0SPpBfAQ3Kf7RjDEp1cEJOHLQ2qzccLa3
 +fHu4H3zu7BA0E1yiTtDirC014Ga69olz76iHmhJQg9IWkFgyRecKEi
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index a0339d4d8d99..80ab4dbf375b 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;

-- 
2.54.0

