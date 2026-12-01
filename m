Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141989;
	b=c2Y6WqqoQz4DcDTc4QuCmi6hB8aur/CcC1xZbVh5JMQyFmt7F2d5ztpaVTNf7AyHyBjG
	 RmejwbUz5Zn3n0CcOjeD/FcP72kIqKNMxTv21pM9ZPrOvcbUyDB+1Z479pdQsZ8gIdnCd
	 19MWBEvEz7HNnFqi+3pOoRhnTgI5HxpzuWog9nSq0YGs5sbjPHCtAYaro/JgXhFhnjgGg
	 wZBjMPYnNx37mKBWXIxOK06CfGYATVYnB8N/VwvZkvE6ESDfoWVoe5kSkFAuOhr/MjU5v
	 73eM8YltKbZ5Xxopf2KLJtgOKX0EKElJvu+jS8ulIKoWjHAQljh4K3HjoEv4b3kYlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
	b=kJXNbOwj+sVuR9pSSbEAhLZO+TVmP5WWQFZrDi6drzsmhzN1xv9PP+UvrPD8b8jENaQ9
	 hGhUGcupCfox2DaAWmZ9/7QOzU/z1yX9zq77ZYKl2tDE0JCEunP8/FAFLJgk+sIy+RWMU
	 ibhFqcLWo7wvMfX7WyjY1RPveZz0uxWBdGeBesPydz3M7rHsORhfkapgZsOS0dRTaV2/A
	 TQzgu1idPZLZfmZ8Hgvtk7jQCYPaeJYSHDmuDemSQp4/G8IIPCs4bJ5ry5gKsRG7glxe6
	 LLHNktZrbxz4qX4LkIcbW4GkAME8w+ilT4qq2hnbcDO0b+RaxHpYOGpOsWY8mpUlvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A078660A2630
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A078660A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so22416442eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141988; x=1796746788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=dJ3kpOHxDcmZPXJVBwsG/MKS79Q639uW2Ky3poadxP/p1iVfJJpnBpYYah26mkdSBl
         mCS3A+5aA9svO0Y2mbWl2DdgPFHRChBhWhIotSUdXceyREPEk3HjVMtn/USlPTeRJ/5q
         4VyQTOrBL2lRdOkKOjXorpkrU6LkUw//UhCprUXvOw8WOQC+mLT+qTwWHNCk0I7CXDzq
         E1ODosfncqGspSN60AF7ig1b2+OArw2xrP2KkM2+j3EBK9EZHoDMYRoLU236+4Xtrx50
         B/lekoqqq37QzgWgVKJk/9w8Im6aZHzGoWK5YZfxn5U99HbDilQWVNY/fRGbQ0JTQhOt
         2kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141988; x=1796746788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=FMAjAYgrc5geLxmP07SC2AMt4Mj8ByP5jk7GzvYHRmWao+otxzxFM6xvihqci5oISt
         FJX/fQpufmoSSpZGyGJHaJxn+fHEf9LMTm7MQRMC3inqf5yVheSA9KScg+MGX8yQ/78e
         AXmFS6gVB8JKpPCtFMtGRRFnzN9nvsPPr8LTwgyMUwHq1K6zf4nMS8LnCmplp30wxajx
         D+J83OCuHyWEnlymumfUWM/bF1EIBloEYkx4iBntTJJM/bZJN047o659cAzpCRFNJI8t
         kjEuDSHmiGFNWhHBmgEfXLtg+7sLNxrk975vvPHuYslLO//PpwLTvFsV9KzhwaQkI+MB
         Zvnw==
X-Forwarded-Encrypted: i=1; AL+hErGu+oTTa2jRknmepTefnKCAmoVf0IH5Xu2MMYhs840sJn+sOdFEkWOq94xVEeBYEN/TN0SlHfNiiK5NxnCwX1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iYcK+miTQ1NFGpAYm7RIhlmL3jB7SiXy1loIr99SHEhiqOQMt
	Rqf/WEvhn9lJ9C45WwJOgwlg9oBg64rTLzk8Oz1fsNPo7NVkCS957Kuy
X-Gm-Gg: AZFdTZfKQIzwmvmOgE9JO891zj/gXE2JETjjJfy4nexALQtE8Go0x4ccoJ3JiuuDyJf
	WLD28QdUkIHRhXGpVQjA3IsC5EJ2XUVwHyQIBfTXb4gUuuM07RR4shcTY3ePQXj5VByuTd+xE8W
	MsxlEGB2RdfJQENQolr8pjWdhw5LlDYlVOtDU41H4a07aZcOfYbJIpUI0Lkguejm0zggU6vsHN0
	+NivFaSzBtkFVJ+uez+eANWQ7qsWKsk87/NDCuAt2Uj86QImR4bVmRYRoGb1VjO0bCBCVeBgeIk
	nhMCu1gknIXcpf/mV2ST4uJ5moadJinaYBdhWMQPQM4UR+m+Qq33eO5FRRaLTAMwZEjIH2Yw/lI
	lPvS0lq/83tVNN/N9e7zMWGG5K7CmXdFsNngVD94UTbxcughI7rkuKtB8KXpDOyfbtGCPhgfpYR
	7R6Y/xIar+VdoWGDGGeFVACz4j+3e/WmeJJhhtx8wGY8NUWixMb1Fto8MgN9rQlYE9GD5ZO8cD0
	OjzOTUiYSSqTUAnmoKPGUfyAGlDrHjYYKb6hew5iWjzah1Kflkj0Xh7ovM/6rVtxt/uF28xW/Mu
	k4N+rkXF58sPXXVf0UMcpeyPzlChmWtgSoOQ3Fk/B4+sORKypFFQsx/hTCxXn9lHeCnE5wlyncX
	Ko2NN9DQ=
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28195422eec.41.1796141987275;
        Tue, 01 Dec 2026 08:19:47 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:46 -0800 (PST)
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
Subject: [PATCH 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Wed,  2 Dec 2026 00:18:08 +0800
Message-ID: <20261201161815.1637481-11-kunwu.chan@gmail.com>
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

Only diagnose a writer stall when both ver and wgps are unchanged.
Use the samples reported in the console statistics.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fa..3b01c2e5bb5a 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3319,6 +3319,7 @@ rcu_torture_stats_print(void)
 	unsigned long version;
 	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long writer_gp_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3434,7 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3457,8 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
 }
 
 /*
-- 
2.43.0

