Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936257;
	b=24fjVUO9V+WuIT7FBg1XATlYESL3m0Xv21PzJwglAvmx1I3OIC2MtgFZJVNhY9JzuG2d
	 CM741gvBt3etGzCq2fNzXCoZFFcNyPe0Veed/A4sv5oF1KoTjRLgD1BNc++wx5SzGVZFB
	 yrwkM/gXI3VLEs0SGbha8rFB1STlu/lRrAkbFej8r2aMSbjXJqyxVXqloxNZTBPm9TcJV
	 hnbo5jK8m5PoTccIS1zr9FPfw66s6dRpC4S2fu/M6redOUuoLCSxvRpJ+MZU3R5/xzpep
	 XzSBM+vr5OLTIoksrjHDvH5+T1Ygw6Ah8sp3rp2bKzVgSKm5LOnXi3aNUBqKgK8WUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=;
	b=iomBLsNvrUsc+UKy4MJyxMp9LeBB81glhRHtwFKcrYZ8cC5Or1qRz2pDVW+rSFoykxE5
	 tBWEd5vj+ldt+HwlkGTavhAoAhc3X1D16NqZ073lT/eOeLrVFlaP19v8TqogN4N69ueH1
	 PJZcHlC4Aqfd0bRybFEvvInDan42o1R+LHAAnuDe/KB2D4i+QSlCLUanPo/x/lIh4p2xt
	 wZoBmC+WToZurwtWQhUb3LyQAgHWvAZzJP5VRr1A1Lo11mvZi6tk5oDsf1mQdwWM6XP6I
	 cnn2CChETOWMbPGd4BHrKFAo7W7xziqUPEYBiwb8Q/pyVDuH/aIT0Eyw4EGR1GipzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhRncmpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2AE606A333;
	Tue, 22 Dec 2026 10:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhRncmpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C551F000D9;
	Tue, 22 Dec 2026 10:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936257;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dhRncmpeN4vFR/CIyuVsm97I6cx1bGmU2vdK+GQy3Jo8Ee8gOgfIeGo6gk5VYob7J
	 aQOEitnAMBhiTpvAU8mE66K39Jbv9izJodDpOTqPZffhopymL/wH12aYz0PnXhhonD
	 rJFELGeBxRy6t39L2vb9IOZeUGtPcTRUo1oU73bBzYb2aBlkutFd/jmHARpVp4Budx
	 JVVlL4mowXFNSu8XfYE+KuqV8IhyoRlSbEHvLmLhQvy5yQjqZq8s8+e+yZfJ+iGIOR
	 2JVm1C853VNnNFqSzGwR/EHAgTQvoeiRYhWvuBqefNnRrPIqsNow07vrrzuJPSg5WY
	 J6D/BhzK68V0g==
Date: Tue, 22 Dec 2026 10:44:10 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aypUeq1iDFLIDPKA@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>

On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
> 在 2026/12/21 19:19, Will Deacon 写道:
> > On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> >> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> >> userspace-specified address range to a signal handler.  Returning from a
> >> signal while SUD is active executes the sigreturn syscall from the signal
> >> trampoline, which must not be dispatched; with a locked selector this
> >> recurses infinitely into the handler.
> > 
> > ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> > we want it on arm64? The original motivation for x86 was, I believe,
> > related to running Windows games but we've already got enough craziness
> > kicking around for that (e.g. broken emulation of split lock atomics)
> > and so I don't think we should be adding more crap like this for a
> > use-case that I frankly couldn't care less about.
> 
> SUD is not only a Windows-games feature: gVisor's systrap platform uses
> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
> 
> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
> 
> gVisor is a container sandboxing runtime and already supports arm64;
> without SUD, systrap has to fall back to a slower seccomp syscall
> interception path on arm64.

So this is an optimisation for gvisor? Another piece of quality software.
That's not exactly moving the needle for me, sorry.

> The patch does not add a new feature or a new ABI. SUD is already
> provided by the generic kernel code; the patch only implements the arm64
> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
for arm64 and you're adding it. That is the definition of new ABI. One of
the reasons I merged the move to the generic entry code for arm64 was
precisely because it no longer dragged in SUD.

> SUD is per-thread, opt-in and does not grant any privilege beyond what
> the thread already has.

When did I mention privilege? It's about being able to quietly intercept
system calls in a way that can't easily be detected or disabled. I don't
think that's a great feature to have and so I'm against enabling this
for arm64.

Will
