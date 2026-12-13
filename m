Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160390;
	b=aioNVomDJf/r+DDf/07/sJdym/pESuXVRfBQ7VUaFUmlBLWAjFZ5XYnkdZKnN1HNwFgf
	 qOvMGKexo0vIO1pnUm8ydV2QW+GdsJ4KbL5w4AHXhypxUkfsS5idH9DJ2cwLysqV9m5Rn
	 UAql8XNbRfJVwEDb0QtClENV4789rm0Kf2QG1Od95ZBBmxKmcN2G5TWZl2yE9OE8PBMbF
	 q7o9SrsV53zIuwLNDzS0FUDArlbFFemtguKkCwrGRrBBoIrZWyMlLegLeQqI2qxJyvjBk
	 aB56iIzMEeQ5P3ZCeVqK52n2VS4jLJaJhw4W0H1M4VWFFm2vIewOnzF8xe6tT2Noq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160390;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=;
	b=kqGeNoDoai94rzrzRCnHA27miMMy4dzEIlHceYfGCcuVbYwfY938ncWsGtM+z1VOZWkN
	 yMg0IynhUxTJWQvPccLSL4lrU3VJ1YsJc0/BVMvQGon5vgwp478w7Lv78pwAYOnxmE91d
	 HSweJ+Jpq/gZUVne4KjqnjRShPQnbkJQAJkPlh+OOivIhOp80XyEjqDhjfvLCRMuUBAv0
	 P4pD60o2Te8wIULjIeuEsqRi2dtaF+ghsYKMRs310oPAYeA3Gmp9mkQs3ugofHjGgzgLE
	 WPk2X1P5W01iEHP2z+6lccZaRPiUWftmfc5KoEyQpxFGuzSoct8aV+R9/4ZmM4P9Zbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALwA30Fg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9368606A32E;
	Sun, 13 Dec 2026 11:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALwA30Fg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B25B1F01562;
	Sun, 13 Dec 2026 11:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160390;
	bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ALwA30FgqqD0NBOI4TvY91nM/9biltCqQCL1FWJ2+QJiuWe34rvKfE/RZTKVgESxQ
	 uIJ3QNUSzFcYmFGw9YBpLXJM8sz6QF3YW1Kom3/on0WlkeurZdSCqGhdg+tFWtUFHl
	 SD2CJ5xP0KUiUvziReqhelcP43mInIeW6ye4pxr2a68ey4BGJ3l7x+sDC2ikA2teFo
	 WK0S3R1Hiuk09JsiR2nonO7LgYjvfsvaM/LxUVYV1OS8G57u/YNnq0N9Ikv9HF3Yq+
	 Rild83rYFrzPeQs/GlvfgHO8T3gKTQn0uGz1VXv2fZdeVfS52HKo8lFzCY/DKnTvKr
	 oJXhSC8qH/d4w==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve
 kexec test
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
In-Reply-To: <20261130023247.2728481-3-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-3-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 13:13:01 +0200
Message-Id: <179716038182.3624414.15183538167807587048.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi,

> Add luo_seal_after_preserve, a kexec test that preserves an unsealed
> memfd, adds F_SEAL_GROW *after* the preserve (which used to be silently
> lost across the handover), and verifies after the kexec reboot that
> both the data and the seal survived.
> 
> The test creates its own memfd instead of using the
> create_and_preserve_memfd() helper because the helper creates the memfd
> without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
> registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the
> vmtest CI.
> 
> Signed-off-by: Long Wei <longwei27@huawei.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  .../liveupdate/luo_seal_after_preserve.c      | 170 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  3 files changed, 172 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c666521..03bb09bb98674 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
>  TEST_GEN_PROGS_EXTENDED += luo_stress_files
> +TEST_GEN_PROGS_EXTENDED += luo_seal_after_preserve
>  
>  TEST_FILES += do_kexec.sh
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> new file mode 100644
> index 0000000000000..19239a55ca371
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> @@ -0,0 +1,170 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (c) 2026, Huawei.
> + * Long Wei <longwei27@huawei.com>
> + *
> + * A selftest to validate that a seal added to a memfd with F_ADD_SEALS
> + * after the memfd is preserved is transferred across a kexec reboot.
> + *
> + * Note: the create_and_preserve_memfd() helper cannot be used here because
> + * it creates the memfd without MFD_ALLOW_SEALING, which makes the memfd
> + * unsealable forever.
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <sys/mman.h>
> +#include <sys/syscall.h>
> +#include <unistd.h>
> +
> +#include <libliveupdate.h>
> +
> +#ifndef F_ADD_SEALS
> +#define F_ADD_SEALS 1033
> +#endif
> +#ifndef F_GET_SEALS
> +#define F_GET_SEALS 1034
> +#endif
> +#ifndef F_SEAL_GROW
> +#define F_SEAL_GROW 0x0004
> +#endif
> +#ifndef MFD_ALLOW_SEALING
> +#define MFD_ALLOW_SEALING 0x0002U
> +#endif
> +
> +/*
> + * 32-bit architectures using the generic syscall table only have
> + * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
> + */
> +#ifdef __NR_fcntl64
> +#define LUO_FCNTL_NR __NR_fcntl64
> +#else
> +#define LUO_FCNTL_NR __NR_fcntl
> +#endif

None of these fallbacks are needed. lib.mk builds selftests with
-D_GNU_SOURCE, so <fcntl.h> already provides fcntl(), F_ADD_SEALS,
F_GET_SEALS and F_SEAL_GROW, and <sys/mman.h> provides
MFD_ALLOW_SEALING. Other selftests, such as drivers/dma-buf/udmabuf.c,
just call fcntl(memfd, F_ADD_SEALS, ...).

Please use the libc fcntl() wrapper and drop the #ifndef block and
LUO_FCNTL_NR together with <sys/syscall.h>. libc already picks fcntl or
fcntl64 as needed on 32-bit architectures, so the problem that v2 fixed
goes away too.

-- 
Sincerely yours,
Mike.

