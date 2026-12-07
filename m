Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=xPPb2y69Nbl5ceoBcjK5yAq9vT3NOh47/rcVGa+/D24YI7pX0mTNJjr989C3o4GxKkgP
	 8g15dlJEC8c47dr6MyFrNxTEx8GYfJfekhVtwtEp8zvv4zuDN2yWn37VibQpMR/nnr6AM
	 TKWxhcO3a5+DgCRN340tc9RTHVrFunVbbIpVi0FBi2hEa3DK33KI/Z+DV/NpZs2UO/ype
	 jFoItlKfOm473A+pVqtwQE1AhUmkOwAmFc1IdKYAdhQJ1aygciCkpHJMG7gEVwxVGs+EU
	 HgfL5xDR5Kda0p/08bD0Xh2fPuX2OQG5jASJX+kHOmdJcHouwg9/BWe/z0gTktNaTsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=euZnNCkPyUYkYqULI669qwkxESXFuDnEsBKU9REC/8681CHYBn5J1OG/HC7EjlS+sVy9
	 zRiPPANtSS3d1LCEwIp7/oMpaLfQmbA92GdYf+HiYVdNZfcSx5zuXpSYr6vaNmxXeuG/c
	 Ko4Ue6SAxDWzTrI4MUR4Q8K7ASM71iv9txuAH7aeiQovwhKiVghAap9SDZq2mEX+1BW5/
	 2P8fTfGQT3b/fqz28LEvw/7NdRs9rPXjzVp/iUmQszKmOyiJvzmSsCleFFguEBa6CttcR
	 2il/UOz6GoMZYi6s1r1qr5CVZ19UD/R1QLcm3UWLGNgxXcbkQQ8UqbnqKJp5aHDPPcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B62F606A335
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B62F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so35911cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=Xu7+shoTN3K+t8FPcuBj2ckMd/bu523V/QVZQsF7Yf8rfAQn7dwrO7PwLSj+9G2kJj
         YS01ScXog/VUPisqJl7ijvBeqgCv2NhfGaUx0nVOfIsv+q+YX1JJxTl3kxUO2LSZl/uC
         OA6CNyg1NOvT/7yIgPchMarP5aylJr7RmudYmDxxMfnZgIMEvBEyYVkStSsvzfw3Vl4J
         lwc9+tg4orNMDb7V3hqSwJLNOLyTJ1epV1urBNNu6DzFWnU3XxU1rj9I+QfooB3+bfIu
         kyTssMBmFwuIqxBKzmV0K5JOJpddlQanSsYlcwkDBnGtRZuNSYmMB4fqXxTdLzjE7zQg
         XHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=/X+fEGoag47dsngBdDio4X35h0deVhIcfSV8MiAPemU=;
        b=DeKD1o7fhZOndLnPiXsSJtqW5kLfV5VVjw1+btBNia3v6pvbsyGZZVIZQE0eghl/tU
         67fTnfoXUKg9V7zPWTX0hfrdeCePwVkg7mUATuDrE3go2rDnNB8LaA/ua+0gv7MkIVfL
         3weFRfFcKvgy+Pngty8K6KNDqzH4VHiHu83k20zaZLfjty93rSJwara/coQtrlkpof8c
         wcFIMyVVmEh5E5tlPQLWcWOW04knr2W5i8CpoFEuFmulzq3rCagG4H/mQgenoDK0UkEH
         udsqXslObjlwzi3VCHqFbDAZ8BiCWvxyhWiGNCvxKiXiWOA93oJ3x178xMf3bV8iyMtQ
         KkdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=Ao5pWiwYRaMPqmSZQLZja1hVgdj7jvW+fBnKq3kyF1Z8zJx7iFbLJJpOoZHDEYwSQp
         SuPoK+VTe0gwDsokgjib1ZRxt4cuBMyPAQS+8dc19bqTxiVfjNtwegCqwLCyrcPB7Q5V
         Dvfxhv+IkvLdSRj62noM44ymYQh9jBxUT1ctJwNbB3JDYiUQXcamkrkVPpWhgRHGF8WU
         TV5wnzT1Io9d+wtNi8lKEHMvpShGHI9fSnfxQCxtICq6clJzlOIni6pY+j2ExrWJ0k0x
         V6TMx+ZV/XEDq//zIKi8tGzA9GJdTPP3RXyhxznfXI4h6zMivvfhUAi8Ye+u8h+81K3T
         /OAw==
X-Forwarded-Encrypted: i=1; AL+hErEC/2wrEi85RHMCALANMIpvoDiEA6JZaFwnx/9TaqUpoMqhIylniAVNSr3/kQV1hIf4+zJ38YQvZNxmNVw29sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ddXm6mr0QlA7WJuXLXsfVwmIoowQFPfWKOEGbiAZpCtmxyaAm
	Rcsl+mRU0zUW1qIAE8iqdI09ne5VqXBZA0KkOSydxyWUzzkJZylONxyHX6BXqgB0vufleqSrTtB
	KsMm4aFj1sXFpBFCoigtjiu8jkNiyTKoA9CGBg/Rr
X-Gm-Gg: AZFdTZcJ0uaK4Rvu+/2LyJLBXRS8dZNDVDvbcEVwdiKy75b2S0TGkjySMOHc1aAgbk0
	MyCE6sLRW5BhmlO5fvUwY3MWLD3m5MkzUY1SrXO8ZL7VvePXQvTwfSDYeBG0ujGV0nBgqeiQBp0
	h22bwvlOGormJGzXnxsiuoLmyMph1qrI6ic/bYfq8c8TOsfzFuPacZRYOd8EyrnW/yhTa1N2YS5
	NX8QMqTYuObt6YuC7U6kw44FNn3bf2bR3G640J4OGLott+wvGVydGuLWCBffuVvw0ffKJ0yE1OF
	WWKqIvTQOBuOz0gFd1s5Znej5oTXf7hmJtQ2xIhhOBWqHygQZQOqovOrJH5v1maK2fsKY4MlWXY
	v5nT9kmI7/xUXUoFcyfrRTXvOFw0QTyAoje0M+sMrSbc2h3jHnK5ALqjg7HGOTVvGmWQ=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
