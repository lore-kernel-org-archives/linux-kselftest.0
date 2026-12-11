Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007141;
	b=xjFsyMKA1nLtnv33jddVQCl+53rV9YkX+XDNZ0tvCc4Wv5I5+0F0vdWBP0gvDcRychAv
	 HOyUCFCbDUKgW8P5oypAQ+7oNQIxWZ8FpYRvIcbr1Yn6ZTDwms9wUstLLZ8ZqAKJh/OVd
	 jKRevMew6npkMiHdotp7aC7nq5/l7nps/VVsB7QYUIVfSGQgnX8TfSHQTUc3iC0kjAh+n
	 3oouo9wtjsyxJ1HHUoKaANDNWjsBsmh5ZDqoTZx+shBkCK6WP53jzsKTW7kNfJbmEELK8
	 fYoEDMvo4TtHRTJ1zxzKyAWeBos9f5hbujwmlQDfMyLp3UmUTAyMZtfHLoHi9VVPc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
	b=sq8Rsr12SfYN93rxmDd+cOeJGLWRdFpGsSTUAUZgVF3QXBxrSpDNxEiFTEmCoQR+HeFh
	 AcIlOZwNyHXom78+3RiMXWdBx5fw+RaVlVQwuA2kZiGOaSn/31Wl0Ss5E+lOvJ4eAlnDF
	 nGEcz8erdr/GV2ZImwEC+hVKdDiVNLDC2NQnhMwxBiunYrFazcmuvjNxUOwSDP876qxZg
	 FoMIsL9lmtjdU7YSD9Fq2FqSv2vWR49G4GZNa3+Qs0fNNHG6BjcjsdQK0G14CFUFFHnb4
	 U5WeLWSG1y2rqNUcXgQjuWYKykIdeIV4dPPLrjDdY7sEzXh68MHrI9mt2qaR7ZY5t9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07215606A682
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07215606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365f9a04c5so12616281cf.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007140; x=1797611940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=CawGvUQWxFxCUx1CFEb1U7uLH0dvQ8cdhIZu6hGIWUzCh5CDxsUTDl2WvD4hoKZv+q
         xtP9f/7nhzsIZ+nIlLipeGXVdjSQN49lEXjWzORqGmHscJ7nS9KC0ESkoVird1MKHExf
         ikcDV9BpQxQhD0dYWIgw6KJyCtkABLSFDzXnNL5hyerd/uYN4YPc7Q/STIgppIlKFvUi
         PvPfhh9hnkAC5/eZexcysbCMQ2PnsXWiSB9JvDiumWhOXS8ZawoGncn+7EQ5BFXMeRZp
         hTqwxn7CIDU0lw7P1HAMcNwF7dqXOwYWsK9g0MHhRyn6A/DcQ+lyD28k0cfVk3G7nucn
         s1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007140; x=1797611940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=sODc97czvHCOBza7SqVZ+8GDlQWHRJ+ZA7bFx3nz04IrtqUVNUf4Y237+3Fd4n+t+R
         r5tc6hLAuxtNieldlQFxsFf7WxmWwSh3YywrRaWyzufGrlKNfEzkKPlGv/Y54FoncdMW
         TacVH6B25ydiGLuxOII3d4BiW2PelIvx8XTRtBpg2rzcKXHY6miYKODsgt8iAT8u1ROl
         6bQJm3BONg67kSrktj2HvefnVtnBERTn2BN83UAFPk1H9iXD0sRF5cqIa6x6UJbCrs54
         g3bMxuxvbYXwgaF6cuQMlrcKz9kAXkzuKBbARXYag3AnZ+P9N4LG1Ie77MvjO78dB6IR
         D2iw==
X-Forwarded-Encrypted: i=1; AL+hErEcEWOoVPD6bMZdoiuwFDKfSL1uUfmdON/KjHxEEmoySKPkeNyxqbGkIlpXdQhFiG7j9vdyAG8BbNyb+5WWUiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z84utAWWSFGar5jFy9cEBmTRFwGSq++zhfVlRHeqKuKAvgb9oRF
	esS5GrHlkJmJmBVycU0D3LDynhnDJMegHSFlmPL52CsxMXc7khVNy4MJZxCnAJUUyFU=
X-Gm-Gg: AZFdTZdoArUPcf6qsAN6Zm11or1cLVq5UYqQGWp8n9oFREXBbJ/UYPTt8nklE7Vsrjw
	6o4gbVMN3BQmpfZpnVXYXG7ZIK0+yFSr7TIrt+ZujympDlDU/CawLxlG4KkXcemig0HHAr5/C+3
	WsOOyTOiwDta7WkaKpK0AgZeIF+Nmqeyf7HVRz7I/7724OjHXjThEiZ50y3cGxPJ5RD1hIGiVgJ
	sP4nmScIssNE7Enm0XdLa2jAo4f9mnydGwDwPx9RpIwJeWvpGkusAsSZw3E/rQR37i0j99yOeAl
	AQtmuJHEit4RgmLRhgGQwq+TADLRSDkLNqZ6uEshM3+L+LHCpwkh4MnVhTM0KLiO/50GDBLfjmo
	da6x34tqSranKVTzNeJjavuhGOjr1NAs00lGyNLG1Z9OX1OClJhDNoHJ9U9QjA7ABV+O4M0rZnV
	NZfXXzZ9XY0ZWVdln68Nv213xDNNTa2CnWYgx+MjV0BVGivew3lpxyVthXQxQN2JwIm31ac2kvz
	+JpUhVGRVBaG5JOkC0Nrq/QBS0NvZXXa9Qms6JY+cwJs9Otey1gLCFAMf2XOrioJZt3qFZl6KUD
	Pqd10nkEpqkzopA7gGt0jWupaAPbn1cu+/JPecFtkY67FWLNMqHNPCvACRMlJvXYGiqrURqpqEc
	DSERPGEQ=
X-Received: by 2002:a05:622a:1391:b0:535:8519:6ebb with SMTP id d75a77b69052e-55e98fa98f2mr55838381cf.4.1797007139741;
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:40 -0500
Subject: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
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
Message-Id: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1595;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zLYUhD5cc3Vidnfx6xRsFDaaLs9SlElkLFx48TqALtQ=;
 b=UfJxYukXy7+In6lLdbACYwNk5FP3DqA9rmFtFKDaFpS2g9EozrbQHhberIYgA+FRxHG2KpzCv
 bwD2NYYDYM4DERAcLHtVnh65OWaO52L8fPNoSmEYyf61OKCbUEV6ITx
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
maxnode == ULONG_MAX returns success but leaves the mask untouched.
Rounding maxnode - 1 overflows before the output-size check.

Check the bit count before rounding to reject oversized masks with
EINVAL and keep the copy within the existing one-page limit.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a126c3292727..bc05562ddbbb 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
 			      nodemask_t *nodes)
 {
-	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
+	unsigned long copy;
 	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
 	bool compat = in_compat_syscall();
 
+	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
+		return -EINVAL;
+	copy = ALIGN(maxnode - 1, 64) / 8;
+
 	if (compat)
 		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
 
 	if (copy > nbytes) {
-		if (copy > PAGE_SIZE)
-			return -EINVAL;
 		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
 			return -EFAULT;
 		copy = nbytes;

-- 
2.56.1

