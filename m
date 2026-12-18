Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628315;
	b=clwYs6e2nL6+sIF56Zg1EqEDrMbFJGW9zt/icTVZa+Mnka3WAfEHKH8AzDTVyKCSj/ys
	 XogbYzXHKVWofm3dEPCwg9vGmuoGgz4EqZNgAF7surRzHpFvvlfpqcomXeMq6DekhdnoN
	 O0uiCeeReSCk9tgmRM2Po9rL7m6xR1oDstUbk+lGd9x1IFKw2SUR8eS1wMekUmllWmRW1
	 0jCZyCspOpo8423NdQ6rLESlfXctmsUlXrpGq8C0bia0I3HLCpcFEzk+R7KIVqZf5YlW9
	 F1wn0LJWZnXCN6fKgWiEwallbFyfUV8SaToc0eO2qsySKFPhV1F55jFTGToHoYEQ3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YqovxdwfUrWtb2zBz5vHGGOHAzMSTmzqAYdVTFD1puI=;
	b=fqW0e9m1jMfEQqP8Qo+F05fFDnORKrA/CNZcqknrQoEeNo/Mu4vS3IEG2d0YyYtSgzfi
	 APbsCIwd/iKUEQIDBraX7m5y2IU7gDA9I8d9ds5zufpM63PCXU16FnGL2WBArUGDsMjEH
	 HXBmNI4LsceBpTWZvH0OrBzVn6wTE+tkEaW7NtZZt8Tw302DR2l+9bMUxZ65LbOMo/AKl
	 wemjAUZ1c0SrcC7DlS/GfsD/qTp/4mrmBus34kuNM7CLnTk6yCsiL3nrOdsMlRDNs3CjP
	 +yXipm/L+Uoyyv8TDpK2T/iplk3iDORnAVppsFLdP8my1REvnPlaLKqdQ11rxoBefIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="C/c4FTpC";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAC5606A681;
	Fri, 18 Dec 2026 21:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAC5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=C/c4FTpC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=YqovxdwfUrWtb2zBz5vHGGOHAzMSTmzqAYdVTFD1puI=;
	h=From:To:Cc:Subject:Date:From;
	b=C/c4FTpCVi2aF+hT2BPp7lOOXnbIiu2T+r+HiFDW57Sl3MaMD9GUebqDDe9dtdZwY
	 kO5X0ee0ZuksU+YOP1zMtz6OO4mMR2zUVRz84ulnrJOlaYFKrhGdz1wEOldD2tLjX8
	 PGGasRy2lZP7GtixMOxmMGxtZvuO00ZHJyAWbVlLh3VJCqpUcu1CbInMSC1AMCbsXA
	 LbCi3VUftoZFhLu12i6NufZTy2mdzJJY4HOV/Ahx8JzmFQz52W9LIZn3+JIsevvUDZ
	 P4e0F0KeB5E39ahPnIadOvmrOGZ26s9koblL2qU6YLM6VJHKIYfsREgMhhJtIsIktf
	 oN3eL4BesynaA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF07wwzj7N;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	mingo@redhat.com,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev
Subject: [RFC PATCH 00/14] sched/deadline: priority inheritance fixes
Date: Fri, 18 Dec 2026 16:11:37 -0500
Message-ID: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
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

Hi Juri, Peter,

This RFC series fixes priority inheritance bugs of SCHED_DEADLINE, in
11 fixes and 3 test patches. It applies on top of the RFC series
"sched/deadline: bandwidth accounting fixes and selftests", v17 [1].
These patches were part of the deadline series until its v12. Juri
asked for a series of their own. Peter asked to post it as an RFC.

The bugs have these effects:
- A task runs on more than its reservation. Other deadline tasks can
  then miss their deadlines (patches 2, 12 and 13).
- A deadline waiter waits for the next period of an owner that cannot
  run, and can miss its own deadline (patches 8, 9 and 11).
- A waiter sorts with a deadline of 0, or with one that has passed. It
  then takes the lock before waiters with a current deadline (patches
  4 and 6).
- this_bw or total_bw counts a boosted task wrongly. A warning fires,
  or sched_setattr() refuses a task that fits, with EBUSY (patches 3
  and 5). Or admission control admits too much (patch 8).
- A task with no deadline policy would stop running until its priority
  changes. The Sashiko AI review found this (patch 10).

Juri pointed out that proxy execution is meant to replace this code.
To help choose which bugs to fix here, each patch names the bug it
fixes. It also says how the bug was found or shown: by a test case, a
reproducer, a model or reading.

Dependencies
============

