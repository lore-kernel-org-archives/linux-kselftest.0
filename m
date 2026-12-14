Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212419;
	b=dGJHaPhirpJ51NyOkve4VHKFl7zZzWm7Y3DPIQNOHL/8mj7jg+QsiNXvQp5HzJhutRLh
	 N42Kg3zyPhcXcLP7maNaHXqgJjHdHbSuMMm62kc/xpTwiZiZyTVcrt/o61Gljunp9jOmL
	 +y/4HYvebv270fIc51VdHjOSNQgv9UgpE/iCnOYdsI+Q2VB8h9QgVK8ef93k9nfXBuLEM
	 X8LdZu8V6ICSV07h1c0u64Z8UHC9+bn3fo0/oTIYiYJlASbXXlhKAvqyo+9uw6KMJ13v9
	 xqCN50RnVwp4Mh1Ti9Gr4gbLv+1MWTpixgGObF+ysy3jBKrGAHx7ozHSHe2v5BgEELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212419;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ABGbAx+OGj3X5BV3/lkN7MvXLVjI+dUXXoabgVYnWp0=;
	b=uKKCGF7d0qgYJ48GosFD61PYN3zc8YTlZzXVQeHeoHXtYOJ1qT0sjDLA+utwIQFnKSkG
	 sKHYpvuY2gIMs3T/iRtA+WhaAoXvpbr6ArtwFGqz52chHookM/ZzyquP4IgyabxHTRyGH
	 5M3tlhXZzrqPQYOVZsSghRCSy1Fmgaq7uQr/CTX5a+PhLQRwoWtzvKxkTAfyVKUylsGNS
	 XT5WaCZE/4iaGxjLHbT2AkSrZLbYisSUuWpN28oYspLv48gtRqGRsankMfTyE8jpRY644
	 RcfAXYTlAS2gH5XQyYWZag7pEkAmd3pq5QHL+Hx+lzXMzzr/Yw9Eb3dHVChOcuNId7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=6Kni5gNt;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5BA606A68A;
	Mon, 14 Dec 2026 01:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5BA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=6Kni5gNt
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ABGbAx+OGj3X5BV3/lkN7MvXLVjI+dUXXoabgVYnWp0=;
	b=6Kni5gNtrZ7Qe3DTZ7+t1D0ST3EXhN9sRAII7+oYZ7GcgvmqjK+61LqWQ7NVP9ifdGCHnaUzu
	jBbOE1DNcH8rvH+TqBFFL3/BYIQ9u00jU7KCM7vyi70x9wFFtmpTVH1l4BIwrpjTRMKx8Q9rzEs
	qsAcS7JB3OLxMQjSk/It1Yk=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jnjW33X1RzLlTP;
	Mon, 14 Dec 2026 09:38:23 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E2FE140563;
	Mon, 14 Dec 2026 09:40:00 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 09:40:00 +0800
Message-ID: <1fbfeaa5-fd61-498b-81aa-6513e3d1e338@huawei.com>
Date: Mon, 14 Dec 2026 09:39:59 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] arm64: ptrace: Fix two old bugs
To: <oleg@redhat.com>, <linusw@kernel.org>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <mark.rutland@arm.com>, <shuah@kernel.org>,
	<mathieu.desnoyers@efficios.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
References: <20261126080514.1523978-1-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261126080514.1523978-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/11/26 16:05, Jinjie Ruan 写道:
> As Linus suggested, extract the two ptrace bugfix patch and related
> selftests from the patch set of the generic entry patchset[1].
> 
> The bugfix were found when switching from arm64 to generic entry, the
> fixes are simple but there are many selftests:
> 
> - Drop redundancy spurious pseudo-single-step for
>   PTRACE_SYSEMU_SINGLESTEP.
> 
> - Check whether the syscall is in rseq critical section before
>   reporting syscall exit.
> 
> - Add related selftests. Because there are currently two related bug
>   fixes from long ago that lack self testcases, which are commit ac2081cdc4d99
>   ("arm64: ptrace: Consistently use pseudo-singlestep exceptions") and
>   commit 3a5a4366cecc ("arm64: ptrace: Override SPSR.SS when
>   single-stepping is enabled")
> 
> Very welcome any discussion and feedback.


Hi all,

Any suggestions or ideas?

> 
> Changes in v1:
> - Rebased on v7.4-rc3
> - Add real hardware test in commit message.
> - Fix selftest AI review issues [2].
> 
> [1]: https://lore.kernel.org/all/20261111114225.3977243-1-ruanjinjie@huawei.com/
> [2]: https://sashiko.dev/#/patchset/20261111114225.3977243-1-ruanjinjie%40huawei.com
> 
> Jinjie Ruan (3):
>   arm64: ptrace: Fix spurious pseudo-single-step for
>     PTRACE_SYSEMU_SINGLESTEP
>   arm64: ptrace: Check rseq critical section before reporting syscall
>     exit
>   selftests/arm64: Add ptrace single-step and rseq syscall-exit tests
> 
>  arch/arm64/kernel/ptrace.c                    |  16 +-
>  tools/testing/selftests/arm64/Makefile        |   2 +-
>  .../testing/selftests/arm64/ptrace/.gitignore |   6 +
>  tools/testing/selftests/arm64/ptrace/Makefile |  15 ++
>  .../selftests/arm64/ptrace/ptrace_common.h    | 159 ++++++++++++++
>  .../selftests/arm64/ptrace/rseq_syscall_pc.c  | 197 ++++++++++++++++++
>  .../selftests/arm64/ptrace/rseq_syscall_pc.h  |  22 ++
>  .../arm64/ptrace/rseq_syscall_pc_asm.S        |  45 ++++
>  .../arm64/ptrace/single_step_signal_handler.c | 121 +++++++++++
>  .../arm64/ptrace/single_step_spsr_ss.c        |  79 +++++++
>  .../arm64/ptrace/single_step_syscall_stop.c   | 103 +++++++++
>  .../arm64/ptrace/sysemu_singlestep.c          | 141 +++++++++++++
>  12 files changed, 902 insertions(+), 4 deletions(-)
>  create mode 100644 tools/testing/selftests/arm64/ptrace/.gitignore
>  create mode 100644 tools/testing/selftests/arm64/ptrace/Makefile
>  create mode 100644 tools/testing/selftests/arm64/ptrace/ptrace_common.h
>  create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc.c
>  create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc.h
>  create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc_asm.S
>  create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_signal_handler.c
>  create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_spsr_ss.c
>  create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_syscall_stop.c
>  create mode 100644 tools/testing/selftests/arm64/ptrace/sysemu_singlestep.c
> 

