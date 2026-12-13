Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168197;
	b=4lul73fn71aSdEYsFcmB6i8I4akn4AC9bBd/jWjOf9+48uYhYK2wIcTC5hr0wK4nhGHk
	 10c6RFGXfaTZTpnCv1aL9+nBPGjb5Z4iva+Xaa98V52ISaEYJ971Bd9t30fdwRw+UiDHc
	 PgM1sm3ythmoR8No+M+nn6B0WQBBIUZhYsduYgokucbE1pEZgx6w5r82a15efJ+Wy3APW
	 tCkW7XSLntiG+sX1czZPbNBaBSVm8DixO90QmR1i90J6dhopOr9QkC0bocqBPZKIg/e5N
	 IM+yh6qWfuVC8YdLCUU6mZuvtmGYDex+9+biG+Eqpi08dpuCJ91761N6PYnJIulrSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4UfrEOxzjfs3/Dk34IqbZfleRpufMf77fPKci2LBj8s=;
	b=bbb9qR2fSwHRICVI93iW0EuBFHPcJJ4JOA8+JyE/Q0Cg5V+FldcknfcV7q/ehdbOJZcl
	 Ozur/W8gwSqep1UUdxKzB46WpcXBLW+hb3wKtx7KFoEMqvmopZLA6F9z1RTyXaw2f5ixB
	 xj6IxgCt60ZI8gRrqoQeSjUOPEwhuO48ueTCYQKY21JE5gCyyhVeXqHdaCEdvwzjaGsge
	 ZFmlXhzKr5tRumMgd0fOkGVKabpmRvzKDIwzgw/HNQU5UMcG1oR1j83bX6R9HzY3xU8z1
	 teEOOFa1725yM5Mk4D+0gh7PMnVTJZKfGa5YfpJH9+8zUAYu2+1Rxqz5h5sDAD/I7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9vRQpKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C91606A336;
	Sun, 13 Dec 2026 13:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9vRQpKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58301F01562;
	Sun, 13 Dec 2026 13:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168197;
	bh=4UfrEOxzjfs3/Dk34IqbZfleRpufMf77fPKci2LBj8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I9vRQpKeaNPaXZK7k3wPBXLTnzzitDtHSmsnwS4PFdW183ywr3Bc7MeX6UgGx5QeX
	 6tF/YVCkI3nHaDJbPiEiAUQJ6o483nMnR3MXJOv90czDLNlLGEAtbuCHj7JC2suyHQ
	 Ner6wauzEC0lGbszhoE0L8cX7Y5W7m53igM0psteW8m9r9koVW1XACCA71eBDkY/U2
	 k3qhKrdDIaB5cKdX5CV9njPql25tFVmLhPxX8PfpGfPQsBU8hQxRkV9bIJ8T850YWy
	 8FD4EaQifqolnizHqR0GnnQ6ZtlF3i6b4ZWevERgOsjZ2dmT3qigZe1bCLRmiDiNsR
	 ebpEdK2pdD++w==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions with KVM to fp-stress
Date: Sun, 13 Dec 2026 13:22:37 +0000
Message-ID: <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu, 05 Nov 2026 14:01:13 +0000, Mark Brown wrote:
> Presently we don't have any automatic stress testing for the handling of
> floating point save and restore with KVM, nor it's interaction with the
> host's management of the floating point registers.  The majority of the
> focused stress testing has been done by running the existing fp-stress
> selftest on the host, starting a guest and then running fp-stress in
> there too but this has been a manual process rather than something done
> as a matter of routine by CI.
> 
> [...]

Applied first seven to arm64 (for-next/selftests), thanks!

I think kvm already has selftests with a harness for running guest code,
so it feels like we should probably leverage that for the actual
fp-stress extensions. It would be good to hear from the KVM folks (esp
Fuad), either way.

[01/11] kselftest/arm64: Factor Linux syscalls out of asm-utils.S
        https://git.kernel.org/arm64/c/1742b1d3b8b9
[02/11] kselftest/arm64: Factor shared signal handlers out of fp-stress loads
        https://git.kernel.org/arm64/c/359dd9b5ae56
[03/11] kselftest/arm64: Move exit calls out of fp-stress loads
        https://git.kernel.org/arm64/c/4e9670f41353
[04/11] kselftest/arm64: Use exit_error() rather than SIGABRT in fp-stress
        https://git.kernel.org/arm64/c/84c531d0ff57
[05/11] kselftest/arm64: Exit with an error code on data mismatches in fp-stress
        https://git.kernel.org/arm64/c/c96ff99660ad
[06/11] kselftest/arm64: Factor startup code out of fp-stress load programs
        https://git.kernel.org/arm64/c/35a53ed99998
[07/11] kselftest/arm64: Remove the sched_yield()s from the fp-stress loads
        https://git.kernel.org/arm64/c/fffa25ef7a11

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
