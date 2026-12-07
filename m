Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=stQRB/6HdYcClqCcQR/SS5gUwWdlf0vk5GnlDzop2WTyNgjowhe+48zH2W6YHMkkWgdJ
	 JltrY8Nv/N6MCvJbXTmf6QgUz8d1rPWIEpn/xU+e7E/gLypf9owlzxf6j8s3MJaqCBYlp
	 s5S45KOg9Q+8RbpVtpqBRX45KmusEuiBa+umUDxtd67pHJBoTa9WmkjyLJ8V2cHG3VgBg
	 QCECXW8VtNyP7AI7Qhr/bQ2cJroAvMiFMJBTw7bodwURXmGIHwdIGUCjIJjwbPQGlRn5r
	 vqis/xw9dRQsJTjQAnRk36yMdfGjG9GPviVNI6+N5EetQwrheZr1WFgDvkANb6Se6Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=KRkKaOpygq9PcZ9bi1J6cx/V3mwyxSoh4FR9Ixt1Nne4iUI8T0VGWhQ74yZvvgQqiPWF
	 9FmhSDs7INE4DMrZdg6FJB3YHfI2o4ZyML2prXF6Ou538l+QeN0/Qf3YaSCj0ZiTe/yPI
	 oM038xUi98wxvBpvG76aGn9cvGxo5erBEKZfGZ0Vc71XkGSJNc/OHmczDVeOPWOj7VjHl
	 5h01nOjniZMbeUW45rmMKph45h8jjWsrGirKrbybMrre54Pq+cGSHc00ST06gcbx7WB3c
	 ctWUHfu7YMV2BH9RZuo4SkhWPXhq0YshYb+AeL0NIfk9fP43OFiP9PaygjJxisAIINA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570B9606A335
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570B9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so40451cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=UisDz8kHtHROUGEX4AYpsLoqoD/K0P6isDuS5PP15hMZjiCqAP3hY1GSruKgOsCXKB
         Lb9+WjXwZuGwj2GPFUxtYDFq4DnxtTdTZas5QdROdVhBkjVPxF0gDKfYS4g1eMV+w8cF
         4cywpEXUOAjqumApBEmtD27Q0MSwXtC2JUDW6YlgyQuyQWJXoDe54bd6CQ3jTmVxp2q8
         xcIbmZkqmB7QEYEPNHe9o9KiL4co1XMRwKbG0aYTWhRHI3kpRozDMl0cGMRbaiLxgxj+
         xU64Qjd0LqZkpxUr7px4BFbHhGpc/2xznfgATbSbSnXDQUsE1L01zvKS3QrMghJwy++3
         weYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=arD+KaNqFJR/7XX8aFAh94lZOsyc3ON/uF/o094ouCs=;
        b=spgqWbAv2KSor6X0STuicEAlKc5vWhmHoguqmgC33zUbLX1m2L6nVLd7TylD7j1ZVU
         vHVfF2tanjLHVg5l9dH8oHae4QKe9/NdJ3lNnf3SMggDKpJNLuAeeyTZ7CVjz6n6SEpq
         pUfN4d8D091/19iPScyKRxc4C2F5AZMdYI67xp5DMUJpUG/Vua8wJkvkYqggdqgaDjyS
         p7sJxjJu76S+UTwxcuULCQ8nr8AxEBKQ6daJIOjF26KxtUoICUcub+q1Qcf3iZTx9F6J
         t8PuwWldJPOGbxG64fFxZX0tPF0jskzRJWwCCJHmjigsa0DMdjQAyfWJ0eZmYzukTPEz
         gYMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=hBl7QHxoFPPwYMsFy8LPrDoiQ000Tm0jMdFw0Li1OxxPqeY4rvFDSaPzgdLGII9OBE
         N0P48hqDhZIPz2bJuQI3scrLumO2PvyLdfo9CrArD0BvxMPxbdDBNSzMLNAYyIzkc64E
         Vp628wzmRyFrx5obC3QzKsWmSTXNVuPWERGD+EVWf4Vyqr4Ie/MIaObtVquv9p9tx7yH
         OrfH5BTEjEXEZz+aF/xnnU6549IhTKVqbvRO+/BqJK7WScasxtC2ZUayQzFniJOQTAwY
         EqSaBTXQTjNkWgrO0dahW7ga7cZ9URLjbeFCkY7tkwwwWlbpI9RpP1RmqJn0pRzEx4o1
         4SCA==
X-Forwarded-Encrypted: i=1; AL+hErHdP4Z2okcr6iAeI/N5EgSKmyeXDTICgFVcMsMGH6avc/oBXpSEKY4ZyjfbGNddg8ckBdAyPjgSF9sMQpgzuuk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZmKx8LDnQxuigCrKmSfdiZKWopQQQfMn8H1yQsAETJCOj2G6K
	w/nqOPw7ChNO3vdRAEscSLLtSQ+IUmN5baG8Jf0GkKv2JdZOITV4ueTa4lrRWxZ2bzjFa5nw2tb
	16pfuhwmWJpGO+kdLJPbeNjeb1JEfLPpwSy+1hx4x
X-Gm-Gg: AZFdTZeL+JwbHbdTjxvQshF16RWDAcstrMqewuXyI1TOvsJuYiKEbfizAs01/sKtOXR
	NtSpf/mJDpf7ffziNXG6l4z92M8oml2lFwObFGH5clM7G8FxbPghvtH+z89J5Bl3GsWfuGi71+S
	tkE/Vow0kEjThDdQOflZ4sNcUWq+OJn3g3fcWVsMcQ1aqU44bwZEdRsFVjuX+XGdoyk5+lCTbgg
	cV2x9uLNczX3l/y0aU1M+8pcVaMH05p3fzx3+NtrXaRBR+YZPKR7O3+j15xaK0bW357mnHYWQHh
	3E8ninAwIIF2BFZUNxz/9Bb9p3BBRzvF6LcKZYQ1xIKxQNJoOMXllrqBLxwSJ28ni92hQiZCoO2
	SL+FGQdy+YiSf0zJc9xXMzArrR3bxGUsVOTKIEaYKaiYkDRM9SGGSnJPhi6B9T6tdpzE=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
