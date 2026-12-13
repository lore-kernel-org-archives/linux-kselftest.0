Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168210;
	b=w38tb6yIL/ASaYzh23TiNS9sYkVByrAnD7NroGo5aAVnrog202I51s/OwbPKRXVTqkkO
	 izoNwaaigr1SgUy2GZHXvGk/qiuHQMnQUgBtLDQUpdAzvclINBgT434Jn/EZPvCrVH6gc
	 MOiuw1o1w+E1UhlUAwABt5ZHYNKkBuVfhjuupn3aJ2FkfLDsCG7YLUcduRX8VrmDSDd3S
	 SqN2zbILGjyqBluyM4BuROkXTHGKl7QvgiZEM1axSLhfy17Ye7szCm3m8jaBL42W1+T9t
	 RNkFhOTNuAKWz4pJh6bgKpJp40HnsHysQ8KDlz4pncDQYW0GwQrQeKdOOHJHgQO6qDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HZgstSHW5r1zc5dlVmSVrhXpB92DimThf9j5g9SzWbI=;
	b=XpnXpHOQDDPqJx1bCh7pv4pN5mF5lQf4uMu6mfuZ7t3CcAV3h73652Ep4ponD8HglDQ7
	 Fh/uktAxdcIn4YPiXBTNS9TSq35NvSQX8DcbPfGogFKmmXYh6mtqTlLSBaykpG39qAgGw
	 vtwALsuuks7O0F9+sZ/4hlvnCrfYPcHZNy9Wb8dwDgP0pQARlylDBVfY6COrWhxk6+RFG
	 fb1udesqVtMutAOm0pj8UAIzrzMJL0gCVySiLx+LbEbMnnkO95A2zgvp8DBGdjDxc0SSP
	 dcK6QkW8K8eKutFvHlVm8Mute41nHWJAguwGvqUFSQjrPHTlY7SDmwkLecG29WPgw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2C6jCHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAB7606A331;
	Sun, 13 Dec 2026 13:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2C6jCHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E861F01562;
	Sun, 13 Dec 2026 13:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168210;
	bh=HZgstSHW5r1zc5dlVmSVrhXpB92DimThf9j5g9SzWbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2C6jCHzce0eUpo6nr3/LrxNnJW4jgxqkvGN1U0bXkqlQVYZPZ9VdF+6QJ5WU1uUp
	 jacKSsej9VN6wmcGORCNDGecUh+pEZNCZ5IGrxgCDbpA9uvbz96JWiFXLW0ubeAT/n
	 EjSR053SX7wOqODOiX82MijhpVYII/ErrrLpJjMFb2ae6osObSuzYm/AfaodBFQXtw
	 ihyhLWtYqkxrJzoDeuz2p4SBiov0rRDaRF7vILRvgpB1CEn2UMBLb7Rs8xuOjJGo57
	 kIqTWYhiTvZaXxORNZhaJHgbZFLpQ8e1TvsZTYChwLuGkqYGQZ983GFkUvLLsp5Pke
	 J0VwBPBvQy/ig==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Kevin Brodsky <kevin.brodsky@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Add test for atomic uaccess with permission overlay
Date: Sun, 13 Dec 2026 13:22:42 +0000
Message-ID: <179711338101.3161546.933059477615204375.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-poe_futex-v3-0-0baeb0aee0d9@arm.com>
References: <20261119-poe_futex-v3-0-0baeb0aee0d9@arm.com>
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

On Thu, 19 Nov 2026 10:56:17 +0000, Kevin Brodsky wrote:
> POE is not currently enabled at EL1, but my series [1] protecting
> page tables does exactly that, and it has revealed an interesting
> issue.
> 
> Regular uaccess uses unprivileged loads/stores, which have overlays
> applied and are checked against the user's POR_EL0 as intended (same
> restrictions as when accessing memory from userspace). In some
> cases, such as atomic operations when FEAT_LSUI isn't available, we
> need to use privileged L/S with PAN disabled instead; overlays are
> not applied in that case.
> 
> [...]

Applied comment addition to arm64 (for-next/misc), thanks!

[1/2] arm64: mm: Add note about overlays in PIE_EL1
      https://git.kernel.org/arm64/c/893e395ded8a

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
