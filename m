Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141975;
	b=JZZA4cwpmmx2BkLpMrtY2ZZZf1yThjuwNnQhsBmnsnOasxoG0HcEe8rn4BH9KtUzFZu3
	 1ARSquITRxBpAusY+2tdXLjjrUUlEpjfiNn5PK7T7/u/Ajx/eouOQIPXsE3ajZ8s620Is
	 HKz45AfKYSXGv+j8Sr8wV2FMmt4/gangSm3mS7qRYS0ajhiiau5h3xEtrRt60a0eeShtT
	 myFkIsy13wZ3VsLPmHIsCDlu0yRp5gS805jKA38dEY3OzGEAaTSvCGfiFfzosD+yM7Rh2
	 L++atr+beHV4fr2vFTYtj/pBLywlGJ09+M2s255f2fmBAtJWnJwBgKSD6wojR52X+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
	b=i/I/AoGVY/89HhB/M+fM3LMUtkfSVokD4j3BET4E3nXPAMgmvC0KAB6dliUTscctWUSl
	 dXQObGcNi0E1SAowhmhwpVYPQpYwqiXhjqN7s2KW3R48UpxnKA0hS7AhdXCXKAmFVVlSU
	 GD8Rqzp0TJESkDb/D44r9n4hdb4lbcU3Q9tUcPw6YvL4RMIfGzaoTwDYTFulnw9X7k/ht
	 HCWiDnBjnxVUBA9JQCtt3p0AQUExjDvNj70TT+R5pIu9wFmq83s3oFuGUODfMXgRxzz/z
	 TjWDkeacvI9vD90svl8oZwRA0halvzG2k/fzez7Pb1/HWO86NR7ogFW/1q07WrrHyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86BF60A381E
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86BF60A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so16709936eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141974; x=1796746774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=mB3be0lMU0XMDcHjpLSiwSU82+uqesHfxkwDZfqQ7/vDD4XRwOtqhDYBxdAxnJ1qoN
         aGxqwG7VYSpPxCndyxVqOjxlqQaC5CckZQ0Ln3pgm6IRjEtpMJXjJ8Pzn4i8ZcXMx+DH
         HKlp7uPqqDr30TWukh/lm0z4jFb44ejqw5uD8s6QQ/0LAU29CuR+pC6zF2+unZWfdCPh
         UKVzjjbkoZd+TmZ1zfendvngQYV9bn/vDKxmvmmXYhmJJ6hErQKUsd7ZknDyNMHwDKNN
         iH1rUQYIJAo9bZ5TWz7hiFyhuakoWrlk8F9F6qEX3zhdx5aIm6tbzGBFYFpBYQtP8ugK
         UTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141974; x=1796746774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=FIeSqAdOT1vrvyZHJ+KnbkuKfEKBOSPS8uMV3kKdcwgF4MWNWagOZyqAMk7CBE7Ho0
         WxrMOG1jIpQyOHVU6S9VGVl742L7yyqm+CZa+ibKpVpSk2hB4Qs6tKYuzmOOxDFZRobY
         xT3q7yXaQfbdl1MJvDGqdNAT9gG3JyuIsOlbzX1Ksr+yAcGiY9/Jx3k1lk3ATh+UdOED
         fYPFsVQDUKdrx8LCpVOI/B/0zNCagbQaXRf/bluhKQX5PABbH+EDtV8EeqX2LPPFUdBz
         /a6SvOv/YpwTqKl7UlTiSPRYHPizZtuUdCUZC+93rsnPAnQMMQoKBxsJuQnuWTqszJYj
         Z2XQ==
X-Forwarded-Encrypted: i=1; AL+hErFPo1m4z29GqVeSQGJcqpUabyK4y/yS5fmjYN/sl8J6M9GXBAb5yHuwKgUHTY7QzGD/T8dLhA3Hpl5F0LJRfA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ejKqmQHQUiSosp6D839A1Rkecrpy4jry9RJPari6FLF7ciOR
	CGAtxeaznlFwMM0i4tNITbV3hoDf00SXYK4YcGlZnMGJd0Y8ysGJ/d7f
X-Gm-Gg: AZFdTZcJHGb1t/MRgPdmqK/mkO4oDj+3rRuhA8lr2DKQazlSTsNO1BYbn8DWupFgdD+
	hsigtPvECKU5kakGpvmGOqx6GjXEkGj8ylJ8NUtKxfVUb7cCL7ozYx+HVa4bt4RcMwSFKx8FY86
	YIhBW6AZzNJtQa+KShBCUu/kWYc4AYqpgq+i7qQTvvsAwVTqjbzG5ceiAFNOG9tksSxtPqbPE4E
	wlMJ3jqqraNAGMrZSx373SUrzVumpSsgTvBDr8lVDw6Cf3ZBszQwujDRe0DlrkmzwzNZdseTvIH
	G9rNMg63VMh/tfpLRmOdMkwSyLZvlfFsfrbmz6KdgovM5vgl4rH02BDb6Dr5Tvx93GyOsdE0XNz
	ZZof7zDV2K5D+T82N2R9y6u9xZ2xAmyTaPYCiLj+kbOQz02Vz+0olN88DKTPLjle3VVBdiedJkw
	2V7W0WfOYK8mnszrSwaix69kU6I6EDigb5fHC8GCWg64cUTyljLEUXIoYrtbqNNxajSy2y/C3JR
	uYtQst0oG0r9BwR82R4r8OyagwXCVNx21uu73BhMAK0O9TuUjikDqiHDaMXjYhPrwWw+BE/wGyN
	BFBE99DbXRhsIUJPAs/WuRZpS2qY8F4N9EykWP3AiGuS+GMGXbICwXHgUDOO1AG8r1Lj9shM2gR
	2WgpFC4g=
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39622618eec.23.1796141973282;
        Tue, 01 Dec 2026 08:19:33 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:32 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 08/17] rcutorture: Emit the version with the statistics prefix
Date: Wed,  2 Dec 2026 00:18:06 +0800
Message-ID: <20261201161815.1637481-9-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc10..397220ed7064 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0

