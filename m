Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141982;
	b=JXJxWACYSlRneN97pDXSW5v3CzOGh+/bUy/GnroOuiFzTbOpA4eWgrz0p9dhR5QTL6KW
	 O+XQT7B5WP85/e6ZUN/kByR0p+J8yrlVNgKXzlvjlaCKBJUmcFpgLcy3JrkLg2MI32FaL
	 CGWF6TqJD776jUh/+C50KPETDrYatUA5CnXUQx7KecrNdUIjuoE5+uH5ntmT4nrx5lBlG
	 FPR88mS0tBhT5ldT+bbTHegBtsdsaAONLEmhMN0r3W2cjjQhdieRV3JhtbIMdLQox0ulv
	 NLJZ0K8cqY58aNylfb58mGt+BbQjlG5EMXVixRCvpJAnj6Z0kt5CKUPHnlhlvU8wO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
	b=0V5w/8pUW2BDEblb/onB8A6wmHkPHAnVwcDbsXHeEyPXnTbAD6gIjE7tlJElftuVHW6L
	 vcr/eH/CS9LxHCGIOVAG43wnHPWhZK/GZdjRjaOnzqlFKrRTwybEFznIIFqTk8vMGk9b2
	 E4Y1a18+mHMujyGmyAlFLT/xxtiGH9Ez3URE6FIOXRtG7z3cUseohbdla9+0sPiw24qy0
	 QlhqVkobhEmdd9f3vzpdyhCYR18hBGXyjtMKUMCuXbMoKt/gsy0/k8Abv4Wl2HHVD7rG4
	 xb52Dw32cUWdCVYSgZbH3bu72t8yZFmCBk31Kp4yh8VrPhxz5RsVD2/PerUUJwL2NUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8609B60A2620
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8609B60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so19551884c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141981; x=1796746781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=WXvd6jInspXrzi88New5qvVX2yAwiIt5OCj4icsTune7kp1NwFyib96kl2G1Z35dww
         2Dj42WYZnkDinSHTm4QxFo4AsQXX8+ePC7yNnUuxPanXX2rz33a+yCjMWKEEgLGqwEOc
         /L/vJKF68gHdiJttXCbj103pUFwSkGnv9W+xoEPW/0DM+KrcCFTDPrQRPpBP4ijSGr1A
         BgcAaAHPSv2BFR0UY89wioMybupu/SARRcnghIz13MtcO3asUbFWo0YDCZXZpfdPsdsL
         yJKR79MW8QgGDdb5T1AYmuX0CSdBxXYBrmCqlGAyfaNK0kz4akdAKGwFHdSCdddnkir5
         4eTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141981; x=1796746781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=MrUzCQ4b6l7fZbaXEIgdWq2uWiguB+EKQnv8N2CImEZLIMwxklAUuyZhBRpWka4zGQ
         W2hkP3VYxq4c6Zz/U3+R6GhkPWwryj71HEzn/FNz1p1bRVoyEVDGixvQKswgsSvMmd2y
         SIwYcorFwZRfGt29QLgdc7ETitavbZa6r3caD5CtdM2IgEBclcc3rh7Gwo6fR86bfY0y
         MbUdjYtxGaRClwQRGaHlG8T8DaKIHqE2IQYFN874ZouRKvPv9On1OB4aRqObq3id5u1K
         GR4COpYdoG52eCirte//RQzo1oDZTm5e5PrW51etZ9rHp2uqu2zbV4XYGfaKDMhFE6V0
         ECTQ==
X-Forwarded-Encrypted: i=1; AL+hErFgCb5Bq3dFA+5nnRe3FrxOU1o8ZEaslht5L0bHQJWiEzXT3J0R2A8eozZLE0iuyYR1JktL2Fs6+ac3UK3pwaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y4d/wpU4wfvtEvuOOJ9w02mXTpG9ZMf9Qu6KQ31depld8KbOI
	qxUb7GFSZQAdoMrE5aBWcxYRBEAgLhcBcCJd3Jn1mBDMlD1hqMfHBAiA
