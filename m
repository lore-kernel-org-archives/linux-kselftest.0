Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168213;
	b=4fz1gBQHbaWBgiSg8M3tiT+vwCfnVYtM8+YOeukvAwIDB5iFsg0Oy4haFbcvcALRCASa
	 J3EKZS2cb+SmL+08lWiAw5hnZQa1I1CWOQ2rE3Fs9nugpmPRXxbGhzz0Eyjqn32RZHzpg
	 RfrRrkO0JWLJf6XdLFo49fnryguzMo6wCwROzLhr/1ZcJTktrAGnCF776HiNYXiOhFYLC
	 KW1CKnI6QdPF0AUFaHYwQJ1PoKyXM/UQK20m4bEP4rtn3ubPmSqem4UOBGg+94sk7pS+c
	 7YxtVq+syhtZv65tIrD5MYpqXJmQwDlfmUee0fhSC7942I9Kw8z3YEKXAz0mWIWfAYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xa7s4FgMcnTmKypNW5Z+39Uhd8o+GUXW7bnWnhC4z3s=;
	b=UyTz/7XoLrwnfIqkLodmNUQP60x5FXsLusH6tfQHVgQEzuyiabBwDK6JcJSLmeLJ+p4+
	 9wMAEx41ve5S2Jp1p4KIth1yi0Iy3K6kmP8oOYZafUaUXpBmzjGrVpNLtLjdY95Qar2FJ
	 K4biwlWLoz9Ow0FA4pK1vUmbBWIhlDEiYhD4EFyFiGYW4fUCKg5nnOMWl6ZKfYAPLoELw
	 vo8q7pfVhbH28K1C4tFIXnHE6wdBMltINDr59wsDkGcnKYPQsfnmgQ9IVEvNrPY7eydui
	 qqx8RXwXnIlmS8dYji9DKduCKEonJhCuolG2FjOCNne3Qxw6PVSQQXETa1OBcYvTStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JT/5wUt2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD97606A336;
	Sun, 13 Dec 2026 13:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT/5wUt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C638D1F0156D;
	Sun, 13 Dec 2026 13:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168213;
	bh=Xa7s4FgMcnTmKypNW5Z+39Uhd8o+GUXW7bnWnhC4z3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JT/5wUt2Xl8KpqSAdFUaYo0GstVGgh7/uXIj8cqcRbCgXLNzlIy7KM+ug70WjS2Hp
	 8fqozluWC6kK6qQdKtPK+3VgXj0cE/kZCiUcR6FUhzfSJcZxLVTe2WnrWMeu9so1aN
	 E8SSIUJE1ZT6pVi25dR6VqPg4eL9TW4wQr+awcZh2jyrp2ei59P4p2J1X87rhR1idQ
	 rR5tDx6z8BrkL11dQc1WeM2XP9of7ALvJxlH+4bsGcXfDFyfKxKrrw8rFIhCqmhhHQ
	 6oljKcS7xB27yKWbcSU/cFhaSMEaUBkAmTY3M8TK6lElpsptli1E0k18k7JwsSY9i6
	 CGMUgZZmZvQdA==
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
Date: Sun, 13 Dec 2026 13:22:43 +0000
Message-ID: <179711346586.3162941.2347505045027959429.b4-ty@kernel.org>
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

Applied new selftest to arm64 (for-next/selftests), thanks!

[2/2] kselftest/arm64: Add test for atomic futex uaccess with POE
      https://git.kernel.org/arm64/c/8883e24372ec

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
