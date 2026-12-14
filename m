Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280685;
	b=1DykLVb5CVdbP0V5aaumL+n1N+usKhC1WcAQb6EMc7oz1+0NVHOOp07NKadWf6pDk7an
	 URajBdqGjLyU/czKOmS/ZtCCI7WtEqW/uWVMsz6GdYE0mMxiumjlAeW4Eg7nVJcelmTCG
	 fmQkQtRTj3NwWt3dIrEyEhdtUN5ZqYAkdpqEfgNndQrniVtF7XAsaGas+8fVLryVJCB2I
	 fVEOy+7MHu2RwAYlTVc8LVBEZNMuoLGmlQgM/OkRbymZI5Ys+44v8RFoSpSKJ9xg9GNp+
	 gJatsF8NeZbM3AlhjvrVUVWbQjp0HIB35e+Y/uVT7ellISQ6Ohcw5Reyj995Ay1JyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ysAK0UXYzDLXdyPbYZdwafYbUKkzi113JN+oWxq4vSg=;
	b=mHtvkq0DzVMponjVKE9k9Jog9L+8bkBFFA6lVaYvxF6O2KTtu+8UFdGNsbWcaCCU9QtE
	 xCDMvJ6jfOXbezCrla+3MD15gLffXIJ3QhAviW6IsRz/j/LHGrWBdBjzJ9F0OOh6QfY2X
	 kGOHB8Gd76hWp24ZoiyBz9pAJJcXxjLC9qRBTiwYX1Ensp7aWS/SZ2AHVGxr422nhxeKB
	 05QwjLiG1ksIVzR/0UKq06NMK9xVJiUcngzK9PWbf+B0tdlsO+3VGEbfMOG9B/p7QWNt4
	 p0zujKqIxelWwkZypkizRFoSPJlKEtZeXC0BLh9pPQ1n+TUKOPg/noC6JgIUeaTJIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In0Kcxxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5B6606A31D;
	Mon, 14 Dec 2026 20:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In0Kcxxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF721F00936;
	Mon, 14 Dec 2026 20:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280685;
	bh=ysAK0UXYzDLXdyPbYZdwafYbUKkzi113JN+oWxq4vSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=In0KcxxsAa5hkp/sIBtwMsbmJFRwLvJmKmKYA4s4nkf6xSRcqbJdyZzO4vhhGMsAk
	 2iF71yyXZwh+KhjdGCTHBY6RPvWQdSysAuncAyVcitBtRbXzXCdp59TAmnpfeuJ2Ft
	 Yxs5qOFXMfWbzPQkoTDWNqLM2NYK9NfztyzqWV0O0KBnxJ7bi6GZehHtfkiYZI3bFP
	 SHDeScwSZg4ekdyVn+lF8ZYtMfGGCazlaBHw/d8OLQRGaA8t4D7bmXC51T7a50OVD7
	 s4JNVgpRgKV7+4laEsztKTuKlVwJEeye7LaDrjswNYFhg8Hb9nfABYJCnqJ1ood/oj
	 UNtEoRCwAbI4A==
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
Date: Mon, 14 Dec 2026 20:37:29 +0000
Message-ID: <179727323586.54263.7007415632310764428.b4-ty@kernel.org>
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

Applied new selftests to arm64 (for-next/selftests), thanks!

[15/15] selftests/arm64: Add ptrace single-step and rseq syscall-exit tests
        https://git.kernel.org/arm64/c/344b57a4f763

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
