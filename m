Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007140;
	b=gxzeTpyDDw6+zLQNdQ0dNPiHMUMsF5kMhwns4X0LvvTwfwMky1yqxCCqIKyEPaa6D1be
	 62lPqbmq7sPTPIGzC1SuHPW2tOES5QUQEaWTqJKmP4TsekGandidAJhnSti4Ale20IH3q
	 8OV5qumzusy2tZ492oSuG2TyVqkmTYUQ9uAc48UGAb4bqfjau4hxNtvX61mbWRU8rEB6W
	 EEaUuqEmlPnXXSYsr/BthyCZnZhDX/sCQa+rzXHPCTUU5s9sMsLCmLPqf1xFe/At/jTT9
	 ZVaCiEymwFLxN3nEame5zQ2R6w0VjtpyRQfjQaYMY2WM67L70sLPcXfTHOEsUAnd/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
	b=Xbp3VfGo4n4N1KZHNnezx+usB/oJ/teaLWA+xFLsBXpqPdO1JWbCzbx4wIWV/UIGrPeE
	 k0HGQQsGDOzN7rpQsWQW6bqeu+kI2Rew+SVkn4ccHRltpeZjPs3XiqQCItynS04c87pDb
	 1Nlg3KVT3tWaWyS6ACs1KbIWmkixEO5ynGt747NwcLLmP8vcBZufkEQ9hISP+VRSrXIVJ
	 Oo1Buc3p5LZMUNNm7EzU2SVFaeD2qTqcJvchMyF2uz3mf1LDGoZ4fmycwF1UPf76vJvZR
	 +2PXJY1FrXl0ApWggIOSZ//z+ZDW1XVMsOFroIPZI8NIP7c3uzORiVrs0coAW4IU68w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8877606A686
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8877606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53644ab1f7bso7398211cf.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007139; x=1797611939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=fklBNtHKe6XLIrwccXkG2yqXA0hTHWSSrGBvzFg1SOx6+59gttTLFEP4OCzmbK8/ms
         ljU43LlRiFV46VB8qywhqRyf039wiSM46pHqloT9MtiSIHbm3zivw6Qv9fuLZSO06UC5
         QR3XH6VACGF+BUKO2EnQQiw3LUS04/egw2fttXKaC5VW1tx8aZQ0CvGtMdzcXFeGA/sC
         lG4xbtRYl84frxRNYCwHAcRgV8K4kxAPytv7/SIcijuy7FGq6LUx++MF3y/P1hS/Zscl
         gaYVrat73vO/J5qiot5FUVCP4gA1O9RYG7/IqaYn76SnMPWNkMkzKiQiBf85F/mojNYL
         I9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007139; x=1797611939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=DHvkeW+IeEKyykUqJlQ6H1xxmp5gkYb2V7rNI6BrNVK8PGKWO1eFrR7ErixPlqUAH7
         xaexCUNRSLcOa1reEomPNPgQk6HAaqTYSLrKlg01IpYy5vWWZZcEe3vxVIS5xGBg+WH5
         zgTbY82QTlPh/7V1sYFlDu7MXRoaUyL1vrdUOwhvmPnGUV4kP6ofBlDtKzy+jwRB2B19
         mbZJUeSzqBjT1MoVw2OZmCoroOlvw7u91SREvT9af/syc2hcVvU7HufK5fbW4LUB/6Iq
         Mj/hy6nbWzW4X+/6vD2vs24HE3KPF2JuN2FtaFpfqO44FtKkA6x4MTD3o4HBtysTxd48
         xmZg==
X-Forwarded-Encrypted: i=1; AL+hErGLyyyhI743DHL8TcD5W8B6rm7aVKt68V+A7Y9gs1flcpTUiKhLoChRBPJclnFb1E1cuRUyMnr31mBSLfahjUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z88JqIqtRfrNNkkcxz/BZsRNCsS+KbTaMBJWk3idu1nsSe/Px4k
	874p4HHIsq/wTpK+JhTouDAFUdJV3aSoplTunE8/+Ycu415rwAfCOKjNg62mhHWudR8=
X-Gm-Gg: AZFdTZd79IKTihRN5U/5oEEwIlJf2QatbhR+9JZbNji5wqH/JN1OFBzVTuHR6TjTcQA
	S1VAT4OzAZdOrzbSo6BvL1ZaNAmKu3SzvQ7f3Rqdw9SJQD4y/rUkSoa0ThdDeckyr3s25/1+/VP
	VU5J7io2WimyTDl5kzP4J+d3/t0bfDPGMzPPMKUg2BX4n3P5le+A+zOPFcxbz9B/eu8pSYuZa74
	xh9RiAEvW0WCZz2dWyAutOJ1+mKEbPskHrL1QEZWNsP2Ee4kIFCVNiTdVOo+MWnUtiIixlc9flV
	FV2HrG3qkhi3CGn36YTBJ4rhI2s+9O40DJbJ+lopcNaLVu/DGh3NmD8V5Ck1JwYoUCpIGk+CQ4W
	W56nAoiW1fZqu0AUIXbVwlZ7u/w7vajyFsOOqgddkDeG4nhbWCTK6C06cddS+haA6cYJMu64rz6
	bOWUngL6ArGz+L1FcuLF8hntzKv0LolqSntR9+Gxy2tfL9iklYuumcmGT0eIA7rzpVl+mXEiKU2
	fsOI8MVXxZvBUYab4CbqEkRtMU4T3Xj6EqKwB42xkoHljD/jKsUdIMBIKWENOiKKKp2Oo6UQBuB
	oGFy/ghbx+QRCClts2vWFV5Gzem+E3xx6Gu1hYXPA/nIkjiwAnU0b1xgD8NeYRGxnwgpwDXETM2
	7l9tV2CY=
X-Received: by 2002:a05:622a:1a85:b0:534:d386:fa67 with SMTP id d75a77b69052e-55e991b9dd2mr54338301cf.40.1797007138818;
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:39 -0500
Subject: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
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
Message-Id: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1501;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=eubpGiRdeJYIF2DPcyDXGGsPxl9Tf7f/5GXMw1DpwHg=;
 b=TVZXXe3JnqGp+7mR0jtKYQdItYvShZVEvuJ/teXvFhaVt//YyG1t7pl3EoXHTODzQ7CWPVweF
 USMxoM8pp96CjNQXByljr3iAMOFoMQn36ysb1Vgyql8kxXcBjCSDa9P
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

If tier creation fails during memory hot-add and that node is offlined,
a tier created for another node of the same memory type includes the
failed node in its sysfs nodelist. It remains registered after its last
online node is offlined.

This requires a new tier and an allocation or registration failure.

Set the memory-type node bit only after tier creation succeeds, under
memory_tier_lock and before publishing pgdat->memtier, so failure leaves
no stale membership.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory-tiers.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..72a2e6841ff1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
 	__init_node_memory_type(node, memtype);
 
 	memtype = node_memory_types[node].memtype;
-	node_set(node, memtype->nodes);
 	memtier = find_create_memory_tier(memtype);
-	if (!IS_ERR(memtier))
-		rcu_assign_pointer(pgdat->memtier, memtier);
+	if (IS_ERR(memtier))
+		return memtier;
+
+	node_set(node, memtype->nodes);
+	rcu_assign_pointer(pgdat->memtier, memtier);
 	return memtier;
 }
 

-- 
2.56.1

