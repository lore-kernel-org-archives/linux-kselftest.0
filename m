Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850306;
	b=szv/gB+6AtPHDpYX5WyZgOPLJBx7AuEj/1AkY66Cfm9vvAM/4+r0lHeEvIcT+VQGAFx1
	 P5W/v4panwxUOE9BC51+KIkQhTnw5P/rjut66DWK+236gWLqFVX+ZynBQ6quB2njdsefC
	 6imes1P6H0Fx6xqL9CySEicUzVNkZPzW4UuoQMhdHR1zBv1FZq+TbxQyJWsWycgkpyEnr
	 epAUEmM7Z39iUyTxwxbZqiq9whLg9TAMk9xIH8gKOkL+hHE2Q6X4AbxRZXeYtHbdqsSwk
	 Lm7/4oOBgxzhPxG1BDnMizGd/PHNapHf8T7JPu/ZsZb2KZQe7GVsIyMabFKW4MyduOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850306;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6qrVFer3vdS+PX2lHh4yvbgGAIB8nbZXRK7/78nZLk0=;
	b=iUjJXShE3kYWqG/0fLhwa2Lyy0sIYBO0GPWXjNGvOLUYX+lTA6h0b3YhRMvykCKmemiW
	 MoqF6g7byTLelNen9xtx8hQ41e3NCNcM7YHF1J7JPnDPb5Xu8+uYL9N4GyYqVmpAkepaW
	 sQDh7GR2IpnVq+9fLDqQ5KRiRsHT+B9SoPPSCi8oP2hkx3cWIfmSctKdSVZf0Gg53OClJ
	 T4NnzzcEsNsdD8nN+WqbcN6PI+5SQXYvQpoghf+iYimk8OvVyhRjqspXkWDOrz7ncJhNC
	 ojaYcKKOz9L3s/LUlTmDbd0TEeQXYdoHIBcevMRHQeCaOCiLjyMOLT2rH+enzkll9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u7KK9onc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C871606A31A;
	Mon, 21 Dec 2026 10:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C871606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u7KK9onc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 379931576;
	Mon, 21 Dec 2026 02:51:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C81883F85F;
	Mon, 21 Dec 2026 02:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797850304; bh=NA9HvGq9+fyLlu+YVr3xUTGBg5gNl60eFl0+i8xE8z8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=u7KK9oncFQDD4FK7wVuvz9bYyS9Hdm8kpsxnlbvadK7LzzbNj0zQTfwjLD6/7rldA
	 ZeSf4EMfE71HloWjWceDWLbaXN4tpRopmCwt3rN7zsJvrIFdtXq4Ms3gvUn7EgKWpF
	 3ttEJYx3wPLGSt1FZuh1cHH0BOZDeSjjmtfF+r1k=
