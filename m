Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276468;
	b=gYKejbcGxGzHRlUsDHll2xjWVAcIh/ObrZ81qE4xyH7vfUXpDUWP5CWvAMJwZWDYeB7s
	 H31xm0CkLaCTYDDznPVIaeUpLMyJCPV+RvU8oWV/Z0eiE/mHmQY8sQnle57DSsqokUWOK
	 +4d8SjirVKHHIlGkt1LbPZ6ZEPbS8sFVFnaq3kGL05f5HWarI5KVgGYZWIlAkZbv3KsEP
	 7C0wHEjOW1BL73FGJmIVZrj31YaHXxKph0kop4fubvjG8gikmonwE2gQY45wIjLse68UO
	 Z/s+cyylYCrUAloecoGraJDswhzZSKQnbeNMAmAGUwYHP5GSeWIQXfJcE9DV3+0drnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
	b=sSzqJO6eqhxhsWtcXyfTxc3vKwO2eF4ZdayuYLg0IGJMtyGukcfSs3p7Y5KJiqFRSVkq
	 RE4w8kiA3rIxdaPc9k2eoPnb7I5pmqwX94Mnn0GuH6OUzLu7pSciyfMTBjWE5L3Ca/6wM
	 13XUh2KDbePApYCxUrKTSS19IAC7yHnQ+frRlL4nL/hpZGlnuEp6GjsyqWm+Ro12xAH5G
	 c/ied8dxRh1F2UytR+/rEdJ9gGOByt+ziVeroBB1qkeJ+OaAaLXcX6gB78E6pUdP0iq7F
	 6DFpyp2eP1wxjMox3lPxIu2ww64lZuE3G4EYytzTj1nkPH/VYJh0CgJgnA1Y4VQ+s6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2050C606A32D
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2050C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f776e574d7so35051915ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276467; x=1798881267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=FlpqnTfcyp0gdHd39Gw20wzL6lWn7Ia02LT7DWvnrQdLmQy7qO46GUZ4QeCoYYsmkS
         HZd1zktsL11LfO6+Q9HaPmCFLxPK8Q/hZpUyHcmOagwu+pcq9wc60RVInZj7YSpgLdk7
         f6LP8L8/oAgtiefne3VbER9lgCZXZNWqEINzcfnU+sots3WUp7krIH3AbPca1gkugecd
         QeVWZpPoBhqOk7mh8/1QnVLhKyB3KTQR3/RSv3obNi5k+8TOLVijTMlcI/OL/sf6Wjhh
         RgCw8iDv/TJ097h2fs1hUGFnlb80cEcPYp5VHuWGLYu6AQNruXW6VW/FPEb6nnrlc16l
         KxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276467; x=1798881267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=rvm5KEq6QiiRE6Eg3rrntAH+nROC+GneKid14hKYY9fHaAEpdgG36qTsc7Tg3qTgy9
         Eb31/2tIZhz7CON5tIVPW+ksCY0+edUJGYPkzrPHiI0L2VQR04UEELjaWw9XqqPdHAwO
         K62G+TCklpCulAoFV5PPZ5gMKYfsGNtNnywJWkUXM7ilyLgpPlAycqU8/Vq4e4+GfkHo
         wclADpT9ldT8Nl4eZZavgNo7lP5dTNPWUH3JiQ7fyHAg1MDfSABf1b6bPMuP9ZJNYV+x
         Sq36M7gS2y8/R+di5t2F3vvuXfwic9CHsv8b0sdS+BI+wP0gTphf+aoR4PW9FQKnN+nt
         vzjQ==
X-Forwarded-Encrypted: i=1; AL+hErF+gOEtYs/4x4VKL9HOvs3gKw9vUClJ5oOc9PEFJDxmu2gaWnvK3C6FmokD+ynKJMj1TFtH5a+voU0rXRxWGUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw9apL1NYu9VTrBP6amwAnxThE+rTTopiw2O1fH9nBJqohSr18
	RQeOXB+4SV1Ik1F+rKP1zfxLmORcKonxsGj7iabOtiWgBradqeVIoAYE
X-Gm-Gg: AZFdTZeGth/9USBxiHhJTHMhW5dXbJ6OYoUB+HVRINuCeX/1RrKJOzBsDmUjPJn99Ja
	fhnDB2FbXATD8OqBqQnSsjij+W+s3syFGs2IX+6zTMuT2CQsqSfvmEJ7bWR8OfbqdHwsegtBQFW
	duGzsdtfOEWMxBrqiuXJ+vtvNZY/M/+KF8BGynnuWl27Do3C/wnGC6++eKlnw4zhsCKN0p2tWJg
	nRiH1tm4PoxQNPoUe7Dl8Xyyc1sCfHq+9nINShPB/yyVrW88nQrMuGQ01qnWTiTSa2WNyASiYMC
	nWoBBC1+ubaEBobuAQCGcwDpFaXqhOFyvECQvu4LmoEzCkEdjBJOOgRcAuKZemO6RGJMNlHt1mL
	dW0GjJJCN8ZjzIwBv62ZFT4w8BWFp/lF/4CU5rmjC6OYFlU8qSiSRJjOFaAAJ2twZYYuyR8qztj
	rHeSYEt++B01Pi4bAtkAYTP5ZiqXi0uAK/sOZ/wWvEf1A8jNSDnZcM3OoNZ4r01sWcRj4ANilN2
	ebDTuTE4W9SUaoT8FLaRotbVmkRdGDfL4TbxVcv34t7Oj0T9tDsOeZsTi4/NsndaPONEXz1plJ8
	Ju1B235yRFOcqBl+eIymFiK5KQNB32V3E2HPqG5SHZTea1AxCla8Fz/vLZ/+928dqK89ONGf/MM
	schaPdpE/T2B3n/8QSpSk2ohnqTVCuvnPoOYg5pB55PpDTS63liMFkX8kv5ljzicfMA==
X-Received: by 2002:a17:903:230f:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f77210e902mr128553075ad.18.1798276467391;
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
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
Subject: [PATCH v3 02/17] srcu: Let GP completion take a size-state snapshot
Date: Sat, 26 Dec 2026 17:13:40 +0800
Message-ID: <20261226091355.1070781-3-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc1635..16b1a6b677e13 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0
