Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835410;
	b=VGNA4ctl4S+ye7NEBJG1j6dEsQ9RmDekV04r7Ss7b7lIwnUDvDHVPXUU5b6TiXlhyn2E
	 cfK3UOKEl3UxCanrrVVWocw0EgDHZNZpg9F2KFXkGDGjbkbz4R7yVgnf78ulp3eIHrr2B
	 HG/w1/KthMJ90hkJwFl31cdoyBxTADv0o5e0kHMS4zaeS3cjFWpy7ombnVwoT+BOYj/1y
	 oFMfGVVsU3K1IguEQVVnzEdS6fBOK0MngkOEQ1OHuUcA4Yx45+ACk1cN6Sqp3Bs0xzJfd
	 pN+36mbm+thjNaxZ6fJk6z0O13rGfyM4X2yfrF182FKkDCaM0t02v/j0qpjraDMRArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835410;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LYqvhTh0R+EamZVxSVPLe7DDOsudoww/GX1G+Kom0RQ=;
	b=ZisIQdJVauu/vHFOcRd+KfgNCwxnBjBV5rmEcCuNxqOP0W3la+3CMhRhnroai9oN5pY+
	 Qt8RewZcZjeX8bbiCLxs5U2zkrI94wciTiwbPAjFUXL/o6cWZoqFKHxpVXRQW/eQRi77v
	 eWpCxEwMNjEeYyxA9WWxIbexFiD90cNoqZ82mpjXX9lY+pbigbdkmSfwYtriy9NUooieJ
	 Wk9odX4KBpYF7kwJZ8KAB3y8dWMHutZo8CNxdp8ftTDbI/+EKjTHgxb3giPMlORxpP1L1
	 c7JVetpwsDyWhlNpNiP8T0R+hKkyLQpD7dtciNNdluZYeDnokXOfsdgAb+nyECAnBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nn0ewrmS;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776E6606A330;
	Wed,  9 Dec 2026 16:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nn0ewrmS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835401;
	bh=LYqvhTh0R+EamZVxSVPLe7DDOsudoww/GX1G+Kom0RQ=;
	h=From:To:Cc:Subject:Date:From;
	b=nn0ewrmSm4nWfGzzF30jsZVd2u6LSA3s1yOzsmnQBb23LvivuXam3+QZP2H0tbIO9
	 lJUQtEVS+Lat9pGktuWqskJpUpMRk62TLjpJsEfJ6wZH8Rt3CzutvbZoOU6RQs8bDJ
	 HumSnCH/1/iYOEAz1kTTTYE48X5DhRtxktsFGbZZ4ciRb5vGNREN87DFgYsJTxNcPH
	 Qr1tCnYMuYXee8748YX6BZdN+m4RCojxHXkCyNnscPRK42jvfiYmkqeAXw9PjADvzR
	 ts1EHiJ2nzPiepreRkcccFbvd5190oRKgIFfmOprdPGX3NiBtMbrqMZPdz24a1iC72
	 UARViqVG/SMaQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26x4mnVzcqD;
	Wed, 09 Dec 2026 11:56:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/8] locking/rtmutex: priority inheritance fixes and tests
Date: Wed,  9 Dec 2026 11:56:29 -0500
Message-ID: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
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

Hi Peter, Thomas,

This series fixes four rt_mutex bugs, and adds tests that catch them.
It also fixes a timing assumption in two futex selftests. The bugs came
out of the work on "sched/deadline: bandwidth accounting fixes and
selftests". That series no longer depends on this one. A later deadline
series, on priority inheritance, has a test case that needs patch 4.

The fixes
=========

 1  Stop spinning on a running owner once the waiter is woken.
    Timeouts, signals and ww_mutex wounds are then no longer delayed.
 2  Initialize the ww_mutex context of a waiter, so that PREEMPT_RT
    reports PI futex deadlocks again.
 3  Clone a waiter's sort keys as it enters pi_waiters, so that the
    owner inherits the right priority.
 4  Continue the chain walk at an owner whose top waiter changed, so
    that the next owner gets the new priority.

The tests
=========

These patches add or fix tests:
- Patch 5 adds futex_lock_pi_inherit to the futex selftests. It checks
  the priority an owner runs at, and the EDEADLK of FUTEX_LOCK_PI. It
  also checks how late a timeout or a signal ends a wait behind a
  running owner.
