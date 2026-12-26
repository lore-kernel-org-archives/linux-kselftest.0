Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278513;
	b=zOIOF3unth0PcLr+aHOxg5oI5LzxoiVn7VNkHIqBYF/UONcsTJYQH4UzVKojpePpc3v+
	 7kEymsGGjSHYYQj6TRdd6EhdZ3AvqPdg0Q9DSyJekkfCyRN8xDzDxqsZe7+52ZNl3TrQV
	 F4e3mwnZU821nVRweXoMQ9IrsdNH79EA46EIlRCi8Se7qbLx3swz5AdxVlkJZOsbhxVox
	 1dVsr3+UV/4kQXN/Y3j4I0MNFh3AosGbheto2XoEfGKuROXRhEiOjwszhpwfCh7PkHNov
	 XLZ22PMMsLu7pYBJMgmpqE+fUzxrbo3mTuicIpEoh+Gj9NpfQk6oI2DT3jAIj2G1tdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
	b=vwtBH3G8LyH4wAptHZA4P/MKPQj4QN8RL5kuFbzaEmUugg2MTNAqajWZBWKd93kNsYfH
	 ffL+0WQG/9+5XBNqvznO9oCQpRenQXXZGb/Lqm82OYAJDejdXJ41WRfcx+0N9QRRkJpBc
	 lD9BkcOHVWCDmJEi6k/vRIxUtlA9KgGCT8+kHoxK/jn1NWbKh4Ojooz2cWvvKDJ89Z07/
	 bLup096856jAZo0uGRVOCZQSXbl5nc7I68aa7KJx/4iUdC1xRoLfWuAQd0RMDF3Nlr5Lz
	 zUhHSgCwwJe5pFE2/V4NEVmN5NYLP9xqzVWehUXdycYmWbCnkrcPxvnR29lK84oH/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFF8606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f720af013eso25496075ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278512; x=1798883312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=nIC01O7LhRfReEEADM8EMgO+U/CQlmIRZWD3XuaXw0qB64SFXaP4qIkxfSEuY6WerP
         S6JZxG2vaxCB9rwc2O5Pjegua0mrs+1H4E0xV+oJ+cfKI2/rKyrYr9MwXK7ugaDx1L3F
         5U9UJeravU0alHKnloLLv1BDFQBeUb1M7Am7HXZCiUnC6QTn3YVEtG52xPlHkbNS9ZOT
         UGX+4F/HQPZGyM9l0vEUATIpzi9CcjWobk1yes/j+O+g0FZGjiXT1ETysWglhLe0StZb
         zXquBO7TTfn60kxBAlF6LN3UVwj1efwXhcskNdQfCYWIGY05T7zlUOugQ8msO/Oxtx0D
         aspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278512; x=1798883312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=rZoVmCuBvMZH0DpqX3lnXk/imxAofsKzy2x61fZkdmLT6XRZ8yk1oSkphwjJkKCokW
         h5D7fTiYJrX4Qf4oPs06wFr4BOCjAYW1VIZ22/QQ+90aarlptqwN1usSKV87mtXDxpHA
         b/ur1/OKzRPy4Vi3oWQ3QAp83dOyqhUpWrXB7QWchT1wnxO6op8Ue7j5FgeyEgBW/Imb
         Cb5ebFpTyJuidgeNHL6e40q4ur9hnpGxojDMq9xD9Zon58XVqmGryRHc1toXuwBPynB/
         LIyGwzfAWWs4wVfkIXY1wTqAoR1YCsEGAbVKYdi9QP5rlmDdFdWs0KsE+uErRGUnxAli
         5JIg==
X-Forwarded-Encrypted: i=1; AL+hErFfCxMLgiZ/X64myqfdAEGcSBWEKqGqEmCjrvtgA/3X81cIATWJdhc7gzRRhoCHKdzvB2DdOP12qU7f5HtnDQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQhRFBvG1gdELuLXyTyoTSe0fXO05cOB0VRBJs8qUDJIPMOnHg
	JBzhKwd+yBeNC3sg0FpNCahQwJQBuT1DKtxtb6HScLaQjE4K+VQTqEhE
X-Gm-Gg: AZFdTZf0vMY+wg5PcGjghf4j2Rh5uHbg+X2yExoeBg0bC2JRpHdZgi4nm7+uOSURXF1
	vUiwWL6DjVakskZuHxBKkOI9fcwsmsIg2UCAm01R+NLlv2xgBcjTbGzsGECX95fDOTJyQIcB3Im
	4oWnch0y71yPY8d/w814C2GhvdGjLgE6lsiK8rJtDIgpYgOc3ithR9qwzr5fGi7yzGhncFTELAB
	Ky4eB5adxTq9Ljomkr0a9gBgiIkotVMjYGBi1a54Wu8jGVlEHCIX3g65BPUZvcRui8LwfagfQBQ
	hw8qr/hsMxTJ0nsJSff1vnp7wqltKfK8LdXhPHdMspw1WAkVNi1hUVIL2sgunilZ1qQCOGLzZ+Q
	1SpcxseO8iqaiuOc/6DyVPGmocBekEfl5ypepokxt6KeBRY8o5F814uLecBo6TNRUkH2b9db13D
	ggyf8TntD1ciKOH1SSfy4gmywT6rLf2l1/0gMm29QKNOC2m5QPKs2f24q2vWleiQ9/8uWytyUwv
	brkFaLAhWyR5NnKu3lCnXfjGgA/UX58CwWYAYPg0wguED2H7Bd7QoWFpAk73lk52guKPlZL9Fw1
	uF2GlEAiGOi2TRVde4MK56piHTL7iyBjAhWf7r67nNEatqf8Npkaf8ItGmcrP9wEun+Ag5zPKBi
	lBPzbVCv/jWmW82rvCdqRMia8gUT62L4eOFuCjiRXGCMJc5OQq789rMxO6RFI4tbx
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr102918395ad.17.1798278512275;
        Sat, 26 Dec 2026 01:48:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:31 -0800 (PST)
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
Subject: [PATCH v3 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Sat, 26 Dec 2026 17:47:52 +0800
Message-ID: <20261226094805.1081268-2-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index b3e479fd511b6..7421ec22cdf87 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1741,6 +1741,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 	unsigned long cookie, delay, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1748,9 +1749,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0
