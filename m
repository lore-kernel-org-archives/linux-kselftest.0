Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276461;
	b=tibZGG5cRjN1ZDlSfU6POPS8zknCMcymv5O+p0Hu87UFaJ0MR0AOK/cnzzeGrvV9kZjH
	 ujdReIMBHw+1f/WBp/oI9ezbTBfnSCzoUnhCDk01Ic96CHVShSK0G5QfMKX5OhfTmRn2k
	 ngR7FCjo6N4DJmJZ+gwGtFcTyRw1iLQXTAvCEWTcSRcAapArwDSY1N+rTknn7Z9iixgVk
	 yaiueC3zvPhHVaY0p5NSx9mTdbu6xWoii+7aWXauC9UM4yzlctUjKY2IweQnftHwaOw8/
	 yUFPnWCFdmwLNUsmpHx8XKQDnR8weSSUSwT3PZNa/QikG/T+gLZK3hhP+OIZ2bvi/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
	b=ocSzlWT+YvzY3H1f38pd5qVT8JFzLJPnmWr78WCWC00D9oVvMLsHjb6EcPcwR9jyztjF
	 9woWCP3kNxX8yzyVVnn6e/3ADHdGXExzI0EiVZPyjLkbSnXtwdZ2ZT5nCBXJYXZJGCe1U
	 zvw8XXmqxX1q8hunEQgfQyFASGaeR8HdFv/Ez+mwTdMU14SSxFWaNHJUH0pVqJg1a+0Lu
	 +T8VDjg5T5ulsi+Ipvmh0ts7dG7/vuthJOxAB3rq77YwXnYN/gTBPWsltEcDELTQL+fFf
	 XKcURmywS+f6qFw7cKkGPtsvK9Brm49hdLN2zlyXcl1VT5GFZzoZXf5FMXakdOKDlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E647606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E647606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso27728355ad.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276461; x=1798881261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=QH59Co6WXnS9uEDTSjqnHomhGEy9akUns4rNP0oFLtJsBZunABA9TE8iggbMzJbWQc
         TqtVucbLMbmfXyb/a7ECDT7g4kMfUlwR6h/Qckdg67H6AKYgrycTUnaFV1SE+sKu9/8J
         wkn1CDuX50LJPz8YRCT9tx1SatzSI/YhVmXnuRzcIzVxJNDvs1eLKt2b2N6JLVMW2UBf
         DxiuDs33rK/dc791+uTpgQ8NarBXQIfLua1YmsH6mvmk3Y9EjXG1dgziQf0H9SS9uLas
         o+XH7FZDcF38NK39BlAp0oUxLMzX+ICNM6Vy/+673befc/veL9K0JpB8Wb9Ju1zJDsdI
         rItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276461; x=1798881261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=hZ4msRXYtMBkNFkwmqExRJLzFW47TRMyeI5/Xa2k6C73ungcSaj3G6za3qDPPKfvQz
         FzSxivYWutldu6+A28alnHLCAVUP4TY0BkIY4yVBdum8qzpJjAFHkbVVozVFuPLz9+cO
         QKl9CEzwmz3jmNNP/O8uCkNMkAi8VquxRLXoH9dofKU1VrjlE2CItebeYyTY4YsN0buR
         qbSyAbSgwSp3b2hrNHAwagTFGYn7LAG92WTcIgB8N1a3mvLBwwG0Kj8wkyKufE74v3is
         BxQkhby5bENb2RFrZqQAqOCTAUvCy2MuCaCLILsJhF0hedZ+BnRZCLf/nVSApase+Fz0
         HIfA==
X-Forwarded-Encrypted: i=1; AL+hErGaJi6gD6fQGnaeYJXX+tRwM0zmWUdJk4RVl0gUoo+9SPQUnDv6y6dYSbb+HAV4NjrxZHKA/Z20NwVACcenk/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJxh995jJP9DToRO6Q97iaU7oVZhkXTs7GmJdNnd7HvJe9iRQ8
	TaMS5EThrq5DvfhfBepc61kFPkV/kpAy6X/40pYdjYteOjqpY8SohFGu
X-Gm-Gg: AZFdTZeUxyYTCcR3tf4IouSlZLHs5lFi3dm+gFRyNNOh95jPgsJMov9DpNaN6rsorjd
	ViHfd+d4aa9bH5xSjQtNDKVczoXu78w0P6N+jdClt0cPWSmbpHKpB+spdW0te5GoxExDbH0XZ3V
	Q35LQQTCimRc/wxCX3wwvEEdC4QIP5XTUc1SZL56h2dOaISEB2TLiUJ9WVHQZebml0WqSBqG8xl
	bMp52IklyB3M2QkP4Q7kS7HBwHO2aeJXX6dDvK2UqI6j21RTaU36xxpCuCKiYs1TtZb33NupaUQ
	ZB4kcMaXQYKMmgLFxitD1CqRpTPSMKKRR+xuy9+FOCmJNPyZcljIX7Oc8zIka2IERN/ouVWLqyX
	J3wcIWQy26Pdkuq++e0W1/9m/T7qAUerZFydBh+iqyWY0EpOydznDMXZvLMrHX7qRhjwWCzLtF4
	sqERGcLDYwcAc5Pybpyg6uYNI2MUh1iB0sgyjnbTMy1zk600SFAkj09Br0E/87PEUBOMeohNODe
	68QCJc8TJszQD0bXOx+kPLPBW9ABphh67lKP/rv+N0Le720fZWFmqvY9hw77655OrBRxrcMEMUm
	3LVTp5m6ugBCmFySXN9Zx9Z1UPyadUpMW3uA0Xh+SCzvX3PX2OJrtc4K2gmjVJeZdrOoYshYUft
	0WvRdRfipiyfrKbM9LGdLHdG5seV318ra5Vjc9Ihi6VP5flz9yVT0Cx8BtPc5EDmA5A==
X-Received: by 2002:a17:903:284:b0:2f7:2f20:790a with SMTP id d9443c01a7336-2f7722fe7d9mr128114725ad.32.1798276460718;
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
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
Subject: [PATCH v3 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Sat, 26 Dec 2026 17:13:39 +0800
Message-ID: <20261226091355.1070781-2-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0
