Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330666;
	b=4EgSCOpUWbj+t3YF0FKOS4HzkDzQ1dzsm5nwIkEqwXpdF/RKDljWhzhA4SjB6VHH2wqx
	 +1sM1GDo1A+CshBqa4K8FW4dBtwaT1ikp0nA0O2MNMBRNy5TYTda5t+bJRRmHjvox5Kqw
	 Np8uvb6rLp76POwzyMFVuXXQnRw0UwwN+RSnQdRJTc2ksZZg+Bf5kXGKtgiwxfcpaD3r8
	 3V3yo54IfkwCYkC0vwJECNTRUMQ1ZwIEn59I5+ZEWoK8SiVsypzzZ92qswZJTJ0XDqhls
	 oP2XX3MNq7RYz3FkanvCp5MlPUEAUh/g0GbLiOY94ZrogT+t506A7fEGWI6RYdGLQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
	b=SMNf2SbkzO1KDJRjed07VuRsJ7hIQLG5GPH2y45mYltjGgC2QxHYf/XxHIfE74oadMWn
	 jYssOJvnwfQeweYQOl3Oh1/sDyJ3atmLNHPQTSXR9+I9LQcf4Sei+3f7jJVDAuQjScB/E
	 rK50xZQt1Kiponn3Yj71GzhVOh0cIYh9hdlmlXm2sYDvBwrkWQDV6f40bH8/NU+WYlgqp
	 qtxRya0uMq2Ov89lZwvSzDXz/SCclm12o3gn67ZnEbrbqkGkFBtE0mWnBifed80n0qjiY
	 vBSYCLvcaGIV9MeX9dlQCqyW31pdT3c4hk9GEAknt+3uL9M5DNutYWB7LxGxN5baIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Q1IxNUWy;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4753A606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4753A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Q1IxNUWy
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94cb337e59fso36433985a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 02:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330664; x=1797935464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
        b=Q1IxNUWy/fOhDeZp/9FQmsaQB0VK7xGaxYHQG2j4vKRA9J6CPPrmljoGs4PISHyhSC
         VO1mwl2+kWtgmXm3OveP7zi2GNscaDecGphcfZnZMAU3BpBXh5Q7dYZdF0hkEM4wwsU9
         MKysu0kV0NG4CY0ithg6Um66My3mmq/3IRCdc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330664; x=1797935464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ku/OcTlY3uXQgfpfYXgqwURV7UJnI5EUR73ksYtMBwc=;
        b=zzmQKBMLrpTEQMKDSM1ga71EUoTWdqAHnSm8pQMTA2Y1F6hWRM1d0Yw0tVgXYY53Le
         Yt/Lb5o27bEtN9JWPQe1T9UuprrKi1izduKhQ8EGwPT6BpocilRu8uHq3ngAqTmLeF3o
         1i5hDbLDZ8x3EYjSLipvOvnxp6pNGqWJ4PwQuk4whU9b+i0HqCFJ33B7he0PGYBz8azo
         A/mTUR7Bzs7vbkCizFA/J1hCxi2pcA+leiF6efhLxFkRl6xlg6HruRh+VWEp3aGm5Axk
         M0SwMVmt1XxJQD45p/JkX+u2YzQDMgPFoA1z0C+XY5rT3LIiy6fP3d2mmk5Z/5aqdrIW
         ze4g==
X-Forwarded-Encrypted: i=1; AL+hErELqgyfIdbzatJ63oToEJhcdJB7Cy9CZ3cy4Ewwwzinzjk4vD/F7APhC8mgIrLdoBtAYKyX2E0JkTlgp4VzwGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcHynEjuKnJNClXZHNVI4XxPmL8L7mZFbikqFhXOd6x6vuv0P
	YBUU1HLgE+UnyyhWhhWlfRCWARXIdeQzyaMS8ZrOkcHeI4pZ1qnnr+vXI76BpDfxdg==
X-Gm-Gg: AZFdTZcpHJ0VbHW25e69SQ0IpJWsigRFIMmuzaxFM3+ke0AA3EpmoXT8gtuR2TW/RLo
	y2CDqEFX4Jp+MiCiFzVNHhr4EVHsuPb78J2cn+n01F+qRToA0YCb0xeW+ZWbRMKH6tn+rQDcP8c
	UydmRuMNvcfawAHLs81vrCXwhFN0m1kFx9YDm/X7n0uuZ+yt3hAdjCRfDH6GKDo/7uomu7up16r
	V8endzwK76ZQ6SbZtjqYXCRCnhf6VhS1dM7ohxsnqulN1jDLnZfH5+LHhDcYB7tlv4YTngAuhxd
	hhYrCUv7tqn3ggWnY12OgJ3CIpskWwJPGTaVdPT64aXaakhlSXfVsG72SYwdVcUZZ5RDrg+q6kV
	vbw3UnpKzTxnfe5DWfe6dcg7xJsSTLPL65mp/PhrCXEUAxZ/3CjxiO0NjcothX++KIaW2tsElH/
	64I4NK8TgCiMGJiCZQUSz6qO4mim9DsAOr7FB5zrv9wq+f//+tfY+RVg/zcArlz7rUV8tYqo673
	0GylbBr1RJzucJUMNCC7oGbZsezdUQxUKgPg9B84uZHKe6yTanLRPcl4J9Rwonlg+xny5DFaQ5y
	CkrxNw18WeAs9J75CJZoRzm34t0UnLd/0749IX7y/9w5pMh/8vAXi6duyYtdQIm5yOem4ZOuOUn
	tRuToPjxBv7DlorXKQvd+JeQ0MZJiExaS/SB6ZJVI1slGS0Hz6pQM+1BW/Aav+0b7gsdrGFJk07
	L6JZ1aNNzzQZoMSaKBP2l5
