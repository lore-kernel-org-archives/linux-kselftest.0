Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646068;
	b=4rn7IptNuHLN6paSTvkVMCue2dEti05tOqNphOBf2ytimcCnvJfMjPRteei5QmDavKUr
	 7/EBd80MZ/n7oC0qA2E2Y7guT0onrCgBFQ4vvgRG7wSMFsLdzD74rA5kVHQVgKyK8fUvP
	 2Lzgj4RJ9fe4Pkf9ox/gihxTXTnWB5Hs8p75ya/hKSDDQfAySOk1mpjuBWubIajMHi+pA
	 lKcjduwz2wdYd/VsiIW6jEuq2Qv3CyhvZX+g9wRhEvNVaAendfqC2e3JV7Zi5VgSEp2wn
	 uZ0S6zXDkK7XA8wXeXKm8nG+RyEOUumiUZ02vZ/5VEc1/CU/uHV0IcgvPatqjy2r9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
	b=WFvd3D5AwSL688Pka1u4mILVipHWuTDwhKHoq39D3IfDA6+jpV8CaV4y3Yk5M9aj4X1c
	 e7wv00pbHSsbmVq47WOwW08178LKR8/Rc4dojb+6reerZCEAVjcJYqPA6n0sCDLT7nQ7U
	 3nvUhmz1erNdKAOlbakOnOTuL3OMxiM88YrA4SY9IihC95LtYeD/jqr6+mBIDV/l24q1H
	 k0y05d+7jhMa8GoW1X68UKLW1CRZ4PEbs3BZqag0QOIFmolzR5+jEitoyfvDS4Hr1g8Un
	 ug3Rs7bowCyNVIncbNflS5QvrJ8YE1iVlVtdGzDg9091qFB+NvEPUEnl0rMfnT9lYUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rEuN+V/P";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3F8606A683
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEuN+V/P
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4338111f8f.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646067; x=1799250867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
        b=rEuN+V/PdS61NQihcIDkKGcgCQ5Or0C427LNmfr/b6iPfcPXTL877yHQKCIir+Qn0E
         OiX1v3vKi3/IZJnu+P2tHEU19laaEWmlLJpjbMN4Bh6st31ukHukgr0qv1E/wGkYhwaH
         H85G3d5h+MTgi+PkWo90wAxFiltm9kJmbjNYClV7VRkfA0aeDFIV3v472/YQuZz1TTCX
         tRsw7p1vr7po0MMQThwvNWc+RxscpCLU0MmNrCIQMEtkuyFddAUKcgke6MmvNveOt/iC
         GTMEHHsyiztJQKlwwNnTFFEras7P34mNUaIiOZODxN+9EzkRr8g7KybngELdiiHrfqO0
         zWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646067; x=1799250867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
        b=E+pZIMSa0skQRbFuTnSVoHjulWPjcuSVK0/BBCMJYm9EzTDiBfBf/FpzUCLxN1//+z
         LDF/JdsHVdvkMzycHhfvH4YQXOJrFJ8vZR5CjalWvq9cal1dTGtjHMCeP4o6/5zlftFa
         +TqoSSAg0ES/qJgRxsSx4/byFfF+nS5/Zomy37Hj5QHTNtErMedVNeMLxLkCAg/aGbhG
         X9xZ2GmkeQUlqG8PJRtrgc9YKnhq1y7l+D1985PTAQb6L78yczUhbzqI+xTYNkFjvSyU
         yj44ocP4HBKCQuICgdC4ZQfKa/k/mbWJFqbUwPNo/7uUUxf+rUov0/1+xm87zN4Sq3Z5
         azSQ==
X-Forwarded-Encrypted: i=1; AL+hErGADzQ5KhR7oZlFR1VauJuii/tSMixjXtpcEqyBqOSYQkG1gUMUT8v8idlrFg5ADLf6Uuuw2L1/g33sVBMvMig=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5aIYPsxAOSZCjXMv26cxCVKNsqTiGJXSvPce58raciwU+pZly
	DoZLt3zSOkvvnicRjvVvls0MjgJVYOoXowu9FZadxIWeusWUsJms3i0+