- Patch 6 adds an ABBA with both owners running to test-ww_mutex.
- Patch 7 makes the futex_wait and futex_waitv selftests wait for their
  waiter to block. They slept 10ms and called futex_wake() once, and
  failed now and then in loaded guests.
- Patch 8 adds the case of patch 4 to futex_lock_pi_inherit.

On v7.4-rc1, each fix has a case which fails without it. Each commit
message names the case and the configuration it needs. With the series,
these cases pass, with and without PREEMPT_RT. So do the locking API
selftests, locktorture's rtmutex_lock, and the futex selftests except
futex_requeue_pi. Two tests fail, on v7.4-rc1 as well:
- Without PREEMPT_RT, futex_requeue_pi times out.
- The stress part of the ww_mutex selftest fails with -35 (-EDEADLK).
  Sebastian traced it to the timeout added by
  commit cfa92b6d5207 ("locking/ww_mutex/test: Make sure we bail out
  instead of livelock").

An LLM coding assistant wrote these patches, their messages and the
tests, under my direction and review.

Changes since v2
================

- Patch 1, from Sebastian's review: the spin returns true when the
  waiter is woken. The caller then checks why, with no call to the
  scheduler. Only rt_mutex_slowlock_block() asks for the check: the
  lock handoff alone makes an rtlock waiter running. The message is now
  Sebastian's text, as he wrote it in his review. Steven, the code
  changed after your Reviewed-by, so I dropped it.
- Patch 2, from Sebastian's review: the message now starts where
  ww_ctx is left unset. It shows how FUTEX_LOCK_PI reaches the chain
  walk. The code is the same.
- Patch 4 is new. It moved here from v12 of the deadline series [1], as
  Juri suggested: it fixes an RT priority bug too. Compared with v12, it
  removes one check instead of two. The walk still stops at an owner
  with no pi waiters left, because remove_waiter() starts its own walk
  there.
- Patch 5, from Sebastian's review: start() is now start_pi_thread().
  abs_timeout() normalizes the nanoseconds with a loop. A comment says
  why the thread stacks are small. The test comments also say which
  thread does each step.
- Patches 3 and 6: wording. The test comment of patch 6 shows the ABBA
  as a diagram.
- Patches 7 and 8 are new.
- Sebastian's Reviewed-by on patches 1, 2, 3 and 5. His Tested-by on
  patch 6.

The v2 cover letter lists the changes since v1.

Based on v7.4-rc1, 6628e7d4c6b2. It also applies as is to tip
locking/urgent (ba420d5fc5d3), locking/core (366f9b2ba4bc) and master
(55db4eee52f2).

[1] https://lore.kernel.org/all/482c6c8e24d0aec9e9e875b14087fb465034fd6b.1795771148.git.mathieu.desnoyers@efficios.com/
v2: https://lore.kernel.org/all/20261108141347.1525532-1-mathieu.desnoyers@efficios.com/
v1: https://lore.kernel.org/lkml/20261106235931.1478800-1-mathieu.desnoyers@efficios.com

Mathieu Desnoyers (8):
  locking/rtmutex: Stop spinning on the owner when the waiter is woken
  locking/rtmutex: Initialize the ww_mutex context of a waiter
  locking/rtmutex: Clone the sort keys in rt_mutex_enqueue_pi()
  locking/rtmutex: Do not stop the chain walk at an owner whose top
    waiter changed
  selftests/futex: Test priority inheritance on PI futexes
  locking/ww_mutex/test: Time an ABBA with both owners running
  selftests/futex: Wait for the waiter to block in futex_wait and
    futex_waitv
  selftests/futex: Test a chain walk past a moved top waiter

 kernel/locking/rtmutex.c                      |  42 +-
 kernel/locking/rtmutex_common.h               |   1 +
 kernel/locking/test-ww_mutex.c                | 250 ++++++
 .../selftests/futex/functional/.gitignore     |   1 +
 .../selftests/futex/functional/Makefile       |   3 +-
 .../futex/functional/futex_lock_pi_inherit.c  | 826 ++++++++++++++++++
 .../selftests/futex/functional/futex_wait.c   |  22 +-
 .../selftests/futex/functional/futex_waitv.c  |  21 +-
 .../testing/selftests/futex/functional/run.sh |   3 +
 .../selftests/futex/include/futextest.h       |  21 +
 10 files changed, 1145 insertions(+), 45 deletions(-)
 create mode 100644 tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

