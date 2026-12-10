Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913795;
	b=eYXbhx5c5iNlfLbUPVIbyZsh6nOQmIfHK2/jcqAqACi7SxJ8kX6BU6+reeG9KhPmzH+f
	 NdIGSEn7R0+be1y7TmabwDn9tRepkdGdy/XX5DRBrmvV9WTIOpMdVHaU5W8fHMiI2xJn1
	 V9tFFB5k+2p0bWJju5FVV2OqqNbcioSHZGAD4WghzZ4rVc8/FGn/2tirk695FPuza2p4j
	 z2M4p+W5Lrjqxk7lp4LvvaO/UckL4JpCkw98KfriIqWp0Mg89wC0onDXUSD+mlvlTpQNV
	 RPH5/h/rdBD5aCGFX2C0VDho+nnTXHYKDaK1nacPRQ67CzGwuulJK5z4hCn2DeuX+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913795;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VWxPNF9SZQtWjILsoR2eLOILGcqEpXEMO4yHwDbu5Hw=;
	b=fbz4wAiSMdKBTje4ALONCB9UpMk7HkcjQ0NgnEpDLIt6wvou3iSz+5D+LnC8P8AxTIxV
	 EPWopvF3HDUOqP6xzPwe6gtFDYJBpbksA6T0IG7sg6V2B83ps3ByFR1tHE5uch7jRS7nf
	 uAnMYp5eWSOcaXOMuR/r/yTH4TKxo7sggiujUh2+Y06cP8TCN2pu+BgCpPXowpPG46htz
	 khAuoaNX6/YiN9d52QT0gXaskNgInbr059QWCqNiFiG9JONfsFmiVXc+S5nVGjN7UnBT3
	 icaRzFIYwWh1l4x5IBWMCHo6MAaKR7VLizP6ei7IBmG+0P9HbeyZaf6sossCr1i7tOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gjFLViG6;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD51A606A687;
	Thu, 10 Dec 2026 14:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD51A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gjFLViG6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913791;
	bh=VWxPNF9SZQtWjILsoR2eLOILGcqEpXEMO4yHwDbu5Hw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gjFLViG6eyvKZvnlWI1h7MR7ajSg9S0m/Xr0jtur/DNWSOYbjCqDLwajFRUBb2jBj
	 VhAppVr64qRRD53H+KKv5nMCrsmdwS+IMlsaqaS9aelrfXiGcwiIAhIZ+jS9Nrij75
	 TYo9jv7KROhWlmhKJZ1X1QoeMWdd8eZZ0oBuRQ8D45nXSJ0e9SwIAEUr+d0OrVOM6W
	 2PqlQf05Iaham9aEFZvg6mTDRhmGrVYe0ZQd4YdGQCv+cZ/OTPLMo16sZMqEkBLZU/
	 wTcotn/Pp9NXKRpCQb2Y5cWiXuBAi/JSTEXTCHdx+74Ca6ejBxZqaxySDU6OuJmlQJ
	 lD4Mu6sQWw4zw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6R5kDKzdbG;
	Thu, 10 Dec 2026 09:43:11 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] sched: Keep the exec_start of a running task in normalize_rt_tasks()
Date: Thu, 10 Dec 2026 09:43:04 -0500
Message-ID: <20261210144311.615876-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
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

sysrq-n calls normalize_rt_tasks(). It sets exec_start to 0 for every
user task. Then it switches real-time and deadline tasks to
SCHED_NORMAL.

Commit dd41f596cda0 ("sched: cfs core code") added this reset. It set
the start times of every task to 0, together with the runqueue clock
and the CFS fair clock. The commit does not say why. It looks like a
restart of the CFS accounting from a clean state. At that time, an
exec_start of 0 matched the runqueue clock.

Commit 3e51f33fcc7f ("sched: add optional support for
CONFIG_HAVE_UNSTABLE_SCHED_CLOCK") made the runqueue clock follow
sched_clock_cpu(), and removed its reset. It kept the reset of
exec_start.

A task which is not running gets a new exec_start when it is next
picked. A running task does not. Its next runtime update charges it the
time since boot.

In testing at about 60s of uptime, sysrq-n had these effects:
- The CPU time of a running SCHED_FIFO task jumped by about 60s.
- A running SCHED_OTHER task at nice 0 got the same charge. It then
  did not run for about 60s, while a busy task on its CPU ran. With a
  cpu.max of 50ms every 100ms, its cgroup was throttled for about twice
  the uptime.
- A running SCHED_DEADLINE task of 100us every 1ms got a 0-lag time ten
  times the uptime ahead. Ten is its period over its runtime. The root
  domain kept the task's bandwidth until then. Found by reading: a new
  deadline task which needs this bandwidth would get EBUSY.

Fix this by leaving exec_start alone. A running task is then charged
only the time it ran.

Fixes: 3e51f33fcc7f ("sched: add optional support for CONFIG_HAVE_UNSTABLE_SCHED_CLOCK")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..ad3c0d3fe3d4 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9378,7 +9378,6 @@ void normalize_rt_tasks(void)
 		if (p->flags & PF_KTHREAD)
 			continue;
 
-		p->se.exec_start = 0;
 		schedstat_set(p->stats.wait_start,  0);
 		schedstat_set(p->stats.sleep_start, 0);
 		schedstat_set(p->stats.block_start, 0);
-- 
2.47.3