X-Gm-Gg: AZFdTZd0IeQxS3HxQdxZteW7lokYcM1jMTt0nOaZ7Cl2LhHzpXFx/0H+y7UqaRT0XSC
	dq9DrGPKIGE9QuaYqy4OSt9Hz5q0lHMQyWyABDG7RYHAdr3bMsZgibQR9JuCw4KI1LvzbbXTTDJ
	VxK+fa/MnU7EAsg7/PhXPnlMhbiAx9z7aKBrA5gHvvjIMxhZn/EkwfaxcKIYBsme1N/nPL2Q/t1
	whAAsabbh4VUihBlGk/vX5JS1XupmIKXz+855vNN8Brv0cQy0L2ps1Hn4NjSi4LbK0AKH4IFSlx
	ojUKa2NvIe2J5ed+27cSx+meO4NUSsm0ZS2h/5vlHXuPWBRzGk6t3Tl9cEAjg1m0UEOICAWFcj+
	1YRHHljWu/HHbkUvm7e+dwQZqBF6gs1H7PANGqs1Qg8M9IucJjxFWnt80N/r6t2vVfof56YXcOj
	sCWWSuV8jzzWoCsFo/Lm9/xy/nR0obnoEEyNv5l3KQGBNLTVLXf4JOCf/O6B0hjoM1IuFdVb50D
	EwZECjlyf3B/fxEDn2PqDozkkdkNnlTKRtvqiaa16Wr3A8QE5TBfJpL453neqkg87fvf9QajX8B
	G+nuUyEjokDuv7q9kZv1XTdhUGgGdtGJ6LBgRT9Prq6w5no89PbkI6FD64M=
X-Received: by 2002:a05:6000:2913:b0:4f1:5c06:76a5 with SMTP id ffacd0b85a97d-4f15c067bb7mr23443620f8f.19.1798646066409;
        Wed, 30 Dec 2026 07:54:26 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm48765630f8f.18.2026.12.30.07.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:54:25 -0800 (PST)
Date: Wed, 30 Dec 2026 16:06:39 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Swarn Priya <priya13swarn@gmail.com>
Cc: bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
	ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev,
	memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev,
	jolsa@kernel.org, ihor.solodrai@linux.dev, emil@etsalapatis.com,
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test jump tables in linked
 objects
Message-ID: <azUsD5wJ0Gwz4IGM@mail.gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
 <20261225194432.406225-3-priya13swarn@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225194432.406225-3-priya13swarn@gmail.com>

On 26/12/25 11:44AM, Swarn Priya wrote:
> Link two files, each with a switch in a program and one in a subprogram
> in .text, and run the programs for every case of the switches. With
> clang 22 and later and -mcpu=v4 each switch becomes a jump table; without
> the previous patch the linked object fails to load with "invalid jump
> table value". When the compiler cannot emit indirect jumps the test is
> skipped.

LGTM with a few minor changes.

First, sashiko seems right (though nothing runs these tests in any
case as CI runs clang 21). But this will change in future, so I've
send a patch (with you in cc) to fix another test which will also
fail: bpf_gotox. You can use the is_gotox_supported() from that patch
to skip your subtest (of course, if it lands). See

  https://lore.kernel.org/bpf/20261230154516.153997-1-a.s.protopopov@gmail.com/

> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
> ---
>  tools/testing/selftests/bpf/Makefile.skel     |   4 +-
>  .../selftests/bpf/prog_tests/linked_gotox.c   |  64 ++++++++
>  .../selftests/bpf/progs/linked_gotox1.c       | 153 ++++++++++++++++++
>  .../selftests/bpf/progs/linked_gotox2.c       | 138 ++++++++++++++++
>  4 files changed, 358 insertions(+), 1 deletion(-)
>  create mode 100644 tools/testing/selftests/bpf/prog_tests/linked_gotox.c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox1.c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox2.c
> 
> diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
> index 84f12e9a008..8c9ef71c1e0 100644
> --- a/tools/testing/selftests/bpf/Makefile.skel
> +++ b/tools/testing/selftests/bpf/Makefile.skel
> @@ -29,7 +29,8 @@ LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
>  		test_usdt.skel.h tracing_multi.skel.h			\
>  		tracing_multi_module.skel.h				\
>  		tracing_multi_intersect.skel.h				\
> -		tracing_multi_session.skel.h
> +		tracing_multi_session.skel.h				\
> +		linked_gotox.skel.h
>  
>  LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
>  	core_kern.c core_kern_overflow.c test_ringbuf.c			\
> @@ -51,6 +52,7 @@ linked_funcs.skel.h-deps := linked_funcs1.bpf.o linked_funcs2.bpf.o
>  linked_vars.skel.h-deps := linked_vars1.bpf.o linked_vars2.bpf.o
>  linked_maps.skel.h-deps := linked_maps1.bpf.o linked_maps2.bpf.o
>  linked_arena.skel.h-deps := linked_arena1.bpf.o linked_arena2.bpf.o
> +linked_gotox.skel.h-deps := linked_gotox1.bpf.o linked_gotox2.bpf.o
>  # In the subskeleton case, we want the test_subskeleton_lib.subskel.h file
>  # but that's created as a side-effect of the skel.h generation.
>  test_subskeleton.skel.h-deps := test_subskeleton_lib2.bpf.o test_subskeleton_lib.bpf.o test_subskeleton.bpf.o
> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_gotox.c b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
> new file mode 100644
> index 00000000000..09f84602011
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
> @@ -0,0 +1,64 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <test_progs.h>
> +#include "linked_gotox.skel.h"
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +/* What case x of switch n in progs/linked_gotox[12].c computes */
> +static __u64 expected(__u64 x, __u64 y, int n)
> +{
> +	if (x >= 16)
> +		return n;
> +	switch (x % 4) {
> +	case 0:
> +		return y * (x + 3 + n);
> +	case 1:
> +		return y ^ (0x11 * x + n);
> +	case 2:
> +		return y + 31 * x + n;
> +	default:
> +		return y << (x % 5 + n);
> +	}
> +}
> +
> +static void run(struct bpf_program *prog, struct jt_ctx *ctx)
> +{
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		    .ctx_in = ctx,
> +		    .ctx_size_in = sizeof(*ctx),
> +	);
> +
> +	ASSERT_OK(bpf_prog_test_run_opts(bpf_program__fd(prog), &topts), "test_run");
> +}
> +
> +void test_linked_gotox(void)
> +{
> +	struct jt_ctx ctx = { .y = 0x1234 };
> +	struct linked_gotox *skel;
> +
> +	skel = linked_gotox__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
> +		return;
> +
> +	if (skel->data->skip) {
> +		test__skip();
> +		goto out;
> +	}
> +
> +	for (ctx.x = 0; ctx.x <= 16; ctx.x++) {
> +		run(skel->progs.jt_prog1, &ctx);
> +		ASSERT_EQ(skel->bss->ret1, expected(ctx.x, ctx.y, 1), "ret1");
> +		run(skel->progs.jt_sub_prog1, &ctx);
> +		ASSERT_EQ(skel->bss->ret2, expected(ctx.x, ctx.y, 2), "ret2");
> +		run(skel->progs.jt_prog2, &ctx);
> +		ASSERT_EQ(skel->bss->ret3, expected(ctx.x, ctx.y, 3), "ret3");
> +		run(skel->progs.jt_sub_prog2, &ctx);
> +		ASSERT_EQ(skel->bss->ret4, expected(ctx.x, ctx.y, 4), "ret4");
> +	}
> +out:
> +	linked_gotox__destroy(skel);
> +}
> diff --git a/tools/testing/selftests/bpf/progs/linked_gotox1.c b/tools/testing/selftests/bpf/progs/linked_gotox1.c
> new file mode 100644
> index 00000000000..bd007b60986
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/linked_gotox1.c
> @@ -0,0 +1,153 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include "vmlinux.h"
> +#include <bpf/bpf_helpers.h>
> +
> +/*
> + * Each file has a switch in a program and one in a subprogram in .text. With
> + * clang >= 22 and -mcpu=v4 each becomes a jump table. When the two files are
> + * linked, the code of the second one comes after the code of the first one,
> + * so its jump tables have to be adjusted too.
> + */
> +
> +#ifdef __BPF_FEATURE_GOTOX
> +__u64 skip SEC(".data") = 0;
> +#else
> +__u64 skip = 1;
> +#endif
> +
> +__u64 ret1;
> +__u64 ret2;
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +static __noinline __u64 jt_sub1(__u64 x, __u64 y)
> +{
> +	__u64 r;
> +
> +	switch (x) {
> +	case 0:
> +		r = y * 5;
> +		break;
> +	case 1:
> +		r = y ^ 19;
> +		break;
> +	case 2:
> +		r = y + 64;
> +		break;
> +	case 3:
> +		r = y << 5;
> +		break;
> +	case 4:
> +		r = y * 9;
> +		break;
> +	case 5:
> +		r = y ^ 87;
> +		break;
> +	case 6:
> +		r = y + 188;
> +		break;
> +	case 7:
> +		r = y << 4;
> +		break;
> +	case 8:
> +		r = y * 13;
> +		break;
> +	case 9:
> +		r = y ^ 155;
> +		break;
> +	case 10:
> +		r = y + 312;
> +		break;
> +	case 11:
> +		r = y << 3;
> +		break;
> +	case 12:
> +		r = y * 17;
> +		break;
> +	case 13:
> +		r = y ^ 223;
> +		break;
> +	case 14:
> +		r = y + 436;
> +		break;
> +	case 15:
> +		r = y << 2;
> +		break;
> +	default:
> +		r = 2;
> +		break;
> +	}
> +	return r;
> +}
> +
> +SEC("syscall")
> +int jt_prog1(struct jt_ctx *ctx)
> +{
> +	switch (ctx->x) {
> +	case 0:
> +		ret1 = ctx->y * 4;
> +		break;
> +	case 1:
> +		ret1 = ctx->y ^ 18;
> +		break;
> +	case 2:
> +		ret1 = ctx->y + 63;
> +		break;
> +	case 3:
> +		ret1 = ctx->y << 4;
> +		break;
> +	case 4:
> +		ret1 = ctx->y * 8;
> +		break;
> +	case 5:
> +		ret1 = ctx->y ^ 86;
> +		break;
> +	case 6:
> +		ret1 = ctx->y + 187;
> +		break;
> +	case 7:
> +		ret1 = ctx->y << 3;
> +		break;
> +	case 8:
> +		ret1 = ctx->y * 12;
> +		break;
> +	case 9:
> +		ret1 = ctx->y ^ 154;
> +		break;
> +	case 10:
> +		ret1 = ctx->y + 311;
> +		break;
> +	case 11:
> +		ret1 = ctx->y << 2;
> +		break;
> +	case 12:
> +		ret1 = ctx->y * 16;
> +		break;
> +	case 13:
> +		ret1 = ctx->y ^ 222;
> +		break;
> +	case 14:
> +		ret1 = ctx->y + 435;
> +		break;
> +	case 15:
> +		ret1 = ctx->y << 1;
> +		break;
> +	default:
> +		ret1 = 1;
> +		break;
> +	}
> +	return 0;
> +}
> +
> +SEC("syscall")
> +int jt_sub_prog1(struct jt_ctx *ctx)
> +{
> +	ret2 = jt_sub1(ctx->x, ctx->y);
> +	return 0;
> +}
> +
> +char _license[] SEC("license") = "GPL";
> diff --git a/tools/testing/selftests/bpf/progs/linked_gotox2.c b/tools/testing/selftests/bpf/progs/linked_gotox2.c
> new file mode 100644
> index 00000000000..9846c2251ea
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/linked_gotox2.c
> @@ -0,0 +1,138 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include "vmlinux.h"
> +#include <bpf/bpf_helpers.h>
> +
> +__u64 ret3;
> +__u64 ret4;
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +static __noinline __u64 jt_sub2(__u64 x, __u64 y)
> +{
> +	__u64 r;
> +
> +	switch (x) {
> +	case 0:
> +		r = y * 7;
> +		break;
> +	case 1:
> +		r = y ^ 21;
> +		break;
> +	case 2:
> +		r = y + 66;
> +		break;
> +	case 3:
> +		r = y << 7;
> +		break;
> +	case 4:
> +		r = y * 11;
> +		break;
> +	case 5:
> +		r = y ^ 89;
> +		break;
> +	case 6:
> +		r = y + 190;
> +		break;
> +	case 7:
> +		r = y << 6;
> +		break;
> +	case 8:
> +		r = y * 15;
> +		break;
> +	case 9:
> +		r = y ^ 157;
> +		break;
> +	case 10:
> +		r = y + 314;
> +		break;
> +	case 11:
> +		r = y << 5;
> +		break;
> +	case 12:
> +		r = y * 19;
> +		break;
> +	case 13:
> +		r = y ^ 225;
> +		break;
> +	case 14:
> +		r = y + 438;
> +		break;
> +	case 15:
> +		r = y << 4;
> +		break;
> +	default:
> +		r = 4;
> +		break;
> +	}
> +	return r;
> +}
> +
> +SEC("syscall")
> +int jt_prog2(struct jt_ctx *ctx)
> +{
> +	switch (ctx->x) {
> +	case 0:
> +		ret3 = ctx->y * 6;
> +		break;
> +	case 1:
> +		ret3 = ctx->y ^ 20;
> +		break;
> +	case 2:
> +		ret3 = ctx->y + 65;
> +		break;
> +	case 3:
> +		ret3 = ctx->y << 6;
> +		break;
> +	case 4:
> +		ret3 = ctx->y * 10;
> +		break;
> +	case 5:
> +		ret3 = ctx->y ^ 88;
> +		break;
> +	case 6:
> +		ret3 = ctx->y + 189;
> +		break;
> +	case 7:
> +		ret3 = ctx->y << 5;
> +		break;
> +	case 8:
> +		ret3 = ctx->y * 14;
> +		break;
> +	case 9:
> +		ret3 = ctx->y ^ 156;
> +		break;
> +	case 10:
> +		ret3 = ctx->y + 313;
> +		break;
> +	case 11:
> +		ret3 = ctx->y << 4;
> +		break;
> +	case 12:
> +		ret3 = ctx->y * 18;
> +		break;
> +	case 13:
> +		ret3 = ctx->y ^ 224;
> +		break;
> +	case 14:
> +		ret3 = ctx->y + 437;
> +		break;
> +	case 15:
> +		ret3 = ctx->y << 3;
> +		break;
> +	default:
> +		ret3 = 3;
> +		break;
> +	}
> +	return 0;
> +}

All these switches occupy too much space. You have the expected() which
follows a pattern, reuse it in macros to define code.  Something along

#define CASE(ret, base, Y, random)
  // what you have in expected above:
  case base: ...
  case base+1: ...
  case base+2: ...
  case base+3: ...

#define SWITCH(ret, X, Y)
  switch(X) {
     CASE(ret, 0, Y, ...);
     CASE(ret, 4, Y, ...);
     CASE(ret, 8, Y, ...);
     CASE(ret, 12, Y, ...);
     default:
      ...
  }

then each function can use SWITCH() with proper parameters.

> +SEC("syscall")
> +int jt_sub_prog2(struct jt_ctx *ctx)
> +{
> +	ret4 = jt_sub2(ctx->x, ctx->y);
> +	return 0;
> +}
> -- 
> 2.53.0