- The deadline series: the Xmas edition [2], then the RFC series [1].
- Two fixes to the Xmas edition, proposed in replies to its Sashiko
  review. One is for "rtmutex: Do not stop the chain walk early at a
  deadline task" [3]. The other is for "sched/deadline: Do not refill
  a boosted owner whose donor did not change" [4].
- From the rtmutex series [5]:
  - "locking/rtmutex: Initialize the ww_mutex context of a waiter". The
    fix [3] reads that context, so it needs this patch on PREEMPT_RT.
  - "locking/rtmutex: Do not stop the chain walk at an owner whose top
    waiter changed". Only the test case pi_chain_top_moves_rt of patch
    1 needs it.

The patches
===========

A test of the rtmutex chain walk (1):
 1  Add the 2 test cases of deadline_bw_test for the chain walk.

Boosts, deboosts and blocked waiters (2-7):
 2  At the first refill from its donor, save the owner's own period.
    At a deboost in the class, give that period back to the owner. The
    series calls a boost "held" while it keeps that period aside.
 3  Count in this_bw the bandwidth that sched_setattr() gives a task
    already boosted into the class.
 4  Start a period for a task that enters the class while it waits
    on an rt_mutex.
 5  Do the same as 2 at a deboost out of the class, so that the task's
    0-lag time comes from its own period.
 6  Start a period for a sleeping task that FUTEX_CMP_REQUEUE_PI
    requeues onto an rt_mutex, as its wakeup would.
 7  Add the 10 test cases of deadline_bw_test for this group.

Parameter changes and throttled owners (8-14):
 8  Fit the period of a boosted task to its new parameters. This
    happens at the change, at the refill that holds the boost, or at
    the deboost.
 9  Boost an owner that cannot run on its own reservation, for example
    a throttled one. Run it on a period of its donor. The owner then
    gets at most one donor runtime per donor period.
 10 Do not boost a task with no deadline policy by a waiter whose donor
    is the task itself, as in a lock cycle. The task would stay in the
    class unboosted, and not run until its priority changes.
 11 Boost an owner that is throttled after its waiter blocked.
 12 Reschedule a running task that its enqueue throttles.
 13 Run a boost held at its first refill on a donor period too. The
    owner then gets at most one donor runtime per donor period.
 14 Add the 18 test cases of deadline_bw_test for this group.

Notes for the reviewers
=======================

Peter, these patches change the rtmutex code, rt_mutex_setprio() or
the core scheduler:
- 2: a deboost in the class can give back a deadline later than that
  of the top waiter. rt_mutex_setprio() then boosts the task again.
- 4: rt_mutex_setprio() starts a period for a blocked task, in
  dl_boost_blocked().
- 6: __rt_mutex_start_proxy_lock() and task_blocks_on_rt_mutex()
  refresh the deadline of a requeued task.
- 8: rt_mutex_setprio() deboosts a task whose parameters changed during
  the boost. Then it compares the task with its top waiter.
- 9: rt_mutex_setprio() boosts an owner that cannot run on its own
  reservation. dl_set_donor() reports a lock cycle, and
  rt_mutex_setprio() then ends the boost. dl_donor_unchanged() now
  makes the same choice of donor as the boost code: it uses
  dl_waiter_boosts() too.
- 10: __rt_effective_prio() takes the class and the donor from one
  read, in the new dl_top_donor().
- 11: an irq_work calls the new rt_mutex_adjust_owner(), to boost an
  owner throttled under the rq lock. The rtmutex code also asks for this
  boost, in try_to_take_rt_mutex() and where a task stops waiting on a
  lock. RT_MUTEXES now selects IRQ_WORK. balance_push() now returns in
  hard interrupt context.

Known limits
============

- Patch 4: __setscheduler_dl_pi() does not refresh the waiter node of a
  blocked task whose donor changes. Until the task wakes up, or its
  donor changes again, the node sorts by the deadline of the old
  donor's period.
- Patch 5: a task can leave SCHED_DEADLINE, then be boosted back in
  while it sleeps with no runtime left. It is then queued by its own
  deadline until it first runs. update_curr_dl_se() then refills it
  from the donor.
- Patch 6: sched_setattr() can make a sleeping task a deadline task
  between dl_proxy_block() and the trylock of
  __rt_mutex_start_proxy_lock(). The task can then take a lock with no
  owner with a deadline of 0, ahead of the top waiter. The window is a
  few instructions.