Date: Mon, 21 Dec 2026 10:51:40 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	kees@kernel.org, shuah@kernel.org, maz@kernel.org,
	thomas.weissschuh@linutronix.de, ebiggers@kernel.org,
	tglx@kernel.org, kmal@cock.li, yeoreum.yun@arm.com,
	linusw@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aykEvEICbfwhYOU0@e129823.arm.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <20261221070607.1793569-2-ruanjinjie@huawei.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221070607.1793569-2-ruanjinjie@huawei.com>

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Mon, Dec 21, 2026 at 03:06:06PM +0800, Jinjie Ruan wrote:
> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> userspace-specified address range to a signal handler. Returning from
> a signal while SUD is active executes a syscall from the signal
> trampoline, which SUD must not intercept: with a locked selector this
> recurses infinitely into the signal handler. arm64 therefore needs an
> implementation of arch_syscall_is_vdso_sigreturn() that excludes these
> sigreturn syscalls from dispatch.
> 
> For native 64-bit tasks, match the current PC against the 'svc #0'
> instruction in the vDSO sigreturn trampoline and expose its address
> through the VDSO_sigreturn_landing_pad symbol. For COMPAT tasks, match
> any PC in the dedicated sigpage range, since compat signal handlers
> return through that page rather than the vDSO.
> 
> Select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH to enable SUD on arm64.
> 
> Suggested-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> Suggested-by: Kevin Brodsky <kevin.brodsky@arm.com>
> Suggested-by: kemal <kmal@cock.li>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> ---
>  arch/arm64/Kconfig                 |  1 +
>  arch/arm64/include/asm/elf.h       |  1 +
>  arch/arm64/kernel/vdso.c           | 16 ++++++++++++++++
>  arch/arm64/kernel/vdso/sigreturn.S |  1 +
>  arch/arm64/kernel/vdso/vdso.lds.S  |  1 +
>  5 files changed, 20 insertions(+)
> 
> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 860d8ae035de..9d8c699ba34f 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -87,6 +87,7 @@ config ARM64
>  	select ARCH_SUPPORTS_SCHED_SMT
>  	select ARCH_SUPPORTS_SCHED_CLUSTER
>  	select ARCH_SUPPORTS_SCHED_MC
> +	select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH
>  	select ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
>  	select ARCH_WANT_COMPAT_IPC_PARSE_VERSION if COMPAT
>  	select ARCH_WANT_DEFAULT_BPF_JIT
> diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
> index 5a0bd3d38b1a..a9a9a32f584b 100644
> --- a/arch/arm64/include/asm/elf.h
> +++ b/arch/arm64/include/asm/elf.h
> @@ -281,6 +281,7 @@ static inline int arch_check_elf(void *ehdr, bool has_interp,
>  	return 0;
>  }
>  
> +extern bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs);
>  #endif /* !__ASSEMBLER__ */
>  
>  #endif
> diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
> index 50596dab23f9..315f86fc902e 100644
> --- a/arch/arm64/kernel/vdso.c
> +++ b/arch/arm64/kernel/vdso.c
> @@ -342,3 +342,19 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
>  
>  	return ret;
>  }
> +
> +bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs)
> +{
> +	unsigned long landing_pad;
> +
> +#ifdef CONFIG_COMPAT
> +	if (is_compat_task()) {
> +		unsigned long sigpage = (unsigned long)current->mm->context.sigpage;
> +
> +		return regs->pc >= sigpage && regs->pc < (sigpage + PAGE_SIZE);
> +	}
> +#endif
> +	landing_pad = (unsigned long)VDSO_SYMBOL(current->mm->context.vdso, sigreturn_landing_pad);
> +
> +	return regs->pc == landing_pad;
> +}
> diff --git a/arch/arm64/kernel/vdso/sigreturn.S b/arch/arm64/kernel/vdso/sigreturn.S
> index 0e18729abc3b..8d2d413ff45e 100644
> --- a/arch/arm64/kernel/vdso/sigreturn.S
> +++ b/arch/arm64/kernel/vdso/sigreturn.S
> @@ -73,6 +73,7 @@ SYM_CODE_START(__kernel_rt_sigreturn)
>  	mov	x8, #__NR_rt_sigreturn
>  //	PLEASE DO NOT MODIFY
>  	svc	#0
> +	SYM_INNER_LABEL(__sigreturn_landing_pad, SYM_L_GLOBAL)
>  //	PLEASE DO NOT MODIFY
>  //	.cfi_endproc
>  SYM_CODE_END(__kernel_rt_sigreturn)
> diff --git a/arch/arm64/kernel/vdso/vdso.lds.S b/arch/arm64/kernel/vdso/vdso.lds.S
> index 6334ca0a7673..9b10c07fbf13 100644
> --- a/arch/arm64/kernel/vdso/vdso.lds.S
> +++ b/arch/arm64/kernel/vdso/vdso.lds.S
> @@ -111,3 +111,4 @@ VERSION
>   * Make the sigreturn code visible to the kernel.
>   */
>  VDSO_sigtramp		= __kernel_rt_sigreturn;
> +VDSO_sigreturn_landing_pad	= __sigreturn_landing_pad;
> -- 
> 2.34.1
> 

-- 
Sincerely,
Yeoreum Yun
