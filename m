Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.8.197.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035198;
	b=t1tiLJqwvRcZKpfyIqQkBiZC9kXvRx0bZE+2CoABPLzdzyPgck4svVE2qM/UvsjH5nD5
	 T8cem2JN13YnWqwbcmAv74eQYIhs5ZlYpw4thNqqs5GZPu6AqVis8Wd1BwFmsIxD/UZEt
	 hsecHtVpz4Pzk4K9Qes6uGAe8JMLsIA2oY2yG5wKaQsmOiBp6G7YubP4HjgdZaPctTQt7
	 AjoqZMoDyMHellvTGNVkL0a/5wC6sl956z5dZJeYzbokHLw8NDbM7GOMw4RpBgWny7f2y
	 ZwnSrKKpUUhVk8DFMTKMca1uureePwe6wozYq9lRdbHwihk5jEgfXLelJWUoupj3Yvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035198;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Spamd-Bar;
	bh=cHycn71u/b3IcyP2WIyHyzHhoIy3l56qd/d6YYQlDKA=;
	b=kAkajRV/axxBi6XL6Ay/444Wcm5f0EirVOsgsXNrWcmrwWQiz1V7lPOxr5igRIL8dk5G
	 JBb3skGVQ8jQQteiG6ye7DIGG8BPYYJFkqtwshrZMYrn6rGCslfmwW6kEnGTDNyuKoTIK
	 wrF536+BkgAQt3yG4V8xXS/eADDt0jcP7l3JX+S7n16mtlluoomBkLw5UIQ7HpSkwqQHT
	 7hn28uHa1epIcdlNanxXx37sfh6MbqUzUbYhX/FSvj/Y6x0ju2UwDQcdn6L33BUMkMvQ2
	 c/cvHVJYZWw5TEw4jzsQpLax2QOysZrQKsTsWpGCJht0Cevw0VJI4Rth6nIFL4IsB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=polit.no;
	spf=pass smtp.mailfrom=polit.no;
	dkim=pass header.d=polit.no header.i=@polit.no header.a=rsa-sha256 header.s=dkim header.b=YAwCiVVm;
	arc=none smtp.remote-ip=185.8.197.176
Received: from mx.antonionapolitano.net (unknown [185.8.197.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9154606A333;
	Wed, 23 Dec 2026 14:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9154606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=polit.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=polit.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=polit.no header.i=@polit.no header.a=rsa-sha256 header.s=dkim header.b=YAwCiVVm
From: Antonio Napolitano <anton@polit.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=polit.no; s=dkim;
	t=1798035188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cHycn71u/b3IcyP2WIyHyzHhoIy3l56qd/d6YYQlDKA=;
	b=YAwCiVVmvnn5eRO40N854l2PKWhF5WzzuYxGTwmaULi3Twn73yuYpxHpoiDLchtZwByWl+
	ULijsxt0o4k2hhHYiNBEjqOLl0Q0vd724uLihlaGpC8zO8Sz4lBM/5oRWYcsVuC7IuDDNm
	cprAFYw4X1H9OdRGWrEpI7K+PBFZryN8Pt90jRFZ4gXP60TF1olU/+feLuCoBliV4wwZ/9
	7Cte6s875imuemfivxpp00hG72XZ3KPBsDOjTQZhHUpBoBR1cVuO5XZvM6rSQmkHtgDQ1n
	1QxhEBbor8KaPqXEo0kxMAzvZqvX566Fx25JU3nRta+2FcL/FUkxmBlWQbFFUQ==
Authentication-Results: mx.antonionapolitano.net;
	auth=pass smtp.mailfrom=anton@polit.no
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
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
Subject: Re: [PATCH 1/7] sched: Keep the exec_start of a running task in normalize_rt_tasks()
Date: Wed, 23 Dec 2026 15:13:05 +0100
Message-ID: <20261223141305.3980283-1-anton@polit.no>
In-Reply-To: <20261210144311.615876-2-mathieu.desnoyers@efficios.com>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com> <20261210144311.615876-2-mathieu.desnoyers@efficios.com>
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
X-Spamd-Bar: /

Hi Mathieu,

On Thu, 10 Dec 2026 09:43:04 -0500, Mathieu Desnoyers wrote:
> A task which is not running gets a new exec_start when it is next
> picked. A running task does not. Its next runtime update charges it the
> time since boot.
>
> In testing at about 60s of uptime, sysrq-n had these effects:

With a longer uptime the same bug panics the machine. I hit it on a
32-CPU x86-64 desktop running 7.3.10 with PREEMPT_RT, up for 88782s,
less than 1ms after sysrq-n:

  sysrq: Nice All RT Tasks
  BUG: kernel NULL pointer dereference, address: 0000000000000069
  RIP: 0010:pick_task_fair+0x43/0xd0
  Call Trace:
   __pick_next_task
   __schedule
   schedule_rtlock
   rtlock_slowlock_locked
   rt_spin_lock
   lru_gen_rotate_memcg

pick_eevdf() returned NULL, and pick_next_entity() read
se->sched_delayed. That kernel was tainted, so I reproduced it in a VM
with untainted vanilla kernels.

avg_vruntime() and vruntime_eligible() multiply the key of curr by its
weight. After sysrq-n that product is about delta_exec << 20, whatever
the nice level. When delta_exec is the time since boot, it overflows
s64 after 2^43 ns, about 2h26m. The weighted sum is then wrong, and it
can happen that no entity is eligible.

The guests have 2 or 4 CPUs, with three tasks pinned to each: two spin,
and one spins and sleeps in short turns. The tasks are in two cgroups
with the cpu controller enabled, and the kernels use a minimal config.
The guest runs "echo n > /proc/sysrq-trigger" once without the patch,
and three times with it. I did not wait for a real uptime: the host
adds it to __sched_clock_offset through the gdb stub before the tasks
start. The kernel image is not modified.

                                  guests that panicked
  uptime                          unpatched   patch 1/7
  5s to 8705s                     0 of 5      0 of 2
  8905s to 88787s                 26 of 26    0 of 24
  13005s, no sysrq-n              0 of 4      -

That fits the limit of 8796s: on 7.3.10 and on mainline, the guest
survived at 8705s and panicked at 8905s. At 8005s and 8705s, the
WARN_ON_ONCE() in __sum_w_vruntime_add() fired instead.

The panic is not certain. In two earlier unpatched runs with 2 CPUs,
the guest at 88782s survived, and the one at 20000s got stuck instead.

The kernels were 7.3.10 and 7.4, each with and without PREEMPT_RT, and
mainline at 204d9a62039b with PREEMPT_RT. PREEMPT_RT is not needed. 7.4
with PREEMPT_RT was also tested with lockdep: it panics without the
patch, and prints no warning with it. I tested only patch 1, not the
rest of the series.

By reading only: the weights in these sums are not scaled down since
commit 4823725d9d1d ("sched/fair: Increase weight bits for
avg_vruntime"), in v7.1. Before it, the overflow should need 1024 times
the uptime, about 104 days.

It may be worth mentioning the panic in the changelog. Patch 1 applies
and fixes the panic on its own, so I would be glad to see it go in
without waiting for the rest of the series.

An LLM helped with the analysis and the test setup. I have gone
through both myself.

Tested-by: Antonio Napolitano <anton@polit.no>

Thanks,
Antonio Napolitano
