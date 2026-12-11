Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007138;
	b=wvxVOja9eDQgfLC2AUzhJPUHfJPjx1zC5MAb8/jLN21vxk14TmD1N5p1X4BWRf1CNYyr
	 2D3A90GjkMgDDI1+ylNYoFWgbn1t5fZ+bLdHyKV+G4RtfNiVUIfOWKW+nNd5CH7fie38p
	 8wIVRQU0hKUUzEca5RtWtP/62k9lCyepk0jUZJWmJp/1DlkTp8tgrhYUSRIGWvwXaAiJN
	 8nb5t721qvoODpADIUaGDsRQj+DjbvggKwdrdBa4n3dIYKf7NGBiHnKwO7FRb0pRXkhPk
	 WvYv/k/9yI1fYAaxMXo63zSMF00PZfZipCl9oE2ZA1QKSJeRzS26TQW3QgcD9xhVv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
	b=nZ1n6gfcVjXCQicqk3TsdtK34yTQT/Mx7y+tCks/PXDenkMwlh/uPwzOpmTakncaPNu5
	 OqPZUCmycomDUgOnIAxausQgfYMtvmJZ7DPD1S1NA2CAnbTriubOj4F+OYvh4GIqeEB7B
	 2lfdOU2fWTTEa7M8Uj7FtdoRS/GqcrJnCy5uO4H5pnXpRbbfYe+mBQdXgXF3tDVZSenvL
	 IJclBkZ5LJLsanFFo/XL+GUfvGUd70My6gil61qOdRE0cmK3rHhmEajUcxslzEb8bpw0d
	 KejsQK2NGidrirzShv+CwaN9KJaCfFli9KxUdfeuNDxVxOK2YWAFSnutXxVD2T8Z9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553AF606A327
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553AF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92123971d1bso6673106d6.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007136; x=1797611936; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=mzEBGgbzYK8XgW8q98PA+hofoZYkqi3ZxRxwZpWkTcRKNh5eD2PpVBtCOnzMyxH1dc
         0+Q0IjJh4L7odvVCJPFcAT2OL8IYYhCA7NEyuZtGv1uwTlhJEoacEYffCiN9Q9IepWIv
         oI2oFZE3UpxDzJbHQV0XPg/xjjflPboQ+PHA5MHjpkTtzCg+YnpKG3OrK2EN5E01F55l
         cRHj0oH2iTZ+9xzcjxpc+RPUTNMOMAGth3FCEktVOmGmenwaXloiPJbzEYwv2CuvaU2z
         ZroOup+ZkXSHODiQJy2w1vM+JcEP6tXDOUmfGn3pfMkOnwHYvsNFObmP2K0YjvU8v2oK
         5vOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007136; x=1797611936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=zIk1ztMo+RtA6H20PdPuDX0S5WEV9jPQmRGcujkgj8lPXsUnX8+9l6qbnL72xDquge
         JWakplgjbASbIwDCG9uCpjZOUcG6UactfsXeoGXmjqSZT8sXvQSrjd32Sw5P498EtZ5+
         tNHM5v+3/6ypj32S/Ih14ySv6FD+GC8kx4j1orW7/rRJ0CwTB977agQJowJEAss3d+D/
         vytIdhTNjzyuh7Thx/9XR0CPkyz4ZAUt2uAzb2BIxQKcYB3nwOiHb4b97b7ptvLW35Gj
         014rH+GQZWmH4ssi+oqqkiW4w3LYjXIizzHDbEwL5oV0seN2f429NSk3YMPscblVa/LS
         mimQ==
X-Forwarded-Encrypted: i=1; AL+hErHYzHlz/artP1pwvdeJww2x3PA16sPBjFANNBhPgCfqsF9q7KGodduSe30IFbD/Nw+XR0xyoT63q2/L+bTdmWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5mtULz7rkhjPypr1yOj6i4uxjbkSW1eLgDyhzSa+8btCOCH14
	GYWWfurUGSSs0MdjtWmrMbODRX11mCn981S010RQmu3CBqt0gkWHvdDQDuwyo9d6TFI=
