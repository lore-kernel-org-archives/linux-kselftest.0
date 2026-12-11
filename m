Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952301;
	b=gOmInwH51sTQ32HZQWSb8OFZNvUmUbYQD9G8RzEaaQoJ7BDaHFI0DrhQ3/PdpigGAdwT
	 i0i28m0l3AtOpbIV9Nm/WXjBCEX6PWKpyU3cePTffu2Y1Zk4fRRl9pyQgkc8vmlOO/97r
	 gnHf1vurXHAUA8Vd/K5eMtgPyj+PStkQXyds5bitZs/QoZfBnAwnwAtIG2oQr8w+xhD8n
	 DZmbWsi65jZsy1jGs0odlUaBjYYzfH52ZpSfK/3DMEwCrlDZnLshl4jhJQk8Rt25og+HV
	 SfquzlL4UN3aOcNsIgmpXK+IzcjnjEec3mKxEOxRggcL1x00C+6yQF15ockejz3WRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yJvExbg5bFu5xQmOlkXPb0NuqpMQ95dd13zpUU6zaZk=;
	b=D7FnMu/1ox1sl8xS8/siN7fGVgmtW3WDZGeimG8XAZij5zquJGxrTZbCurArcS/5hS1l
	 r5LnnVBSY1VMCkRxUtXChgJEeg6nVGw4AWZ3IPZpgiwiNz5Ink2N0wFGZwxy/GgsCGQbS
	 ugKIzUA2e8Tg2YG1FoSlZz0wz5CRFtPD79B3CWxauO4Dal/TwbiizamxtFuV13nX6ZED0
	 xa82HA0rhD4wMrQojlaUbzB45+eVvq3RheoeEUM2xBM9D4jpJ2MDwQ6YJCzxgAAbWRe9/
	 c6Cg5QeCvxuoT3ZJgfUzOCR2zJX+Xyrq49rGg/ChUJV+Nx4EUF/F4R5vTp88360KSqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="JaXS/Rfn";
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906AE606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JaXS/Rfn
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OZegyzp6rLGKz1BDN7rQq28l89Ha1BEzjoGB0D+7Ofc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952298; v=1; x=1797557098;
 b=JaXS/RfnM+YFe4g2lOmRKNZbsLtLsZZ2jxfbcIvfowhXa6ZrB7i8bQeUxI8xSVbnRPtBjhjO
 /Vg1Kv9ivlKTd2h5ylq+UWt/9AZesQdc8GjN1O0vYVL6J0jyNpapR9SRzH+OTF5Mo8hN78rVnPj
 ZG+ULEcDGcpNBNpuWyds68tc=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f10f70d36846e010;
	Fri, 11 Dec 2026 01:24:58 +0000
X-Mizu-Trace-ID: f10f70d36846e010
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:02 +0800
Subject: [PATCH v2 4/4] selftests: cgroup: don't report success when
 socket() fails in tcp_client()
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
Message-Id: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1339;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=mgCffz17uDS8qixGN3m8EKn4FLoweQOu5cIhrjNnJP4=;
 b=RyMIuEFIW676u8S9CWsqSqmPW4jsT3D/m5ZNstXQnu5UfAhXVtwdfnOzXOVY2CJoRTntvSHbe
 NXk7W16OndKBj7CW3YoR/UUsFoL7TcTzkLAdPDoxVa3Rnm2I1Cvmoos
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 4407610a002b..7aa87c6dfe50 100644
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

