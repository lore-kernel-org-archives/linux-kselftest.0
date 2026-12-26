Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278539;
	b=uO6cBf1gzZ86n4cGWY+UwnDThC+r5scYqsR/t1XDMnkCVx2+tHf+NOFzUTJnUl2dqkin
	 4kf0GKYQ5SNJuWH0TpOv37T9ynpbtkwxbiPlt3mmH3pryIV74AIZ6W5Xt9PO8NLrz+o4z
	 ylLZRblwarh4ABd0vaN6QcKB6eYvkQrV0K3XiV5XDUV302w2QAytZphuQ/QLHsdrEFXqn
	 0/MlmgzYG6niNMuaxA2GgxIEXvdUKPI+UJO3MlPz9LXxGr13Z6ME+hY3P9PwyNiaCMWlO
	 365AzhrXb+XKyWo7Ls1LxWQsxzAngoL0PY+pd2uj4kegaccjUHYIg2oizXXycD8mj0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
	b=NHjZIPczi6DJcWk8KcATaFn6A5vVSLz2Wy+ep3SCuw9sGhdUSS6Yo9SKJPE5gNZXION8
	 rzkvsAUzweZo6OOwDgcrwdJCl2p5eUt2AHDghz8VWLIUzrOpU6g762czOW7AOgzxg8gBY
	 uYCXSxh3VsCvZXmBB/O0jPxVZIUvpXKHxqKKC2yBmfQKZOWZ2VmeOtPkm7Eg7ZhkF/z7l
	 tCVIjizZx6oaA39g94pvTmM/o815caybqO1Yv0sBazEHhk5UC4KKcIJzMgD4FEeRxkndH
	 TkVY67IrBHEVIBQJW5tEwkDMkHO6xkeOfKDRL/wp8hYm/MkZhgmwAzi+zEhN0HFE8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O9DG/V/q";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB05E606A322
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB05E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9DG/V/q
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f71bcc2762so21908705ad.3
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278538; x=1798883338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=O9DG/V/qHX9m3+kWEAop4QugXOiVjOVd4zCa72DKIFERGG6OrFnGd+s187x2UU8pxg
         7//0r3LRspCoy1L7kVe8CuwycxHZ5BbASAEatpAVeCUfmupAMDx9mryDWmdwiIHlwXv/
         novkR5ASmiaHrtoFKKI/q6jPF28tixMtMl26BTrsF3N02OhGK3S9mSl1+DN68uKJNnEm
         tz1utMLuvgcVKuqMObhBLhP90LP6xWoNt8RjljdMXOxFZ5TPzGWi4wAoI8EKZhf7rsYT
         hq7ZF9DlbB6woxeTeFjRxJi/TpwiJdYzZ9pFdvyewVvKozk97zjNDGJ8ZqZj7RWpGBwA
         U12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278538; x=1798883338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=jbMWus4fPcln4TtQWbgLhVFKzIeV8ewzYQ5FNQnEkMJYM99kdmUEDR3Cm+y5fc4nGl
         fOxZrtHALRKUbl6TwD5e6Y3ZBkYxJBkseJQ88dP6ti4EEUd2V4R1UfezdSAOYjDOAgoh
         IIk31TGDGuBDUmuooa1M8+r9egwlUgt9V03RZIhOCP4Ba8urgsV/0u/AtL6EiHlzKuhK
         paQ6ij0xg+ERBOWUq2foHhOMVtP5UvD8SelSGmDUy1UVzwl99vsNU1ciKRaxXs3c/qHO
         EQSwLBtyZWeIPkaZrJdlJOwgSm/aNcWhalqC46BcMMUJmhevBvySPEvYuhCADJgHt2bQ
         mbXw==
X-Forwarded-Encrypted: i=1; AL+hErGRT74eD1c6U2K5zlntipuJHhS+fsavEL1fjlIMj3pG8Ap7j2CFX0LlNZqavN2ownM8gg8+rtAHy1sV+0GaeWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqRhlc2G+c6uVIApKb255OKR5kELByuoGDkaJ1zXEGXXwn+7wD
	mkQR5eT//qYWi7N3Ta32s0x35bFUgAfB1EhgZBBF4U3LBWXeY1j97wGd
X-Gm-Gg: AZFdTZcxKqhic6d99zWXLzvsTB+Yfa3A1ywVXZeu4Jq6M1GwWglfoxxScIrW5FYoG6h
	PHPX4w+h14BzXW8W5nZ2jzNntH342+ap3bbuzJRY7hGzEq4r0ZAtBENp/uKhKiGsIEbnofEAAUv
	XL4HKQLI1S/EbW4OyVxNB6ijITwlZGOdZy8U9BUEC9mGxkA+9MpLEHMiPk8bnAohCVHaRZLRd9L
	PtmGzFLTs+sFA4bisz0Ag3T6TT9yoW9T8jj/4tan43g1VLS0oy8V0c8tRxRXXzwhk5DmQJvi1zk
	86R/HvFQSaAZdE6SNKVG60K+OAeyn0YrQmS9AE30dv6UXTcp8Nb2kgt1lQc+MuSeEquLbhiBAnD
	pb0pRaxNtgph2DMvk0Lbc08Av4N8WCBETUa5dFyEUN0X0hy863/qBwrFcSOXHyk3hyyiFSbCopd
	yYDGQLndaIHyr2+A3N2T864wrlr3Xkj/RaQbz83BxZtO8gjFjvR+0ylPtThf2EiF8nQlZ7d41HD
	S31qUhkesEc1VF/nKouo61Y0rk5VifDEAcl0IhHNaTNePBmorkCQB5yCCtnsrT7gvlm/vb2M5+R
	9N6NXs1+PmHZvr2SWILSsBPBBYzZb1QPFe6AUxL/cMZGTBQrVdlQql5jzy4h4DqpoAjVaifiYbl
	2/kcXDO6r3LOLkcS8AyQTbnp0gKb2ff44+VftESAs+os5TCllNH3zS2zvqVqbxndx
X-Received: by 2002:a17:902:cec9:b0:2f7:2bd5:6df8 with SMTP id d9443c01a7336-2f772392652mr129864105ad.59.1798278538054;
        Sat, 26 Dec 2026 01:48:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 08/17] rcutorture: Emit the version with the statistics prefix
Date: Sat, 26 Dec 2026 17:47:56 +0800
Message-ID: <20261226094805.1081268-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Fixes: eea203fea348 ("rcu: Use pr_alert/pr_cont for printing logs")
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Add a Fixes tag for the commit that split the statistics prefix
    from the version. No code change.

 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc102..397220ed70643 100644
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
