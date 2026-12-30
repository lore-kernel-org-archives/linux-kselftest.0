Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615993;
	b=460Pk3TQVuU0uWE42GV8byhyFRAru+UVLnMoekenwfverLl6jEHBbqTRprz2ZnPvbzeS
	 3zcif1oaK/0x6lBejEFj4yQkYnSQkkBMOeo4C++rRfEoSUuCWQfXoUT0ggAPYSMDZuP/e
	 XCpIyam27ZHDyC43bI/nh+AwDNsMghr6prxNMRqXtLzARVDqvYlbx7Y6DMtplLRjOe8cH
	 N3me7bDuqnxDyHpoOJ8CbE3MJhL4l/3oaTgTKWkRCVKPRJNRuRa4OwvvTPDqhFO7QxQ0B
	 38RmFBctZxztuWDtKTpXy5iAjkRYxf/qlyYaipp2AcF2qmDWoUsgdvncL4Ao+EcxJAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
	b=svfM6h6G3mCcpmOuYfd8MoXoO0rxkYcwceMUQ+h7WkBF4ZJIJPLtSlcNpl73U9vu8Ejz
	 JlVsGRv3fxOpAUiTyP8NjGCavNhZlADuNhr98oRHLina4ZpS77ZAO+JcZ0rADdT03zGHr
	 OXMgKwD/C4ft84kg2CxyyRT1CopbS7uNsHp74PX1VgbQyqdfmSRnrpHq4CUy6JN6A+GyT
	 lnALwfb0qV2NJfhRhk57+qRd9gbhaq6Ey6GYPunbHpV3cKx1z0lBCducTCdy0cAiNL9vn
	 zNZNRtABLF1thj+7rECG59GPxePoEnmsQEkvjw+Bqr5RQtfhzIPa1UjyfyprPJYe2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/mA1lhX";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29893606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 07:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29893606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/mA1lhX
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2da990424so727795b3a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 23:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615992; x=1799220792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
        b=D/mA1lhXIOyxyOYjAmd3/bEswzTR5uPf6ghhnyL+QyEVZqrOiTV4LiBOOVGrLM/5eV
         MiB5eA5lx60U2EREq0ctjRWgGUwWT/p8j/fk2QZ3Q54/IrjipXoB4kN5zWSPrxHGQCim
         p/9G3HyZB6aMpVpLKPUWboBnoX99gO9318jfAeW27YWEGl8C3tD6CISp8wbV/MBXZsgZ
         33r/h4/Djcb+/dMf4HkSWyftv88wsfuAKELMF7M1IOEuBjqDnYAataAcT2AV2qh9S3hl
         AnKuVMQvfq8cv8PCleX76kk7HlQget+8Jf4dFirqPpkGYw7OXF+aRyMjv5KcoFixgRsX
         ShSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615992; x=1799220792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTewqNVc1ujycamXXLqTGE/5RI1jXOnTzPqDlo6RsDo=;
        b=Kuzf8P3oN23JP9q6wnULPJS2+kylsn0N8jngtPGFphpEYEBv/sTqs3MApdU8ArO4ZI
         HZNvx+GvY4aZW62hy22zwZ+8ww6130NcxhMbP73O7AcODBlQcVwHY2rvQC6BzTPZrvja
         mmKT52A9DFNGSJ3xvXJOmpTtwL07PDKRA6SJzYcRb0fIg1i77ikpIya+bYJ7D8DCPbTL
         yhBAsGGVULi5DVt+LbEfbN03eunMqJTRZn4fAbmCrfaEI6sQxDtRDAG2+mGxjRtKi0PB
         jzV3AITyInuYcv7pqNOHm4+4ma2BO4URhb80DWDiSTM4cE1nPzeglxzZEWTS66kOh0l3
         g2yg==
