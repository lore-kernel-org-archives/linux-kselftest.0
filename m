Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193008;
	b=lpOTynsWPrbv+YkeGWVhz/PKHK2GHZzAZ4Y5Tg3xdmElU19vQgg3/+tS5g7GxsOzwgYl
	 O2Ey8FEjMsdID66aUZgeQoM9JYnp5zmywFXrLXmu/VQpqcV6hZT3GGmZs0e8peTXTZ4qM
	 VNmqlR0UF4gYwBODVdDvAkVZnSx2YAyD6peT5KkiI759G2vUbz4L+zjCmS+1nnynU7E7D
	 VZHRr6jOy2MziMgnxpVcCuK3A7b3fooA+FiJzXODGDMob4Gxb8lKG8c/8jeER/pD0gGGd
	 x/b55qevWLATVCqE4NlBV0aaARd153dVaQUffI2/kQthBeaJWPzqDmnZYrt+3yrgpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FW4Y7N77+kYd7Vdm/bwVaM5OI0QyleZO4aneNACjaXk=;
	b=4Vadf2+XdYwSj/ELvRVatUYVVB/b+zLAT9sPQNmciCG5yAAKvCb1Zb4BfIw2SH8s8C8b
	 hxkLlQkG2y+vAeTxdI+6jOEAVjmR9u780lcgc4UUJKa5B7YqZgEduW1IOBGK/NlRydE3i
	 nqMF13/VyWPihHs6MBQSFcd5gER9REO4Lw6boYmAvaRxxbbPMLH3utXFQMb0FC/+G29ti
	 Kgz41JQ3Jth0KEq1F507Tx2KhCFydXjz6mTncLsZZ9JJBaEIqrFkFU6I1kZIyRP7x70lv
	 P2sTCo/EZUIFGMLlP0hRZ9MnoJOhPGaSJRMSk+Eep1GTpB8u0otp4bhK0urvypKYMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmQa3mOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FE8606A31D
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 20:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmQa3mOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3381F01565;
	Sun, 13 Dec 2026 20:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193007;
	bh=FW4Y7N77+kYd7Vdm/bwVaM5OI0QyleZO4aneNACjaXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmQa3mOcD4G0kHfJ2Wr3AsIhQSZGC8+wL6cOQ9KZpF+zru9b1eCvN1V2mUxPF9d//
	 HlduXg7LSMjKB3hGPpK7Ii+uSylcxHstyWtJ2ToeCYpV/eTXgBswYN6b0EX9rinitv
	 egOM3/zpAVtaroTqbhA4/ywQNIN4tFF3D3VX/iGuZvW7PqU3GzqQc4tWVdY5Cyrqvt
	 gq1f+82fJh3PuLahlW2oVYExQ9A0BoohH1qZ9QxbV+oDHadzX5jnA7x0XNYhwRfsuZ
	 QFxZ61Fp5iQdTHd/n4fM8Swf9KE79p6+C6D4CKdGgKZznhsuZXCBSNUBCGJJ7Yx6sT
	 xCRyqe8bcPSXw==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	shuah@kernel.org,
	Long Wei <longwei27@huawei.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	broonie@kernel.org,
	kevin.brodsky@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	hewenliang4@huawei.com
Subject: Re: [PATCH] selftests/arm64: signal: fix inverted feature mask in diagnostics
Date: Sun, 13 Dec 2026 20:15:42 +0000
Message-ID: <179717327784.1220835.15506589780180184584.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261114081013.964933-1-longwei27@huawei.com>
References: <20261114081013.964933-1-longwei27@huawei.com>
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

On Sat, 14 Nov 2026 16:10:13 +0800, Long Wei wrote:
> When a testcase is skipped because an incompatible CPU feature is
> present, test_init() reports the feature set with:
> 
>         feats_incompatible & ~feats_supported
> 
> That is the set of incompatible features which are *not* supported,
> i.e. always empty, instead of the incompatible features which actually
> triggered the skip.  As a result the diagnostic prints an empty list and
> gives no hint about why the test was skipped.
> 
> [...]

Applied to arm64 (for-next/selftests), thanks!

[1/1] selftests/arm64: signal: fix inverted feature mask in diagnostics
      https://git.kernel.org/arm64/c/a324c2911f8b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
