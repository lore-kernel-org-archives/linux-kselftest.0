Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141996;
	b=3Rn/iAm35dMGJwUWQ7VSUlJwUvco8vCvH7eyw3qsWt9JcRqYQ/+S9sN/PHgcnPuXFYzS
	 nvQQV7oXjTjyfXSG7XNsae4S1Am0lQFdND0mK4GuBkJq1O27+x239qFcZ7XrdlMXBAW3H
	 XDWo4OY+Im9Ct6Sg6OpaEQU4GIPLwd3sZfQUw5JR0FfwT4n1Ip8U/hJdhP2xvGJBttBTh
	 KLOOyiUUv80Ei3zhqFjiZW77NS/P5Bef0nRjsKR+MzqMkEU+NiNQXcmeZG2hFu32mX7EE
	 BcsSJifq2gwZfYShcn8xQqYrKpmS+SGcSqGiy6SNn+BJJqovdYUb7GiIuZPzX/XZgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
	b=1kreyusWT3aObbGIlcIuErv5ApJil5VuYL24RLShArfvea0l0QKNNMOvxC7H7O4bdsQD
	 po9A4orJHv8X6iQe1L1HH/5IKOzF4mT/5UwuWruYiMauw1j9fF9tJ0DiLxuBum4hkUu+k
	 8f8PsVm15MwIlKOtN3Pc3eTgwxGku2yP8u5V0mhjQIgQ8CsT1lA0gYQ+Qp2m23vlh6XAM
	 0Uj7RvNy6tmvGqXlxmoo+bUQcZ4hNXjdsMyJQMOIQvzZ7fjCG82j/DH5AwBFGcPoczR6Y
	 YE5Nykw+eDX/vFRXfavjSbw8rUnnSO+mdYvvqvxjp5g6sC2abqyseKIpMBpyUO2I5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9933606E601
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9933606E601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so783275eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141995; x=1796746795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=Vs9THy4CV0bag9OYNjIVaG3f0r3KM7J8zR8DNZ6Iz4N0UsaI1aOgs0Jqmr6BEcsvRC
         Frk/iGM8m7oHCVpE1mopnzXoWvdUFNkq4pDvwLsgHIjtV/FsH75FW7JovNPPnsMN/Uhi
         ZxxS/73XT2nPJYS1nti5uernfAMHrs09ghGOYIg3UsXswkWYgYPpxAwjQLZTdd70zhVc
         pWMxOZ/6eyZ0kQj9egwowSdAVRrm6K1m76UU+4jq2/5GZNC/mgZ/Bl51qC03dWo57vZx
         LosoGEpMhylhn6c8MyZXn8ujtVA+bl5iARfP9mPK4NhaY7L1i8/QZ4PyI6skN8zAzF41
         K+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141995; x=1796746795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=X7X7p9+KGQatK4JDVSQS+NaO5mIr+4k1/pw0ncYqrhXNA2xvez6jKxh8WculimqGU6
         3UOeNp4Qe+7O4gMIrhkN/5YS80SLEBmwmRcRcJ+WeLi/F8ikufTJHnh0Sl/XTMdqj0NG
         QGcclPdsczs2Mr3hfKIBVEMtGv9O28w93tzCvhj1qp+lg3r56Abh5gEm5QRDPLYIlmqu
         2SOvST2xZvUomBKJij6HHpddS8uzHux/bNX0GGT4Nhugizdwxl1WdyiPdZTBKvBWAI9J
         xX3UvCyT+iwQScLThHiRfxYcLUbT6dDDP+a41m/YACH3HhwNeFjmHcyOeUZ46qN8KUQG
         90FQ==
X-Forwarded-Encrypted: i=1; AL+hErH9TIPMdd6HSHIohD0o3ZBCXBaq87lhF5wknaI7+CtqVSlhCegF1nhT/HhPjZq1eATy9OHRlsdB5I9OFFPrCmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lw6RH/1YBaxRgAj6y+UHiiNJfiRqrYsj4Cv1DmREAZDUTFS6o
	uV4Vb8uxWJ8LHkBCa7FBGPtL5cM+lPwjKE7CjMllAp6xBixP+Sito52H
X-Gm-Gg: AZFdTZc/jsSBVZWyUhJat2nfmCs0q0EdWmh3MOElMeu2rSsyQVs6jjCvZjoNq6A65zI
	GXSsEEJPVg5yTUH+kZtxA7VhWyuqqStDHXNTeeR+42fcM34jTr6CCSpLKKqO1d050v0FS5WU7kS
	EdGSA6U0GyMgX3Ep3q2SXVio/IgxOkUENsPoymMYVnyGPgoViYLskdAEWdSz/zNoomZo/9T9bM3
	/8ujGkR7LPw5lCCDXPDAGTC4Ns9EEUMPkJbVWrtbP/SgtAkt6pa0vzG4jBE1zNlfSkrCd2O6mIb
	faWdQxrvrPQCe+GBRy9PHOQhvTe89+509x8NEiyqaywRiNn6pkwcdNGzjNTEpkvD/zs0eLWd1S1
	GOHupaSmuoCBDaxGWipBV+5REKVnF6icD4R1NFflfmsnUpSFfFo7VbEUCPZOdHlcEyuvBYemRTG
	gPcpU3kz2trR6gA1sbzjz6AT6gvCXRgJDe7H6gpQPbv/j7o51P4zHFC9D6Pwjnz17XHUirhz5bl
	QvN2ttc/tesB/f1ZYTA/dVA4ec2ZIxhdsuEhwZ9j/QS8WWofv5zyWOXfMy8G9Mm+NOmn4CJ9/V8
	iNQ40izMcwBk3M43vZGvE37h8ibZYnokvumGTleRcHO31IS2MoHs0SDFVMTocYROhWTjpCRt+Gc
	sRlogaIk=
X-Received: by 2002:a05:7301:460f:b0:386:c850:1f25 with SMTP id 5a478bee46e88-386c8502211mr25178231eec.21.1796141994293;
        Tue, 01 Dec 2026 08:19:54 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:53 -0800 (PST)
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
Subject: [PATCH 11/17] rcutorture: Add consecutive expedited waits per writer iteration
Date: Wed,  2 Dec 2026 00:18:09 +0800
Message-ID: <20261201161815.1637481-12-kunwu.chan@gmail.com>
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

The writer normally delays and publishes a new object between
expedited waits. Allow multiple waits per iteration, defaulting to
one. Advance the retired-object pipeline after every wait.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 kernel/rcu/rcutorture.c                         | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c75..b30a473a35a6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,11 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Number of consecutive synchronous expedited waits
+			per writer iteration.  Defaults to one; values below
+			one also perform one update.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 3b01c2e5bb5a..8905abe8725e 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
+					cond_resched();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 		 "nocbs_nthreads=%d nocbs_toggle=%d "
 		 "test_nmis=%d nmi_calls=%d "
 		 "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
-		 torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
-		 stat_interval, verbose, test_no_idle_hz, shuffle_interval,
+		 torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
+		 gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
 		 stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
 		 test_boost, cur_ops->can_boost,
 		 test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
-- 
2.43.0