X-Forwarded-Encrypted: i=1; AL+hErFAh6SZeDlmgLR8yjjr98+w7BAk+kchN3rT4Dg0OloI4G8JJJRZk2mL1VlmjyRuNSk0YlhITFkMXNwX8mJUmHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGDyl5Ux0FMJI7NLkfg6NCz5U5Jks6Q2lRyA8qEy200dMhqt3y
	hsbMxdQyU0u6JCVgrVQFoRc6Nw9c4gEsJAH4BVD00nbnv/uVo/A/wqMf
X-Gm-Gg: AZFdTZcLtdC9aPhlPMAyBHW0FJvZSejEv7soGT9AM6Tpy/yf4/jVDxoT/zDDgHkMCYB
	H3r0D/VwjAx+WXIzyOgfBjLv3UJ73EatBc/OnzhR4RW3z5cVWWvuWfEOJtVeQ3yHKXmAyeivwF7
	hf8erw2SruRQxwSeOa5sfBvCmYQmLV3WTJXlbRo7C798NSkulu0Macuzg9CymFeZ6UnN5zljAWc
	e7HhmvfgqgO3qvISzocMsFNMm2IhZe+owmyBTT3pHkd7GybK3Y8lZB01wi5tene872d2RahREyr
	EyLCQ/iyw8qWiF/y6dSZ+ubL84SUJmrmmm4LdFrEw1iz/ocUqgLst+7zQubjDnO0BfO37t9PW3I
	T5xac9xDtbOvUzJTRXF0jMcb4cvewfuJTTKHl4ZJeFGNdAyJgf/pS9lnTG3FceZyInUxand6Fmv
	jSiXJNevJrxvc3TOaUhudt/65HbGDEUUpOPCsvEUedbw462tOauFVS52mebn7vHYwBGO31qU4Mx
	hM96jmMGnce6/Jy/rJgufpuXom5uhEjUxxiIO+v5uxlkVarCMSJJJYhgr654GtJcDS+ytQ6JYzx
	kCUxgtR8KtHPu29F2Fy4lg9g2xOX9Ga2BTfmiHCsWLFCg6CtbNJaouOIDtn2kGbwtYUF5vYqT48
	ZTEb+dK8rIEAgSFrDboNM2xs=
X-Received: by 2002:a17:90a:da90:b0:3bc:5228:73cd with SMTP id 98e67ed59e1d1-3bc52287454mr10613068a91.41.1798615992357;
        Tue, 29 Dec 2026 23:33:12 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.33.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:33:11 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH net v4 2/3] net/sched: cbs: update all instances on link changes
Date: Wed, 30 Dec 2026 15:32:38 +0800
Message-ID: <e9293282585a3cd425ae4f9fe5350c09e482174b.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798609869.git.zhiqizhangg@gmail.com>
References: <cover.1798609869.git.zhiqizhangg@gmail.com>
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

cbs_dev_notifier() stops at the first CBS instance attached to the
notified device. Since new instances are added at the head of cbs_list,
only the most recently created instance refreshes its port_rate on
NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
credits and packet transmission times using the previous link speed.

Found by manual source inspection. Reproduce with two software CBS
children under a prio root on a TAP device: cache a 10 Mbit/s link speed,
change the advertised speed to 100 Mbit/s, then bring the device up or
toggle its carrier. With a 50 Mbit/s idleslope, the older instance shapes
at about 8.6 Mbit/s until identical CBS parameters are reapplied.

The CBS instance list is updated by cbs_init() and cbs_destroy(), and
traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
mirroring the taprio list handling, and walk the list once under RTNL.
Query the port rate lazily when the first matching instance is found,
then store that same rate in every CBS instance attached to the notified
device.

Match the device through the CBS qdisc in q->watchdog.qdisc. The child
qdisc can be noop_qdisc if cbs_graft() fails to allocate its default
replacement; using the child's device would skip that CBS instance.
Sashiko's automated review identified this allocation-failure case by
source inspection.

Keep cbs_set_port_rate() as the helper that stores the rate for an
individual instance, and add cbs_get_port_rate() for the notifier path
that needs to reuse one link-speed query across several instances.