X-Gm-Gg: AZFdTZelK4iJJPJYhwshalkpZVod4uqVRFYO7Q/P/Tq07YuZo66TZ1IBucHtRSQfjtN
	KWXEXs6iQXToqAM/4RUN+OCRKg0HQHmJzcnlGnPB5d5kTc3DkBXM/9SLTK/uZJGUQOxOTno8LB3
	0IBgYnXkmfRKfm3foPSX/kGohJiZ7v7vX41JSvNnsIReYGsfbdZniZAbYp2c1FsXFH6jIl6/BXo
	ZEfkWEAuS4UN2MQG3lKr500n/T6u+PqQexklv+BgZxWd1k6zZfrX7jdRgFFyHZymKz3eDu2UWOp
	IKo3xY5DdhTliQijgI3SDumcHxG4c/rDPe7h69oktZc5haoRUfv9xevgLGnoPQP0lWQcp5ncB6z
	lax6uN6fsqOwjBjfvPp0qHge54Uz50aAaGac5AkLwHw6sY5wJJcU+a++z0zkvYP4lDlp3wcsiEG
	5NCbwz0L1qd6IkwNZ/qKWeEDnX19PP6bWur81g8pu83Nmd5LT6kVOQHTKot7BWXmvFW4dBWAphE
	x+JL6nGhhYfTp4msxDANvszATElu+ZUmeUDMM2ugFxP2yoK5Gbz4ntudzt52GhDN0CHSwpxOW1O
	zy/+qrX2Zu96dJf0Awmc2SS6fDjZPhGyrXYSUl7BVHjUC1C91x8fwvSX2KZsv3TupPhJUGP5loJ
	+ZcQbHkY=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr25852926eec.21.1796141980243;
        Tue, 01 Dec 2026 08:19:40 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:39 -0800 (PST)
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
Subject: [PATCH 09/17] rcutorture: Report completed synchronous writer waits
Date: Wed,  2 Dec 2026 00:18:07 +0800
Message-ID: <20261201161815.1637481-10-kunwu.chan@gmail.com>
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

Count completed do_rtws_sync() operations and report them as wgps
alongside the version.

Read both counters after reading the current object pointer, just
before printing. Otherwise statistics can pair counters sampled
before the per-CPU scan with an object published during the scan.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed7064..8b53a68865fa 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -204,6 +204,8 @@ struct rcu_torture {
 static LIST_HEAD(rcu_torture_freelist);
 static struct rcu_torture __rcu *rcu_torture_current;
 static unsigned long rcu_torture_current_version;
+/* Completed writer wait operations. */
+static unsigned long rcu_torture_writer_gp_completed;
 static struct rcu_torture rcu_tortures[10 * RCU_TORTURE_PIPE_LEN];
 static DEFINE_SPINLOCK(rcu_torture_lock);
 static DEFINE_PER_CPU(long [RCU_TORTURE_PIPE_LEN + 1], rcu_torture_count);
@@ -1808,6 +1810,7 @@ static void do_rtws_sync(struct torture_random_state *trsp, void (*sync)(void))
 		  __func__, sync, cpumask_pr_args(cpu_online_mask));
 	if (dopoll || dopoll_full)
 		cpus_read_unlock();
+	WRITE_ONCE(rcu_torture_writer_gp_completed, rcu_torture_writer_gp_completed + 1);
 }
 
 /*
@@ -3313,6 +3316,8 @@ rcu_torture_stats_print(void)
 	unsigned long nmigrates = 0;
 	unsigned long nups = 0;
 	struct rcu_torture *rtcp;
+	unsigned long version;
+	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
@@ -3343,10 +3348,12 @@ rcu_torture_stats_print(void)
 	} // Same for "j", for the readers in NMI.
 
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+	version = READ_ONCE(rcu_torture_current_version);
+	writer_gp = READ_ONCE(rcu_torture_writer_gp_completed);
+	pr_alert("%s%s rtc: %p %s: %lu wgps: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
 		 torture_type, TORTURE_FLAG, rtcp,
 		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		 rcu_torture_current_version,
+		 version, writer_gp,
 		 list_empty(&rcu_torture_freelist),
 		 atomic_read(&n_rcu_torture_alloc),
 		 atomic_read(&n_rcu_torture_alloc_fail),
@@ -5200,6 +5207,7 @@ rcu_torture_init(void)
 
 	rcu_torture_current = NULL;
 	rcu_torture_current_version = 0;
+	rcu_torture_writer_gp_completed = 0;
 	atomic_set(&n_rcu_torture_alloc, 0);
 	atomic_set(&n_rcu_torture_alloc_fail, 0);
 	atomic_set(&n_rcu_torture_free, 0);
-- 
2.43.0

