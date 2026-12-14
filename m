Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280680;
	b=a5lOI+zxE76lH6kexwnChBCeg0KPR4pXq0nY3Vb7E+L06OP/6a2AWW41ycsGlWbWwsU/
	 c692eUujG9F6QiOMo1V8NqIwzGdR265+Z0dkF7Q80n12wIvUcAaufJ22EG6k973SwssDZ
	 qHaHmh/VcwFZrwTQoovQo2E9vgQ6V1CZEGn4Y489yMTSJTZuQIRmzkSy/s+PNgrJJNSA+
	 OI5jb7NB0B6KbSHCMUWC3rDAJEBXYVhA6hMhe7rfDE9/StEU9Zal8kbOPDe0fhdk29y+K
	 621k9/MAOG9qRfGlCn8AhtzDvUo0ihQeUV3qfnJnwAdN3OL3RGu9GvjgPcKJlF4ETKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6coLBAfc+EJux5NAFUPLRm6MFXZFVgrn7xyHdlblq58=;
	b=SQc5LhxAhYR3Oq6OaKlxahic+jxuDa1ZwKRmuQNplrM8cjJTL89tCTOfy/5Tid3dckfk
	 N8JdlbogzY5DEhXFyydE9XTDXJq/EIMBp5UM+5go4fXXRWB5Dt2sHPIdK6+lrkw91Xd/7
	 t4WNusvKh9w49LbiMlHHJiZr1z+liB3cecl1JTv7sS5oER0njk6S1fHsb3ZPhpSTtpbje
	 QybJQnK+jlzg9d05K3Q28vsGWc9vhetw/C1HbjC9vrsDceEGaXwAssC/1YMLdNr6fgG5y
	 jP6iSxjr4aSEKvfTNZVQLv80Y3ZA3qeJoDOeja2M82vDj0cgGhv5XXhjlhLAxdkffZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3+GMlFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80545606A31D;
	Mon, 14 Dec 2026 20:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3+GMlFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937A71F00936;
	Mon, 14 Dec 2026 20:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280680;
	bh=6coLBAfc+EJux5NAFUPLRm6MFXZFVgrn7xyHdlblq58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O3+GMlFefBoQmxfsbyfdCsQCmaQPOqMh8pEZr+4JS+p7bFAn8dEqbQ/ErtiXYs0Y3
	 EqcbEoLPP+X7k++bQ+iuDm70ksTZTWz7qmIlMQR/P1NzmdR4Us53oPt+AO65Mo60M0
	 p/mJXTWZ0+HYZ9+ltPlpVcxnv8Imk6LyXeSkCciY42fxwijS0+nSu9d2LRQ9fz5ag5
	 XsgAbrGTrNDltLMjDCvHjHyH76ux0Q7WaOuctWOT/RIw9TeSaeYalBi/O9HgYL6VQ4
	 pTSW/GIDAjuArg2fErhjsai26HCLJDsCSHTTxyPQVkuHeWkfHQAl6RGoTto0QVuo6A
	 JRExgIjYfYoXQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	oleg@redhat.com,
	shuah@kernel.org,
	kees@kernel.org,
	luto@amacapital.net,
	wad@chromium.org,
	peterz@infradead.org,
	ada.coupriediaz@arm.com,
	linusw@kernel.org,
	kevin.brodsky@arm.com,
	anshuman.khandual@arm.com,
	thuth@redhat.com,
	james.morse@arm.com,
	yeoreum.yun@arm.com,
	vladimir.murzin@arm.com,
	broonie@kernel.org,
	ryan.roberts@arm.com,
	liqiang01@kylinos.cn,
	mathieu.desnoyers@efficios.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Jinjie Ruan <ruanjinjie@huawei.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>
Subject: Re: [PATCH v21 00/15] arm64: entry: Convert to Generic Entry
Date: Mon, 14 Dec 2026 20:37:28 +0000
Message-ID: <179727306863.51775.9042831426559903758.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111114225.3977243-1-ruanjinjie@huawei.com>
References: <20261111114225.3977243-1-ruanjinjie@huawei.com>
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

On Wed, 11 Nov 2026 19:42:10 +0800, Jinjie Ruan wrote:
> This series converts arm64 to the generic entry infrastructure.
> 
> Currently, architectures such as x86, RISC-V, LoongArch, PowerPC and
> S390 use generic entry, which significantly reduces maintenance burden
> and improves code elegance.  arm64 already adopted generic IRQ entry
> in commit b3cf07851b6c ("arm64: entry: Switch to generic IRQ entry"),
> making it the right time to complete the conversion.
> 
> [...]

Applied entry rework to arm64 (for-next/entry), thanks!

[01/15] arm64: ptrace: Fix spurious pseudo-single-step for PTRACE_SYSEMU_SINGLESTEP
        https://git.kernel.org/arm64/c/681541382f94
[02/15] arm64: ptrace: Check rseq critical section before reporting syscall exit
        https://git.kernel.org/arm64/c/aa4c66fbe7de
[03/15] arm64: ptrace: Add syscall_enter_audit() helper
        https://git.kernel.org/arm64/c/c4b657232dfc
[04/15] arm64: ptrace: Open-code seccomp check in syscall_trace_enter()
        https://git.kernel.org/arm64/c/49ff9c76fea4
[05/15] arm64: ptrace: Rename and clean up syscall_trace_enter()
        https://git.kernel.org/arm64/c/4ca64a6f89b3
[06/15] arm64: syscall: Invert the exit-path flags check in el0_svc_common()
        https://git.kernel.org/arm64/c/46e56e3c8ebd
[07/15] arm64: ptrace: Pass thread flags to trace enter/exit
        https://git.kernel.org/arm64/c/c89076df648f
[08/15] arm64: ptrace: Extract arm64_syscall_exit_to_user_mode_work() helper
        https://git.kernel.org/arm64/c/e824d30b9191
[09/15] arm64: ptrace: Only run syscall exit work when exit work flags are set
        https://git.kernel.org/arm64/c/19ecf1787a93
[10/15] arm64: syscall: Use exit-specific flags check in el0_svc_common()
        https://git.kernel.org/arm64/c/5c43057b4503
[11/15] arm64: syscall: Simplify el0_svc_common() syscall exit path
        https://git.kernel.org/arm64/c/444e1dab64cd
[12/15] arm64: ptrace: Return bool from arm64_syscall_trace_enter()
        https://git.kernel.org/arm64/c/a4c1912170f6
[13/15] arm64: entry: Convert to generic entry
        https://git.kernel.org/arm64/c/e968c1aabd14
[14/15] arm64: Inline el0_svc_common()
        https://git.kernel.org/arm64/c/87b3ca0d7762

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
