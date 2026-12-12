Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076185;
	b=tBKLy9/rra/RGAUnsia5o7/ZcPfsHDaMxlggSm8M7jWRWshn4A3FVe8jn1H//sC6dYnf
	 rouvRhFanK3Y88i96X87VP3xqVxzUNnTKV+b2bQHtmwZnCXy2whYCfZdexcVnQX2OBYFL
	 zUp5jBdQulwaW4Von7avte4+E/FQBD/ssEOs/+toU+GKQBmFvlpB1uabdypBiyG117eqC
	 32sklY9qcRNTDGFBxrOwyRSSQl9ttLwi30y7XfoRP8tARCsDtZ0waRrnwVjKcP4vPlJ4l
	 feymicXeYWqeYraxQCtFG2nGq+7Eu0NDeqOd+1LlLton0PNU8bB22txvWIqVBHVYWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076185;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=619eBpVetlMsrgJeCpQ6LAgCNjCXQKCm1WUkM46H62w=;
	b=Whya2GxE4h+Ln8dOBYRXZ6HQPbXJfn0rei7PqHzEgrNwIzLDiliDDNY3cCEZS9KIiYKh
	 qr6JHDJ8ZtcorqqmIC/lTaIEsKzoDLlZNbFvGaelcAhbJfBIva9M/4ddJ29uyq9BzY+4+
	 KUjarP7pIuNbmayIpGLdJ9+12HXqsJte9lsrp+v1ViaAyhjB3oA4p3K1VyuPnOd/nvfs7
	 Az5uTIG/bBcLgFoEM2ZCc4ifqQu0pI6qT4wSuYEF8d2a+BUk0stMQ1MKlfP5YpmytuItI
	 sdV67mq/QxX+lVeSF3rQ2du3CFi5Q+voeE7zX7w/sTHH3YscUCxlpmMrhAF0VoJFuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EO3eiWf7;
	arc=none smtp.remote-ip=91.218.175.83
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70837606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 11:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70837606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EO3eiWf7
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TtvmZTbkjb+x12GPYx3jxXszGqlGZAAe5GiZN9r0OeI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797076182; v=1; x=1797680982;
 b=EO3eiWf7A/3rPRT4KiFIxskKjg4AxUPaQuph5Ufceb4AeVQfvIjKzeroHOs5hqNY4XDXzOqV
 4iN12yYlplC5GnfZOOaw/Q1Rq9TsA3SOkoDkYk7FebHxH3hj02ESYbwE5CXtZD1CgrT1TiK3RpB
 tMR6xJdOcYnVVVjdSReFooJk=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd0a38cb5d48068e;
	Sat, 12 Dec 2026 11:49:42 +0000
X-Mizu-Trace-ID: dd0a38cb5d48068e
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 11:49:41 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: lwmacct@icloud.com
CC: brauner@kernel.org, kees@kernel.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 luto@amacapital.net, oleg@redhat.com, shuah@kernel.org, tycho@tycho.pizza,
 wad@chromium.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_0/2=5D_seccomp=3A_avoid_spuri?=
 =?US-ASCII?Q?ous_EPOLLERR_in_seccomp=5Fnotify=5Fpoll=28=29?=
In-Reply-To: <20261212052654.422921-1-lwmacct@icloud.com>
Message-ID: <3C50887C-111E-4C12-BEA4-4C6F0306A15F@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 12 December 2026 05:26:52 GMT, Wenmeng Luo <lwmacct@icloud.com> wrote:
>This series fixes a bug in seccomp_notify_poll() where a signal
>interrupting mutex_lock_interruptible(&filter->notify_lock) causes
>->poll() to return EPOLLERR on a healthy seccomp user notification
>listener file descriptor, and adds a kselftest regression test.
>
>In real-world Go-based container supervisors (which receive frequent
>SIGURG asynchronous preemption signals and SIGCHLD), concurrent
>notification traffic under filter->notify_lock contention triggers
>spurious POLLERR on poll(2) / epoll_wait(2). Supervisors that treat
>POLLERR as a fatal listener error close the notify fd, leaving all
>traced processes permanently failing trapped syscalls with -ENOSYS.
>
>Patch 1 switches seccomp_notify_poll() from mutex_lock_interruptible()
>to mutex_lock(), matching other core ->poll() implementations
>(perf_poll(), ep_eventpoll_poll()) and preserving exact readiness
>reporting for poll(2), epoll(7), select(2), and io_uring.
>
>Patch 2 adds a user_notification_poll_signal test to seccomp_bpf.c.
>
>Verification (arm64 4-vCPU QEMU on kees/linux.git for-next/seccomp,
>e32008340585):
>- Before patch 1: user_notification_poll_signal fails reliably with
>  spurious POLLERR (reproduced in <0.2s).
>- After patch 1: user_notification_poll_signal passes cleanly alongside
>  user_notification_{basic,signal,filter_empty}, while poll(2) still
>  returns -EINTR on pending signals when no events are ready.
>
>Wenmeng Luo (2):
>  seccomp: do not return EPOLLERR when seccomp_notify_poll() is
>    interrupted
>  selftests/seccomp: test that poll() does not return spurious POLLERR
>    on signal

Whole series:

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>
> kernel/seccomp.c                              |   3 +-
> tools/testing/selftests/seccomp/seccomp_bpf.c | 192 ++++++++++++++++++
> 2 files changed, 193 insertions(+), 2 deletions(-)
>
>
>base-commit: e32008340585a12783045c4426fbb963cfa11b7e
>


--- Thanks!
