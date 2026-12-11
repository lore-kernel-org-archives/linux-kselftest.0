Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007139;
	b=U7yAUGDc0/9hWat7vhs4o7BRLWC63c9sxLk5i+G3sEfJGv87sxE6YLlB1sU/aqcHbopd
	 2Pc7Vg5eZnbC2N2wPwEGnbHrTk2pbofse3X3LF95BhA2c+bnj4UgHNhGHNMYgNkRu2I5Z
	 VfvyVTaXk1mIjbzeECCT3kKyXavhLP1STEQUXP3MFE29Fq4xe+Quq0AddsVmTLQU6SZXK
	 2CDbIX82Tz/GiN61M1R75sH8c4Q8Daj4z0hzuLPyncfRCjJoKKXRXkrPUTsqucKm3+lDE
	 34WfckfJwCeSnHkASPKJ0428IWW7IftTe5p1MaPb8dfeADLPGkM+DlIVulk3F9iAeKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
	b=GbCJmuP2KC+4gB63JRisOBxbkpBHIPfnFkWWj62CJ5GOtctR/lkAa77C8t2fRzSg9MAe
	 DYOspFDkAPUuMpmxW106BM9Y1X+J3jNGJcqjMrbgTa10JwCdkfxtTSTsnd/odfwJSV+Gh
	 DAzOXuRGgRhgh8R3Kas9cDHj2KvBwaxzazDeUEMRYIhRSDXquf3TiPXqR6NAQTIWzpKAh
	 vc7MB2XQ9at8qiNHwE2BQ4DqYCXmKFrT7FNxUSCf4TEOR0xu1cHkfQvFO9OIy04Y8O+ES
	 jRw7KB6usLgD+yqwmnjH/owo2QFanxLYOWzQ3lxrz0yrN0XPsVhWGakbgHMh3377GuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7A6606A33F
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7A6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d4d38913so10959936d6.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007138; x=1797611938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=noJdSuCbdwObdvNKD5i+y3rP2gYPmPFyn2B/R3ab2cyXN/ndwEcR9d3b+QXC6NKuvx
         5OTSoKOKkXxZP3nCtxxjyvDrhXhWLKAG4BZuDMxZjzsD+8m6HQyAT/f47WhFoB63/1gT
         3z7H62daOXDI6wDE6a3dnTOMfXSQQeIh4jETHrl92XZP+k5bkVXBuZ1eJG0M98NCBCj2
         xv9ZJ2nQaRTbwZYBNUa8vSQ4YYEgZlxRwaJJwFd3BBdh1rI5/2meU77SyplBmHKYohYG
         7SEmHzZ6Oixm3ovhmE5iQe93QW9eei79zI0jZ/vfb6LaRWQtJ7BXnDw1xsvfiL+0xF1w
         IKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007138; x=1797611938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=oPoaSQpwqlyXohkI8RB1hNa2o3y3ua9IPGnrZfShZKxxZw91DHq/LR/pS5YBrrkPB2
         ZHtSew//iyAJogg7Nyyq+rP45pFuH6tnm836QfsAbg88jXszHAFCur5VLmKO0oVjYM89
         ebINUdqfMjciHPeeGIX565IrD3vfAbcrIMDbAr6+17ouT4KtF21zN1/2d41vFEeNCP6D
         Ud7WY13aZRgZA2BbvEYp9Vun88X7GajJ9ckpKJ7HKu5sL2eDRNsc8hiNiTXMtXybS+vz
         A0togA9xC5KxFW7wCHnFCxC5Rh3Q+B7d00gWZJ3K764ZsnAOAYoyXKmD/82PekSPBzOj
         OlZQ==
X-Forwarded-Encrypted: i=1; AL+hErFk3LtS+ThBl4IdIFmc0MfAu2SSMBYdW8kIhkiJQ97fbjwIozTJehui6p84menoei6H6eXUk5s1Uu6jRxQLMVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvwAiu6zEyAeij6aqJkSCnBFyRn+ueGzmTzOIHD53mrVjT0D8B
	FQmluBni6+/yU0c2KkWiBP1kYEipzY20vmMTBPeOnwSaHoE5iw6bzRjW1xFdUCP3klc=
X-Gm-Gg: AZFdTZeDviU15gzG61PH+d3ik/TQ7zCgM8MiEaqTaJkG34n9UuyYUMITbPu5QlQl8fR
	Rbmh+0bMNK9G7uohDqpAWq0OdJGE5Ld0cICCc44zZOmYutPjq6+FVZi51Zio1sFIjci7qBsb4tB
	Du5Z08N7/cq1+duYW2E6xHdmSNnuIkfHYXZrMX2Q0YhjKL3JP1/1KmJUbGLJfxyvK3A4t0Vtc6H
	s+3XMwjr1ywSZZVISjDdKyWAaQ4yehEpPmQ1m/kCZlHh4OxWIjN2++71Fqb+OIQ+/EflHU7VfYh
	OLkYqQoxM5iozw88KK2rv3vk6W8GC4LI3m3pinmxuI0QvUaRG26pjTYH2bsAGvBim6EUEoTdG+7
	ZzSvbllzIzL0sQUtB2yYRlMxSbtf/2f0YaWKV6hN+BsD5UkodXx+7COhH8O+9u6lxGRyZH0E2O5
	VSJ0eqGFlcDp2ryENj5vfsFScxIbkGoC7lS7kCnwHgB7QimHG0I2rIFoGfGSIr5NVeve+XQTbgt
	LkEjsNNQgTuGzJOzl0AuqYNtL3hYLlmclA1X5/nxzUp7h5vYYSA4kmuhZLd1lK4B4rDD/xZ2oEY
	nzS0BlYZ/gYrPdrz2qxNLAv2GZWkgPSs/IK9PKpgxYUoLU6zka7SO1uYoX7Krgzz27gQDs+mv2I
	Cl2JvPNGyggQNPKfpRyC0+C2LlV8H
X-Received: by 2002:ad4:4ee6:0:b0:923:c3d8:1862 with SMTP id 6a1803df08f44-923e58b4313mr43950156d6.40.1797007137894;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:38 -0500
Subject: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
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
Message-Id: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1262;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=6cc7NZrauLTUHQdt1xIx517jz+w0DSY+HIfr06BPMk8=;
 b=+m9qPgNE5CPN7K0thHRuwI2F/jMGObtIqLwNztnnjUtkEdSv2uy85r2WZ4Z2ghWMoD49VRR6Y
 2nWWWybIQG1Cz9McnR3RjIo9VrEa0I2+TpPrfhVfzU7yjfrFTo8VMdJ
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

After cpuset.mems changes, get_mempolicy() returns the cpuset mask
instead of the application's saved mask for MPOL_PREFERRED and
MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
Rebinding overwrites the union containing that saved mask.

Update the cpuset snapshot only for policies that store one, preserving
the user mask and the existing preferred-placement hints.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 3e751ebe1337..a126c3292727 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
 static void mpol_rebind_preferred(struct mempolicy *pol,
 						const nodemask_t *nodes)
 {
-	pol->w.cpuset_mems_allowed = *nodes;
+	if (!mpol_store_user_nodemask(pol))
+		pol->w.cpuset_mems_allowed = *nodes;
 }
 
 /*

-- 
2.56.1

