Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851993;
	b=P3weFi/24f0RYQq3Hl4eAeZtkqkUP21nYeoMxo4JxPfctJxanSSbSIwiWKRwovFIAR6V
	 XWZY3AYMpdB8sUnypH523dVAluCI9kMn6HwdQ9Am3rCm0JH/BVOGTBNFBlvtzi/WV/7Wo
	 E2zdn3QLNQZuNi04cwAbpL1b/VJbIhgvGK6NZb8EWaarpRhteifworfSpdcqpRfn+zBrd
	 cjkN2Z6zM9yYpo9ByFsgsjtyL9LlV3nPkwvz0/5kMMjhAEsjBT2gDZiBKZhv86BKUb2cM
	 WywHOE8YTRq01bBwdKMfglxJ+mJAJrKyiJ/LzbnB2nbo+Y5+Lp+n+PBtLwkOLtMRBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851993;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=;
	b=gNK51hzrSIMx2MbvZK0qNsuU7jsgE9bYt2Ow035dmShEzQsib3kkdpMWYNrE5ZXjLcYj
	 FvFtAjZRfoNIdT1nR/DCtFlrS4FcLL+h4p5GxHWfM8kN0YNBxF+RiLl6Xn8LZgu3NBZI4
	 AYwJgxdOyQ5VuQNL8P+t8HWVWqB4FXybtcR+lIUATGl6ksIq0Rc+qQeTTsMIupQUrYvUk
	 HQq7vgTBo5WsEIEAtdLq+6Awry/Jvprv69sKtGo0chantl92+C4IZMWJ0AlJ3G00VMQqS
	 /a2H4Y+tbktTr1LP7ljhXrpMpBUY/u9tMxQcmcgGnVqmctPZeq9AcXfkN+gGXJq8ObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjcPqdRu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29C9606A31A;
	Mon, 21 Dec 2026 11:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjcPqdRu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB691F000D9;
	Mon, 21 Dec 2026 11:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851993;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CjcPqdRu+aCzBf5GBY2S0St9c52K6TDO5qTVLHg5y/1bcpggM8Z5Z2iMFlJ+kOFpJ
	 4Z89OQGyRl9v6BPrdyRlIxOEMpIfgcxuCZQHEeJmNae5imhfhf5H1MvTl+jxv6/X8J
	 cEio9dq3aEGuIx/icM2Zdm4FkoUAoBxuJQgtL4q9Z2iKXT//yELhyb4E6JQmqUcKNF
	 P2A/N+kUsjdqQgqZfTRtEY6fIpvsBldiLSwcAoTTlqBMfu2WZojXC4AMuEbRDHVTch
	 2Nuz3JXqtORW9J2qM2yzkd6jW1mdt8PwLEQChA3FA16Q3IKTN9JBn5s4mDdfC6M/wr
	 IALyGakvzOIog==
Date: Mon, 21 Dec 2026 11:19:46 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aykLUq5PNfLitGn2@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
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
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>

On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> userspace-specified address range to a signal handler.  Returning from a
> signal while SUD is active executes the sigreturn syscall from the signal
> trampoline, which must not be dispatched; with a locked selector this
> recurses infinitely into the handler.

... but why? This thing is basically a rootkit in a trenchcoat. Why do
we want it on arm64? The original motivation for x86 was, I believe,
related to running Windows games but we've already got enough craziness
kicking around for that (e.g. broken emulation of split lock atomics)
and so I don't think we should be adding more crap like this for a
use-case that I frankly couldn't care less about.

Will