- A waiter of an rt_mutex keeps the deadline it blocked with, as on
  v7.4-rc2. For a constrained task, that deadline can pass while it
  waits. The task is then in its constrained gap: past its deadline,
  and before its next period. The passed deadline still sorts its
  waiter first. At the unlock, the owner wakes it, and its wakeup
  throttles it until its next period. Meanwhile the lock has no owner,
  so no waiter can boost anyone. The lock stays free for up to
  dl_period - dl_deadline. Two other kinds of waiter also sort first in
  their constrained gap:
  - a task that enters the class while it waits (patch 4);
  - a task that FUTEX_CMP_REQUEUE_PI requeues (patch 6).
- Patch 8: new parameters of a boosted task take effect at its deboost,
  or at the refill that holds the boost. Until then, a lower bandwidth
  is not enforced, as on v7.4-rc2.
- Patch 9 limits the boosts of each owner, not of each donor. A waiter
  that boosts N throttled owners in turn gives them N donor runtimes
  per donor period. The limit also needs a donor with an implicit
  deadline. With a constrained donor, a wakeup after the deadline of
  the donor period still starts a new one, as on v7.4-rc2.
- Patch 9, and v7.4-rc2 too: the boost of an owner is not updated in
  two cases. The owner can then keep a boost that its waiters no
  longer give, or miss one that they give.
  - try_to_take_rt_mutex() makes a task the owner of a lock with
    waiters, and does not call rt_mutex_setprio() for it.
  - The chain walk of a task that stops waiting stops at the first
    lock that this task owns.
  For a deadline owner with a deadline top waiter, patch 11 asks for a
  boost in try_to_take_rt_mutex(). These cases do not come from patch
  10: its Spin model, described below, reaches both with every design
  of patch 10 that it tried.
- Patch 9: a task that left SCHED_DEADLINE while throttled, or in its
  constrained gap, gets its boost held only at its first refill. Its
  overrun is then forgiven, and its 0-lag time comes earlier.
- Patch 9: dl_donor_unchanged() does not cover one case of patch 8.
  rt_mutex_setprio() deboosts first a boosted task whose parameters
  changed. A walk with an unchanged donor still returns early for that
  task. No test case fails.
- Patch 11 does not boost an owner that waits on another rt_mutex. Its
  new donor would need a chain walk, which cannot run in the hard
  interrupt context of the boost. The rtmutex code asks for the boost
  again when the owner takes that lock, or stops waiting on it. But a
  throttled owner cannot run to take the lock. Its waiters then wait
  for its next period, as on v7.4-rc2. The same holds for an owner
  throttled after a yield.

Testing
=======

The base was the RFC series [1], with the two fixes and the rtmutex
patch "locking/rtmutex: Initialize the ww_mutex context of a waiter"
on top. The series builds at each of its 14 patches, with and without
PREEMPT_RT, and without CONFIG_CPUSETS. deadline_bw_test,
deadline_rebuild_test and deadline_switch_test ran in 6 QEMU guests:
PREEMPT_RT (three guests), the default configuration, isolcpus=domain,
and no CONFIG_CPUSETS. Every test case passes, with lockdep and no
kernel warning, except pi_chain_top_moves_rt. That case needs the
second rtmutex patch above.

The test patches 7 and 14 say which fix makes each case pass.

How this was developed
======================

An LLM coding assistant wrote these patches, their messages and the
tests, under my direction and review. I know the concepts behind
SCHED_DEADLINE, but not its implementation well. So I ask those who
know this code for a careful reading of the fixes.

The bugs were found in three ways:
- in the work on the deadline series;
- by the Sashiko AI reviews of its versions 1 to 12;
- by reviews of the fixes by a second LLM.
One of those reviews proposed the design of patches 9 and 11.

The simulator of SCHED_DEADLINE described in the deadline series also
models rt_mutexes with priority inheritance. Its search found the cases
that patches 2 and 9 now cover. The search was not run again after
those fixes.

The assistant also wrote two Spin models of the priority inheritance
boost. They model the rtmutex chain walk, rt_mutex_setprio() and
dl_set_donor(), the boost flags of the series, and policy changes
through sched_setscheduler(). The first found the lock cycle of patch
9. The second reaches the state of patch 10. With the fix of each patch,
its model finds no error within these bounds:
- patch 9: every state for two tasks and two or three locks, or for
  three tasks and one lock; 13 steps for three tasks and two locks.
- patch 10: every state for two tasks and two locks; 12 steps for
  three tasks and two locks.
The models are sequentially consistent, so they do not cover the memory
ordering of dl_set_donor(). The models and the simulator are not part of
this series. I can share them.

