Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007138;
	b=wfSnHeLJ/JdsS90XcM6zR5pmREAho4a/8i3p2X+1IyAtkViXsUYDLo9xR7PcS8POsfzt
	 XBrFRV6weBJ09hvqNXd8GmfkbjNl2YKXJDgtG2NDbb2MpafxhwrNbEz+RD9/SXr4QcsK4
	 1p3ccF0/0LUvIY/EQVu3ebUwTA46CgeHPq1Fx14uJ47ah6VAPxkhJGb7bM3mCmLoRnV6c
	 vg7Y5kBPZQfqDVXs1pUQUPSQH6QaGwIWTch39/qzCCLQE/ga++jDZQdZPN509jO+ltl7u
	 oWYC9lg4WF5aA8ydASzFpqP8XyehPnXXmAnXzmxDfyVuCqAqYC/AzTgEAfgtidiD4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
	b=rsJEtF97Q1QFahZmUSPAHAXwL/5hYPYzMDHQyccXaddoN3uj6QqbkuzMzFBh8oUUakWd
	 0Z33dRw2eoCfM15m8kv2t4+ORdIfmJwz9EWhviNrRJClisQ5/RZquEVf23W6Aetg6d4rz
	 Dv6BGrswlW8lanv0LWh5f4L+x+S3vWWLmBxdzDV7+YdNgll/+CEY4IkiMEYsjmOWs5ZXx
	 ww17PLIoy+Tx2qZmtNTKaiyHYhCnBfaXH5WeyzOkciNiidAFocRYY+FvcXG59388Tt550
	 XoXbwb6P1LNp7mY5+gjNbRrSW7VJzxE5VKo9KGeYpoSxDrm0F1jFtibMDNYh1ez3F/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC4E606A335
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC4E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e5a699464so13262981cf.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007137; x=1797611937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=WoAi+evEKrmoLZlxannfMZy1qty7S6d7esaP3K6rAe1OUw/9rwZNKc/KH3f9lrUBjK
         9gFyTdPkgqpYaIw8kJXsKjj5MRm8zkWjDGFhCLi0BL8080fpNrSm2qwCj++ChOAT2e+4
         XHkeSejPKJ1h/V5CWc8qxrQpr/8bYxFgkL8uxa8ndUon01NcA5klxrl65KQrq8W+94p2
         2J/xBSaCocTtCB4NNsyNu/pZUiwYwx+2We64Yi/ZqagmEWlRsuYlurayALbBfzD0mFn0
         F/xWlm+33yxrZ6VJ+MkmuYXtQit0zTNlvOYnRYXYSlrOyTZaoptJGcPGsFQZfcz9qCQQ
         iu8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007137; x=1797611937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=mzul5fGcN0q4tAl6O6Io4LTy5wrFdfB9CfPGH1b3orXHkpu/DL6OztIgIBjlVTTo2K
         T3Fm+LaWXBEvirqpDG6ThB60LfGrI5j6qI9WUvL7c0LVN5HgH0lxBH9bOPiUl0XGOOe1
         82JmV5L07slveq8u3+TnHZ6E3mliWL9YyPC91baALcRe+wiQAUkiNusz40cgWPS2bK0x
         avP81QdCBtr8J02aHfN85OD7PA4b77AJXJwfUQ3WNwuzqJ4pW1egAP3yJYRyrUBIRRbZ
         4slB6opWpbMxqhAl37i+oh65/qtfG/VjOQVIff64L6oaNadoDOWwp4KDil8QdP6p1lge
         8cog==
X-Forwarded-Encrypted: i=1; AL+hErHPJoYTZJ+RghMBfixW+s51QR0wLQzt48UAtff53tUX6doofvZhxASoEVJ8KgfqRWtx7ZHWw0XKI7iT0qrJt9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z86pr1B4kyOPpMv38o3F/kxF17nDyn96Df8sJcITGKK1YLjIcwA
	8eKdutQ/EfPPQ2lWxcnUBZaE4MO3UyeSrWKEIKhKO420q7NlWzQaOheJaRwLrjCDAWY=
X-Gm-Gg: AZFdTZefs9hnh31f2Wqar96/OJBJJ75ogQ2LzWw9YgcLrvypdUEAhCd4nn4B3Mw9T5N
	7+ANlaCYLjMeIkl8vaQO1l8eGT5Wbbu/HQFkw9JXKCQ4putSvPHDpwaPsde7JvkmhQ6Vd+yEOoV
	aw93EFPMhqug2vOqLPIqXo3pHX82HGwWuiq/zS6E+R80M6xvk7Ka5IFSun7IaRXfic+tz6LYxnN
	n91IMsf2Je1ZvTHApkOFr/QdnIa8oI2ORreVXqmxSnZiFsPH4XTAeRKb8aSuvCAziI0tehvlZAP
	koFDyHOntH1jQmskJZkvAcJmt6xRy/wkZinRU7vZKCRk2yMivbVzpRi7xb6COj7ES+iFFaSDfxH
	VACCHEXdBDoP4kwp0rQ149SQvIcrUPmxjbAdTYnIz3y1HGjY0MVBdtheGPq8o9yovVmhaoySic6
	IFZ2tzvc4u0bQYCz0LK+l+JGL81RqQVR4dRnwypqN3KP6hMzWe3DYAGAAlFfuRb7W375zEo/0Vp
	TAgTXew7Dz4fsQM+ANt8+zv19SE1nD6kRhrqEMNbvTGcrspGlfX0Gk8JPE3NKMkr+QpwOxiBJ5H
	BCU7Uw6DAm2M2AsOH+TjTAzbGivQYdOybGz7Ue/P+fBPDbAlZzkraSRT8JwafhiqFdvPm7GJ1NW
	GDOFusbw=
X-Received: by 2002:a05:622a:a882:b0:536:e29:e774 with SMTP id d75a77b69052e-55e99175967mr55150951cf.77.1797007137075;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:37 -0500
Subject: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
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
Message-Id: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1305;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mcNydDhZuY+bCw+R8gNBTWWl1rIbv10mit8NuoWPwoQ=;
 b=bheZuX/Dje4IsMPOeDplgmKHdQZfQb0hxqp4Ts0Rhd5L5zEBGzu8Wx4aqR4Jswv6VdheVq7Tc
 u/r5ZuS4XIFBo5xF41o0seFuimZqOOGLh04cY5jVyZu+Dl949rcv9fh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
padding beyond the requested size. On a 64-bit kernel, a compat call
with a 1056-bit zero mask ending at a guard page returns EFAULT because
it reads four bytes past the mask.

Validate only the significant bits in the last word. Keep the backwards
walk word-aligned so it also checks unsupported bits on small-node-limit
configurations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..3e751ebe1337 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1697,7 +1697,7 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 	 * starting at the end.
 	 */
 	while (maxnode > MAX_NUMNODES) {
-		unsigned long bits = min_t(unsigned long, maxnode, BITS_PER_LONG);
+		unsigned long bits = (maxnode - 1) % BITS_PER_LONG + 1;
 		unsigned long t;
 
 		if (get_bitmap(&t, &nmask[(maxnode - 1) / BITS_PER_LONG], bits))

-- 
2.56.1