X-Gm-Gg: AZFdTZcqgRJU5KwpNXt1xi+TMQD+9D7wOTXD/g7p1bO8CX27bCNCZASnLrkFWoQHhPK
	335T366YZx99rIQ6ICEJ+wfvh6Y3FbRBN46kFBYmFzYtiGHNONhCtIgt7BdF3NQn0aJ4o/17ADz
	Td0YhaGTt9usIsIdrEP7LJr7I+ibvnt9wgZaWWFHq33IXH+fZ6kCPXqxteincVxtQs4u2VvDNHK
	Y7zbq7egtkaq4gTrPoYfpq40mXOfitEqT3GSsxUmkm2cCCs05S9wYOwTHiwUZi2xrdu4jixEPb1
	nxAdlwzwH7YhkoaVzIiQNBsqMF82V7j/549L6a/0U5T9GP0xfsbNNGG1G/3aGTpE/yUv3aZfeL6
	1euxAyYi1inuLQPznpTYRj/77KEHwkLM2hq2eugda7TQiZHM+2RVdYUjoV784dG34C39nO/UnLq
	iu5D0BGfQfX8GtOaf+XqbWHpCKE/XLIRofgf9wuTaTB744ppSVQ7LNQVgxtwIezZXYHN+gnamPX
	keGOitVcW/ulyPT5yQBxqU3OEc5exfMb7zBR0TgsKMNPFAgtJTqft44V4iMl3zhhT4efNOAGYoJ
	ngYkefEz21SFy3YXFkyu1JXauc6ek/Jrql39/IzlVZ0RKlB5XLwqbMJc20is/OHyLFfOrAe3bqT
	GI3V+EQ4=
X-Received: by 2002:a05:6214:20c7:b0:919:557c:f0a1 with SMTP id 6a1803df08f44-923e53d9292mr46606676d6.24.1797007136244;
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:55 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH 0/6] mm: fix mempolicy bitmap and memory-tier state
 handling
Date: Fri, 11 Dec 2026 11:38:36 -0500
Message-Id: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRszaQBCmmr1JcmDitR7yRo6KI7
 27aLj+Gf04SRIbQMzspYmPhaUwweUahrccPFDfJZLV9GGuMGjDMU8/hUG/eIUr72pWFK5zToFT
 NEb8hRa/qb1l9h7B8b+i6blj/PclzAAAA
X-Change-ID: 20261211-mempolicy-fixes-0ba98494990e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1136;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=xVvGk1D8Upck0DnQ830LJTmxAlz5UStIPxuPXBYXqj4=;
 b=n7eGU6Z96QfFxzbQTKdfkmMYYyJjSHGTLz0qd0kxy/HlPzxJ5263ew3vHnCth+IOgUNAcH5nU
 lRzwG1RRMa3BhRpd14V1sGOIJRfp5jT24ow8KYhyKufFyWqjROeDeOU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

Fixes for 5 sashiko-identified bugs in mempolicy and memory-tiers.

New selftest for mempolicy bitmap bounds checking.

All fairly low priority, nothing major here.

---
Gregory Price (Meta) (6):
      mm/mempolicy: respect the size of the last input bitmap word
      mm/mempolicy: preserve the user mask when rebinding preferred policies
      mm/memory-tiers: set the node bit after creating its tier
      mm/mempolicy: check the output bitmap size before rounding
      mm/memory-tiers: mark the access-time mode read
      selftests/mm: cover mempolicy nodemask bounds

 kernel/sched/core.c                       |   2 +-
 mm/memory-tiers.c                         |  10 +--
 mm/mempolicy.c                            |  13 ++--
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 6 files changed, 139 insertions(+), 10 deletions(-)
---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261211-mempolicy-fixes-0ba98494990e

Best regards,
-- 
~Gregory