[1] https://lore.kernel.org/all/cover.1797611986.git.mathieu.desnoyers@efficios.com/
[2] https://lore.kernel.org/all/cover.1797608828.git.mathieu.desnoyers@efficios.com/
[3] https://lore.kernel.org/all/20261218170341.1008468-1-mathieu.desnoyers@efficios.com/
[4] https://lore.kernel.org/all/20261218170341.1008468-2-mathieu.desnoyers@efficios.com/
[5] https://lore.kernel.org/all/20261217184253.949709-1-mathieu.desnoyers@efficios.com/

Mathieu Desnoyers (14):
  selftests/sched: Test the rtmutex chain walk in deadline_bw_test
  sched/deadline: Restore the owner's period at a deboost in the class
  sched/deadline: Count the bandwidth a boosted task is given
  sched/deadline: Start a period for a task that enters the class
    blocked
  sched/deadline: Restore the owner's period at a deboost out of the
    class
  sched/deadline: Start a period for a task requeued onto an rt_mutex
  selftests/sched: Test deadline boosts in deadline_bw_test
  sched/deadline: Fit the period of a boosted task to new parameters
  sched/deadline: Boost an owner that cannot run on its own reservation
  sched/deadline: Do not boost a task with no deadline policy by itself
  sched/deadline: Boost an owner throttled after its waiter blocked
  sched/deadline: Reschedule a running task throttled at its enqueue
  sched/deadline: Run a boost held at its first refill on a donor period
  selftests/sched: Test more deadline boosts in deadline_bw_test

 include/linux/sched.h                         |   49 +-
 include/linux/sched/deadline.h                |    1 +
 include/linux/sched/rt.h                      |    4 +
 init/Kconfig                                  |    1 +
 kernel/locking/rtmutex.c                      |   35 +
 kernel/locking/rtmutex_api.c                  |   39 +
 kernel/sched/core.c                           |  104 +-
 kernel/sched/deadline.c                       | 1076 +++++-
 kernel/sched/sched.h                          |  194 +-
 kernel/sched/syscalls.c                       |   26 +-
 .../sched/deadline/deadline_bw_test.c         | 3234 ++++++++++++++++-
 11 files changed, 4546 insertions(+), 217 deletions(-)


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
prerequisite-patch-id: 46bca338d1c41da88ff2b37afae53f07ebc3bab6
prerequisite-patch-id: 28aba556e17e1e3f60c76bad113eb1c502e7e384
prerequisite-patch-id: 909be94b78cf0992453b834b2dcf0cd50e25377e
prerequisite-patch-id: 563693f5464ead2249f4fbe9656d90a7c813784d
prerequisite-patch-id: 6aaff2386d63ba9dcb02ee1ecf3eb885ac1ffca1
prerequisite-patch-id: 8797b735cbabfb5769fac478f6e6bdfb84b11479
prerequisite-patch-id: 32c620d284ff366eb6d8559c0baa9114fd6dfbc8
prerequisite-patch-id: 6d5043a0a239bcff39019c8203a163fce05122f2
prerequisite-patch-id: 4fb997ca92af5148b140cb6fed28dec3bd561c8a
prerequisite-patch-id: 7b58523f2b11415b1926d90ce438e3c4d7d4d949
prerequisite-patch-id: 5b66e303f4f4213463bc8e531c1ca53f3ed3a17a
prerequisite-patch-id: 8d19acad6d138dfb233593f5f0c80d7b01a14e18
prerequisite-patch-id: 2b05a90a0e4141285ab02a0904457cdb33dc38e7
prerequisite-patch-id: c69780c6bc4727d4ed38ce632b34e08d2a634646
prerequisite-patch-id: 46fc73dc74066fcba7a2371bd02264d3dcd55caa
prerequisite-patch-id: e75c2a336c5f231af51f80516133c3dddb0e3676
prerequisite-patch-id: 6fe52e27e3a2ed658ea3083e05fbd3b7fdf30c91
prerequisite-patch-id: cb6415942fabffd4ae216c7ed54079ad593b048c
prerequisite-patch-id: 9ff2472e9c5f4af7d3aeffb6cea084c21c87e845
prerequisite-patch-id: c72b8699b9cc2abc87ab63f379cd0f06f0c13fe7
prerequisite-patch-id: a6df89b76c2ec17091164c01de954aea5ee274c9
prerequisite-patch-id: 8a27582393d60bfc8d12dd2089a1e11460fb2862
prerequisite-patch-id: e056995cbef783e5d04d2ef95fc8ec29b65e11f5
prerequisite-patch-id: 3ecb3733060c379aa7043eba14e290dde8692dfd
prerequisite-patch-id: 964ab4cb9031ae2111c212a1f61c9adefd77b387
prerequisite-patch-id: 6304ef2dab9d879799b57cf38c9a174c5478460d
prerequisite-patch-id: 70921e35447758e8fcf3ede000e30ffc23420853
prerequisite-patch-id: 1edc7e206fd2d2fc3a14eeebe632aab613570b40
prerequisite-patch-id: 79184d3d44220aa7a976d1a16ac990b4c33cb78e
prerequisite-patch-id: c8fb76e9badec0c7f6ead7d6714331d1859e2da8
prerequisite-patch-id: 7197502c35cea98dbb4d04ef3c29fab569c5913f
prerequisite-patch-id: ae02bd5adb7dec1c4a04565a2e86bada547ca9fb
prerequisite-patch-id: 191293b7efa9f475748f0c790bfba6d8b5cf2ae4
prerequisite-patch-id: 0a6d3b506ed438a8e55f4a38781ae5c4383264c3
prerequisite-patch-id: 7fcdc68c3f275587813be704c2f0d7a306114673
prerequisite-patch-id: 1bcba78bfde1d96acdc913dbc292e97f6ec231b9
prerequisite-patch-id: 40bf075c9b2f12839d693c9cbe29c69850f21d3e
prerequisite-patch-id: 0d8ad95755628a553dbe3d99ec494c9cfdcc4fa7
prerequisite-patch-id: 655ecd8169b94d9ebb5c6fc6e6e573fcb2d2e8ee
prerequisite-patch-id: eddfbcf8dda8efeeac933e325466966ff8236381
prerequisite-patch-id: 5b707fef7dc3631412c1622b37ac28bea27b69e7
prerequisite-patch-id: 935285836d56b157a7e568d468fa20f79cfd3cf9
prerequisite-patch-id: dabdd6373ae4c2ceb1b0e7e40d26768e9b060e56
prerequisite-patch-id: 66849425789916f97628df282f32c39930273739
prerequisite-patch-id: f6545c60f6d84691595669988cff9478d38028f8
prerequisite-patch-id: b0d3bf89f4a44001d111095fde25914f33c26ff4
prerequisite-patch-id: 90024b12789a9389d2fc93b17ee2557d4a742b9e
prerequisite-patch-id: 2ed252d39ba68de65d77d24040c55cc445a77745
prerequisite-patch-id: 5c7f26f1c410026b3c4cb987a57723303e53bb72
prerequisite-patch-id: 12ca10800b9b00208f8cd0466b425d8c2f9c241a
prerequisite-patch-id: 2c9371b54a47dc3d8a490602d59ffa954036e213
prerequisite-patch-id: fd4392e54216a4c27b4f6979f859ec40b2f63e84
prerequisite-patch-id: e8c37915af6f802120b6012dfb920785b85ad75f
prerequisite-patch-id: e5807ff2146fc3b443a751dfdad1c825dbba5978
prerequisite-patch-id: 3dad76e479c03acea791313e027a9f284076a182
prerequisite-patch-id: 460665f71e64e054226032194cd2c865e90c8ae4
prerequisite-patch-id: 739e3acc085fa6ebad1f98dd0479bc198fe45e4b
prerequisite-patch-id: b791e2e5a4cbc0e36287c1273cf1094720b2cb65
prerequisite-patch-id: 10d30563b76f4769d8118576a6fc90707a0c80e5
prerequisite-patch-id: ce61b9619620650432292f46175ea0fc78cba73c
prerequisite-patch-id: c184e0f43872c3b0ff9774c1078eeff65dcdda1f
prerequisite-patch-id: a6df22725338a5c6519b1aaf291dbbe0f440b022
prerequisite-patch-id: cc091bb99357e350fced71584f3fca89096ce5cc
prerequisite-patch-id: bb399b25a2a377ba9b257640caa92d9feab17b0f
prerequisite-patch-id: 6fa499283a078545baceec18e1e3e805c4ae1e58
prerequisite-patch-id: b85286d3c2d7eed9a731245b302c7504e88c2d83
prerequisite-patch-id: 299746096ad6dbeebfdff35395507b7fd9e325c8
prerequisite-patch-id: 836c9f437b22cea21a2f9a2e7c7daf79a49260e0
prerequisite-patch-id: 327264c37cbd8bf7899458afebae4e8070785e5f
prerequisite-patch-id: b7d583242e8e0d8002f1cf6a2cc6a8c2b00568b9
prerequisite-patch-id: 72e83c74aa52fcd32afb2909b071f40c82b0ef10
-- 
2.47.3