X-Received: by 2002:a05:620a:28c8:b0:94a:7cbc:1fbe with SMTP id af79cd13be357-94ca92cbdadmr521589285a.8.1797330663996;
        Tue, 15 Dec 2026 02:31:03 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:02 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com,
	ycheng@google.com,
	ncardwell@google.com,
	mohitbhasi1998@gmail.com,
	tahiliani@nitk.edu.in,
	lesliemonis@gmail.com,
	vsaicharan1998@gmail.com,
	sdp.sachin@gmail.com,
	gautamramk@gmail.com,
	david.ward@ll.mit.edu,
	vinicius.gomes@intel.com,
	vladimir.oltean@nxp.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 0/8] net/sched: do not commit a change that fails
Date: Tue, 15 Dec 2026 05:30:20 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

A control-plane request that returns an error must not change live state.
Each patch closes one verified instance of that rule. They are posted
together so they can be read against the same invariant, not because they
share a file.

 1/8 net/sched: validate the size table before a qdisc change
 2/8 net/sched: unbind class filters only after a successful delete
 3/8 net/sched: cls_fw: publish the head only after the filter is added
 4/8 net/sched: sch_fq: validate a change before committing it
 5/8 net/sched: sch_fq_pie: validate a change before committing it
 6/8 net/sched: sch_gred: validate a change before committing it
 7/8 net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
 8/8 selftests: tc-testing: cover failed changes that must not commit

Every patch carries a reproducer that fails on the unpatched tree and
passes with the patch applied. The fq, fq-pie, htb and fw change paths
also have tc-testing cases (8/8) that fail on the unpatched kernel and
pass with the fixes. The gred and size-table requests, and the taprio frame-pre-emption
half, need a raw netlink message: iproute2 rejects the gred vq count, a
malformed size table cannot be built from tc, and older iproute2 does not
expose the fp attribute; the taprio max-sdu half is covered by the 85b3
case. Their witnesses are the series' reproducers.

One instance is known and not closed here: a change that carries both a
size table and options still reports success when the estimator update
fails after the change was committed. It is tracked separately. The
full-offload taprio ordering this series originally listed as open is
closed in 7/8: the user-input checks now precede the offload, so a
rejected change can no longer leave the device and the qdisc disagreeing.

These are pre-existing error paths that never preserved state, so the
series targets net-next: the behaviour has been wrong since the code was
first added, and a backport would change control-plane semantics on stable
kernels without a reported live failure.

Reported by shaos <shawnq1@163.com> with reproducers, which were verified
in our test environment.

v1 -> v2: 7/8 validates the start-time checks before the offload and
commits the per-TC values after them, closing the full-offload split v1
introduced; 6/8 stores the limit inside the table definition's locked
region; 8/8 strengthens the fq matchPattern, renames the fq_pie case to
the immutable-flow-count branch it exercises and adds the 85b3 taprio
max-sdu case; 2/8 also reports a completed delete as success when the
notification send fails; 3/8's declaration block is ordered longest-first;
subject tags are normalised across the series. 1/8, 4/8, 5/8 are carried
unchanged (`git patch-id` identical).

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                                 |  26 ++--
 net/sched/sch_api.c                                |  32 +++--
 net/sched/sch_fq.c                                 | 138 ++++++++++-----------
 net/sched/sch_fq_pie.c                             |  18 +--
 net/sched/sch_gred.c                               |  17 +--
 net/sched/sch_taprio.c                             |  93 ++++++++------
 .../selftests/tc-testing/tc-tests/filters/fw.json  |  23 ++++
 .../selftests/tc-testing/tc-tests/qdiscs/fq.json   |  15 +++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |  15 +++
 .../selftests/tc-testing/tc-tests/qdiscs/htb.json  |  18 +++
 .../tc-testing/tc-tests/qdiscs/taprio.json         |  23 ++++
 11 files changed, 274 insertions(+), 144 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
