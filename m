Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913794;
	b=IZjBNDQLVQdG6S4szbFJP0y4WZJHo1qL/jsudTey2DlvTHbQyBrYeY3bHydQWW7VpE2h
	 /CvWBwlYjOfkzKeroyx29X+bnMX5WR0iJ3kKWCUqYqbOWc/F9Op5x3YYxSl6bsRyQ5sHY
	 jeSOleV4kKnFhTFqgXWaXJIlCOUHvirmuJuoHH/6uDkB05h1h18a7jbfO6Awz683mVrgY
	 vMv0y2/sdcyXIZckkE8Wwetc9Othb3X0bl6cD12Bgepk/gKp2rMw6H0WOaZUIHNJy5JKG
	 Glh0iRJPvGyT76izuif99/6drqsI0Wg4Kt4AyvxLqHHJnOBw0kNJz2TsKy1HsS5ypew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ywwu/4WrdCFJW3f+jBl4j+GWxay5UeWwLKJcYbs6nio=;
	b=roUbKZZzLXqDeoLuD6epworW/PMPTXaZeRxbTPou5TMvOMYlM5ICgD2weYfVxk0HuRR5
	 d6Pd9rj2Om2+d5vo7R7GqKwi+C54PWqUbmcDmzQfcxBBeu0TbX0m0X3zDp+Nvj/CTufjv
	 x/mvu2odi7Q7w+k4ZrDKvRPkgkUgjusYavBIMD3I1BfGm8MiXw2zL9NH2n3CCFG6tRlll
	 he8xm8TiSXuVygcvCjZ8BV3JNibAUOBD6DR3WeTz3fEwKsMaYrCZ0tvZpWLAhHL+bBS5g
	 nOCJkbADUwtL4JQ+iVwgTGCkezmuCMEWNScgP5PZRTVxPvHDz36LGV8a6ojKoUl9plg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=eF1lOvbd;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4C2606A331;
	Thu, 10 Dec 2026 14:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4C2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=eF1lOvbd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913791;
	bh=Ywwu/4WrdCFJW3f+jBl4j+GWxay5UeWwLKJcYbs6nio=;
	h=From:To:Cc:Subject:Date:From;
	b=eF1lOvbd/44G6nznxRh75HNqIWfFbDvN1rDkxs8oAdE9VS7gi+gR3J7bgsAJscK+i
	 VjezJ6vVVs2ESWDuOQKaVrTbn4ilpUuyfSvRYQx7+x0EUBeXho2+1h6waJxqtn0h3A
	 +VZ1dDqUiLONzbhY2jiIE/oULxhfrbyJ/IxgOYZGQOXnjE2QWeLJSb0hKS6J3QHE0U
	 YM/DaFpFTUDhlOQfYNEcvJH1HxNMRqzBIGSYhDW30YQSqKAuNW/sX0d2+5olv9HZdj
	 fUQuF8tTRO1sEFa1/SSjDRxsJ/Copv1ziEp5gfAVeNf1R2B8KWlTS2dgVqY1AiXAM4
	 5ZXxJqtXMQReQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6R4gFBzdRy;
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
Subject: [PATCH 0/7] sched: Fix the sysrq-n resets and the rt/dl wait statistics
Date: Thu, 10 Dec 2026 09:43:03 -0500
Message-ID: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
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

sysrq-n calls normalize_rt_tasks(). It sets exec_start and the
schedstats start times of every user task to 0. It once also set the
runqueue clock to 0, so these values matched the clock.
Commit 3e51f33fcc7f ("sched: add optional support for
CONFIG_HAVE_UNSTABLE_SCHED_CLOCK") removed only the clock reset. Two
patches remove the other resets:
- Patch 1 keeps exec_start. A running task is no longer charged as if
  it ran since boot. Patch 7 tests it.
- Patch 6 keeps the start times. A sleep or a wait across sysrq-n
  counts from its real start.

With schedstats enabled, /proc/<pid>/sched can show a real-time or
deadline wait as long as the uptime. It also misses the sleeps of a
deadline task. Four patches fix this:
- Patch 2 skips a wait with no start time, as the fair class does.
- Patch 3 restores the schedstats update at a deadline dequeue.
- Patch 4 starts a deadline wait only for a task which waits on the
  dl_rq.
- Patch 5 starts the deadline wait after the runtime update. A task
  which this update throttles then starts no wait.

Patch 2 comes first, because patches 3 and 4 make more waits end with
no start time. Patch 6 relies on patch 3.

Patches 1-6 are for stable. Patch 6 needs v7.1 or later, for commit
c0e1832ba6da ("sched: Fix incorrect schedstats for rt and dl thread").
Before v7.2, some patches need context changes. Patch 4 also needs a
code change there: enqueue_task_dl() has no dl_se and dl_rq variables
before commit 96a6988fb595 ("sched: deadline: Add some helper variables
to cleanup deadline logic"). Before v6.13, patch 4 needs one more:
task_current_donor() came with commit af0c8b2bf67b ("sched: Split
scheduler and execution contexts").

The "In testing" cases ran in VMs after each patch, except the v7.0
case of patch 6. No case failed again after its fix.

Patch 4 touches lines which patch 22/39 of the v14 deadline bandwidth
series changes. git am -3 merges it. Patch 7 conflicts with patch 39/39
of that series. The note below its --- line gives the fixup.

Based on tip sched/core.

This series was developed with assistance from an LLM.

Mathieu Desnoyers (7):
  sched: Keep the exec_start of a running task in normalize_rt_tasks()
  sched/rt,dl: Skip a wait with no start time in the schedstats
  sched/deadline: Update the schedstats when a deadline task is dequeued
  sched/deadline: Start a schedstats wait only for a waiting task
  sched/deadline: Start the schedstats wait after the runtime update
  sched: Keep the schedstats start times in normalize_rt_tasks()
  selftests/sched: Test sysrq-n on a running deadline task

 kernel/sched/core.c                           |   5 -
 kernel/sched/deadline.c                       |  23 +-
 kernel/sched/rt.c                             |   9 +
 .../sched/deadline/deadline_switch_test.c     | 223 +++++++++++++++++-
 4 files changed, 248 insertions(+), 12 deletions(-)


base-commit: fb8afe0dd7039fbb9ce328a1ddbedbcfd90840af
-- 
2.47.3

