Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141926;
	b=wpA/aGjceEubB5bnPaa1iuadYZBWM3ch+6JVr6x68zerrckBHYotiz+t1fyhqZyTcPfE
	 JtcyMkqH16ENa624tJ2MPmkSFGDCNbSuChfb+5iyNndC+rJBN4ZbMI76RpERAka7zl3r2
	 5UFW9z383yBNEy3vxIPP8+vERjw8ZrGeCsKXIzeyfLUgTsWSqMOeaQTe5ja3wyfV2deFv
	 jXS+WuKRdIRgM7S5mtT9t2sStP+jW1DQ/WhsPI9LEj/r9ngxSB9b6u4av+2ivhEHgWVYO
	 Inh6rCsUU7cqoIZnSQXKIS7fN3OtN38hOCXUXVISNSue506tHmsa+8XicKls8Ta1qOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
	b=5JEx40WkRvAnrizOfCsSv5KTEaPmNye1jcz5XToUS2Yr0Xtevl+PqOoT33z/bQdx7nRL
	 MMlwglvj3h7VvrHj9tC3tfcXjvUblExNcBnfJT8M2HDZclpuBcRH663IK8vKU6Ml+T4u7
	 8ytdvUBPWIVyTxVObCN2dJie99MWthG/MFT+4hwTWict/NxCJVUmyaWuwuRSgP2cf7ZWL
	 wK42ct02zBbpISOA/NLf/8kO0jO2gDQKrYS7Cbi1DT1tMZqOYI5naVNbOcQHY7krCmje7
	 O/+eWP0Hlmtf/0xDf6bPhkwXzcr7C9EDIFzH0iOd3usehoSzN4brEE3zH2RV+8cav0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B42606A325
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso16579993eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141925; x=1796746725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=VovyOyPC1vP9GvkJ9HB2EUYgTO+NhTxiJ4DZlPFTeU26Ov2gEaqFiexG0P0tqW19de
         EQlugdTIHhsYeFXrTmjQmAnfHkKaVN5GYBeqqBhtX+Gh6ad/mIhteVFKVbImFZ+EHk0J
         Ah3w0EhD95fy3QFYfFc+A5dZD8LkzvOW3PqnnZNE/WBcSgb6KxMo+1eAgcyyQt4Vh3Zy
         JUpnJRp0V6GxLxhGJwRZ/E9uF78uhoigoPsF+hMl8UNwMhye5JzUJTXkuJgUl5SBor/9
         ch+j5qZisSQIXIRUFdzubmfdY0axVAZolCujVIdr05spRozd6wELmos7jsYFzxCbUh9L
         tTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141925; x=1796746725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=z+dmEM8AJNSTmOr5q6CwespGDI7znfURN+kAP15noL+Ku1xloippGQo7Phio5xJTds
         iPUNSzsi8W3miUr76oV1vU232F6sLwVrLGkgGXKHuBDuVVrKdkT9ohL7YwHbC1vPHKmQ
         QJpOpb/KgfpF4R9JKkGSZKu1flj5IgRoOJTnBdZHpv0okDP6qW38E7/3Q+7MPav5q9Ko
         z//LQLjt8QbyLwyLW/cY+tNVE9vBds97mu2fmympsaJ4CAiyYNPVQmNc3Rm4+5u/WYZA
         wpRL2jkCj1rKzqknLwJTUUQDzn2r1Q/1NIUqM4P4tq7c84N9llAAXJfuH7FoDaYWPuH/
         MpJA==
X-Forwarded-Encrypted: i=1; AL+hErGdWMHrwe1qgF9LC/DNJ8hMN/6E8TCa2tNgKSCiYtNLuBxBltRe8ApA2xX1tAvCrXjvBsdnfSNLVohzczofF+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NBt3LIGLaKZHkE8ek7gkj0Y0iNTxpn54s9Q/hLA8EZVD6FaUC
	TC0b0dc7M905/phwFbL2noCrUW4wDxLNskHNx9UNW1Q4PzU9lTfCAwRi
X-Gm-Gg: AZFdTZeBuK6VlMyJHdiBu8h8hwZv3zMhNzsJ1efrOQ+ho7+nNYewVLs2gY2xCp1wABn
	WLiH9vAwqPfBbb/KlR+DB3ANxHrI2CwQhab29jrAch+H1R/5xUghH9BSBSOd0adnwJkv7j26+FW
	3zp70w5M6DDVKxWFHE1hCfj/4ENHxwWE69vHbUGNi3Vjb+sxuUylOP7BSmOQA+IF8Vd2uOf6YEC
	6DO4DGwyNg+wCY+ptYqvWsoDoVK61yHJQnAzikvdRtKPfFRYTuPcIWp+ubIh4G9xpnyC40ykWJD
	mwR/aZ7TvszgbGTgz3wZCIWaTH8OISFUot3vdSPTrLSKrDwFGqPJ45d3E/b8RB4F0C96wVhSWHt
	y5qttiMTt0Qs7jG8mGRBNJSCRuxjLA4dQf5YukvABX5Mc0bDIoSMccKvdjd1P34JRVXv5R6NmUT
	lWGY5+iR9g0BVIS+zARKvTsxj7VxGLFgdKm8xZSKAdd23B1n1Qjjy25jF5p+6BK67Dr2Ntequxo
	htxe/QL2BTGlHKXfZ6K7tPH2Tw+7w5PXh5ce9nGH7GwoXHrMkfR87E45kzOTRMW9y9l839W8cBK
	UT7d6561W+pbewGOq344P0dp0czPr2F/SgRLNTD2uC9s9iV3VhAYvfTfQKxznlJZhDuV1QUAHSq
	tyJa7qzM=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr37333796eec.22.1796141924591;
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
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
Subject: [PATCH 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Wed,  2 Dec 2026 00:17:59 +0800
Message-ID: <20261201161815.1637481-2-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e..1ab5a1cdc163 100644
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