The regression selftest in the next patch fails both NETDEV_UP and
NETDEV_CHANGE cases on the unpatched net base and passes both with this
fix in arm64 QEMU. Both instances then shape at about 50 Mbit/s, while
the unrelated-device control stays near 5 Mbit/s. The original regression
was reproduced without kernel instrumentation or error injection.

A separate failslab run forces the default-child allocation in cbs_graft()
to fail and verifies the noop child through rtnetlink. With that child in
place during the notification, restoring only a FIFO child afterwards
leaves both tests passing. Reverting only the notifier device lookup to
the child makes both tests fail.

Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
Link: https://lore.kernel.org/netdev/179809838966.179043.3670436986782052813@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
---
 net/sched/sch_cbs.c | 44 +++++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index b4da23bbc4..85efb7cc4b 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -65,7 +65,6 @@
 #include <net/pkt_sched.h>
 
 static LIST_HEAD(cbs_list);
-static DEFINE_SPINLOCK(cbs_list_lock);
 
 struct cbs_sched_data {
 	bool offload;
@@ -320,27 +319,34 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
 	return 0;
 }
 
-static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+static s64 cbs_get_port_rate(struct net_device *dev, int *speed)
 {
 	struct ethtool_link_ksettings ecmd;
-	int speed = SPEED_10;
-	s64 port_rate;
 	int err;
 
+	*speed = SPEED_10;
+
 	err = netif_get_link_ksettings(dev, &ecmd);
 	if (err < 0)
 		goto skip;
 
 	if (ecmd.base.speed && ecmd.base.speed != SPEED_UNKNOWN)
-		speed = ecmd.base.speed;
+		*speed = ecmd.base.speed;
 
 skip:
-	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
+	return (s64)*speed * 1000 * BYTES_PER_KBIT;
+}
+
+static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+{
+	s64 port_rate;
+	int speed;
+
+	port_rate = cbs_get_port_rate(dev, &speed);
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
-		   dev->name, (long long)atomic64_read(&q->port_rate),
-		   speed);
+		   dev->name, atomic64_read(&q->port_rate), speed);
 }
 
 static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
@@ -348,26 +354,30 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
 {
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	struct cbs_sched_data *q;
-	struct net_device *qdev;
 	bool found = false;
+	s64 port_rate = 0;
+	int speed;
 
 	ASSERT_RTNL();
 
 	if (event != NETDEV_UP && event != NETDEV_CHANGE)
 		return NOTIFY_DONE;
 
-	spin_lock(&cbs_list_lock);
 	list_for_each_entry(q, &cbs_list, cbs_list) {
-		qdev = qdisc_dev(q->qdisc);
-		if (qdev == dev) {
+		if (qdisc_dev(q->watchdog.qdisc) != dev)
+			continue;
+
+		if (!found) {
+			port_rate = cbs_get_port_rate(dev, &speed);
 			found = true;
-			break;
 		}
+
+		atomic64_set(&q->port_rate, port_rate);
 	}
-	spin_unlock(&cbs_list_lock);
 
 	if (found)
-		cbs_set_port_rate(dev, q);
+		netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
+			   dev->name, port_rate, speed);
 
 	return NOTIFY_DONE;
 }
@@ -428,9 +438,7 @@ static int cbs_init(struct Qdisc *sch, struct nlattr *opt,
 	if (!q->qdisc)
 		return -ENOMEM;
 
-	spin_lock(&cbs_list_lock);
 	list_add(&q->cbs_list, &cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_hash_add(q->qdisc, false);
 
@@ -456,9 +464,7 @@ static void cbs_destroy(struct Qdisc *sch)
 	qdisc_watchdog_cancel(&q->watchdog);
 	cbs_disable_offload(dev, q);
 
-	spin_lock(&cbs_list_lock);
 	list_del(&q->cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_put(q->qdisc);
 }
-- 
2.54.0 (Apple Git-157)

