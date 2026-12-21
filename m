Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836763;
	b=R9u8dRdYGuLVT35chlJYXotiiVlxNUatvCWppT02Ikr1WVYEjUQRQFHEU6huWcFepTIA
	 mFlhslwTDV2itnwPEK9YM9VMO45ZMnqpMcyLuYZBueWpIS1/ZzY0w/0m03fAueo6j2myO
	 R/I1mUXh4VIGyFmLmS+yeqfoUvcwVHHN0pKh/Otp29tWspSal67fSryyyiqIuGdDi3rnz
	 ElgYf6h/ig/qOx5gMk85fx+asCjeCW4dwdUM93nf9r/klEB4lgryXOzKV1D1eI4GDqrD+
	 jHqIv+O6B1MjJEXyMYBUmVbS9oQx7ZXibzmXRS36rUdYk0NSWgHBbvqrogQLF3r8Q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836763;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=;
	b=CwKAeOKPaISP+KeIxqZSJZ38CSmWO0BXWTSTJmZFFPoQ4+s9HebufwB+goHXWBveYa7C
	 Fxr16ZdILLoazZoZUwRtc5id17ClFLI8jDt9FHREVjbWC5zt2EHmxInSx4I1g8dnrohCk
	 gUB0wxFLpC8wEIZjyDkoRh7XyxyX7Gh5Mt4XO4Hw/mv87WENRh+2iwo2uSD+1Miogf0PV
	 z3gsAn3zVrBVpeC7D4mFxbUteTqYW88aWoKVmdh9jD+4aA3RxNTczd0iJu/CIinndlg51
	 /jprfh+ZU94h7vEB+lp0cOlFkaf3EnwwN0ljxZLJp8Um5pwzrS1DGnXTlw3abw4mPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uMrtSION;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B01606A31A;
	Mon, 21 Dec 2026 07:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uMrtSION
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=;
	b=uMrtSIONIZDe23n9BaoKYKFcDI1VOCQ0odgeFEhOtf3De/cF09v6L6z2D08PV6ci+PktGmFQw
	T4Btpfx1hoQEycOc0ckUn02AOkvYCyXn+CysJh7KLuzfis6ItOYFk+D4vDymiramQGE6s0xLUic
	subo16HlW0Jny54VaaaqvWs=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps2MynzRhR2;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4F87C202E6;
	Mon, 21 Dec 2026 15:05:53 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:52 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Date: Mon, 21 Dec 2026 15:06:05 +0800
Message-ID: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Syscall User Dispatch (SUD) redirects syscalls issued outside a
userspace-specified address range to a signal handler.  Returning from a
signal while SUD is active executes the sigreturn syscall from the signal
trampoline, which must not be dispatched; with a locked selector this
recurses infinitely into the handler.

This patch set is rebased on arm64 for-next/entry.

The patch organization is as follows:
- Patch 1 implements arch_syscall_is_vdso_sigreturn() for arm64.
- Patch 2 adds aarch64 support to the SUD selftests.

The SUD support patch is split out from the generic entry series [1].

Testing
=======

- sud_test in a Firecracker microVM (KVM, pinned vCPUs): 7/7 tests pass
  at 2, 4 and 8 vCPUs (3 runs each).
- sud_benchmark on the same setup (median of 3): interception overhead
  is +19ns (~5.6%) at 2, 4 and 8 vCPUs, e.g. 332ns -> 351ns at 2 vCPUs.
- gVisor systrap getpid benchmark (1M calls, pinned): SUD saves 5.3%,
  4.4% and 3.0% at 2, 4 and 8 vCPUs compared to no-SUD.

[1]: https://lore.kernel.org/all/20260721081858.1169276-16-ruanjinjie@huawei.com/

Jinjie Ruan (1):
  arm64: Add support for Syscall User Dispatch

kemal (1):
  selftests: sud_test: Support aarch64

 arch/arm64/Kconfig                               |  1 +
 arch/arm64/include/asm/elf.h                     |  1 +
 arch/arm64/kernel/vdso.c                         | 16 ++++++++++++++++
 arch/arm64/kernel/vdso/sigreturn.S               |  1 +
 arch/arm64/kernel/vdso/vdso.lds.S                |  1 +
 .../syscall_user_dispatch/sud_benchmark.c        |  2 +-
 .../selftests/syscall_user_dispatch/sud_test.c   |  4 ++++
 7 files changed, 25 insertions(+), 1 deletion(-)

-- 
2.34.1

