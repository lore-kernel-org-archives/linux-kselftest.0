Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142462;
	b=zCv3FawXdcm+Abxv+o0c9WX0Mcp5QNQRUIEYFkiHrkKhb8MvLFXgmgDG8czAz+ysTPQB
	 ugl+w6ycnLFwimXaowDIiUPzDjaiNo/1X9HVSOVem9pJ4gLUiSZa84axrBrLCdg7cdxdy
	 +4nyNwL0goGkWBaRbtVfw7BQ9eibeu2omsruxGs+qHIwtvMo7xdp5NnFo+aDQe2jeuv7b
	 6d+N7fmpRJ6X/sgjz3tkhXGuzKs7F4VzRc0gMCCENsEWbwWji9g8cUx2X3T/zk5rYg9WT
	 tIwdnuTSfBj5y9mTBhwY1XUjw6EEdvr0gniLcXlJWHzF5eh6pRVTLFQ2ul1E8b95O1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142462;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LN6m2s8L0MtOr4VoLaw3yNST1jQEDCMenRqBM5Bmh98=;
	b=JsyITRK65E5ciaSH74g9ankWDxVESXaOBIyOVym/kFZ/WvzJz3ng7w732dwvasKQHEm7
	 K29xcSJpwAfOxC8PFOsOjOthyw4PR+3RUzWoexlQPhzwDKdnd6PgLxhRCskwerbeWLp8M
	 FtSfBH44NLWGu21pHobdmgeryQnV+5LLlgT7jfvYNF4G/iQBJI8kKtpFGF5kXQtehwfpc
	 Qh5hYP6RkwDWF5OBF0pWR5JHbvAbohvy51RC7Yis0lQPkAe6KinbnRFR4xCX0+jFGDkrB
	 gVmYUtvoWRDqdFtbir34cBRPGBed05sK2mN7qF+RyJ2r7PGIUTsEaB5KUyRKW7BofLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEcHcIPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E843C606A690;
	Tue,  1 Dec 2026 16:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEcHcIPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA631F00899;
	Tue,  1 Dec 2026 16:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142461;
	bh=LN6m2s8L0MtOr4VoLaw3yNST1jQEDCMenRqBM5Bmh98=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NEcHcIPIQJlcG/ZxvaPPlIB96C7wJPFn17yMA+hLZRYJiv0Nd/3dqKqFCWYDlD3si
	 O/MBTDU23QS/2F8W3ozf8SoeJig4J8kKYd7V3abnYYFHYKswMKodcZTo2Klo4XEZID
	 YYfHCz3/KII/leKUSP1tj6WMv/y8Aif5E7Nx/xmlOssN67E1DIzJ/LBFI74VZYD4M2
	 PFGNLooBVpIUjEvqN5Yk1lwvgvS4WtgQlrHdCYAS29vLtN6Dz7raNUREt9Eeqp4zdu
	 gSGQ8jpJjO73xAbvvt/blpwIO21ja76lT7f9kMe40TC6r1pNTyhf8l1zoS3NT+Rs4I
	 9vd/maydPWbcg==
Message-ID: <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
Date: Tue, 1 Dec 2026 17:27:34 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes
 are denied
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201162600.42818-1-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 17:25, Nikolai Dokutovich wrote:
> A write through /proc/self/mem into a mapping that is not writable is
> performed by the kernel as a forced write.  Since commit
> 41e8149c8892 ("proc: add config & param to block forcing mem writes")
> such a write is refused unless the writing task is tracing the target
> task, the kernel was built with CONFIG_PROC_MEM_ALWAYS_FORCE, or it was
> booted with proc_mem.force_override=always.  Commit
> 599bbba5a36f ("proc: make PROC_MEM_FORCE_PTRACE the Kconfig default") made
> the refusal the default.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config.
> That fragment is merged into the kernel configuration only when it is
> requested, so a test binary run against a distribution kernel is not
> covered, and mkdirty and the ksm PROT_NONE test then report failures
> instead of skipping:
> 
>     not ok 1 write() failed
>     not ok 5 ptrace write failed
> 
> The first patch adds a probe to vm_util that reports whether such a write
> is permitted.  The permission belongs to the kernel and the calling task,
> not to the mapping, so the probe takes no protection argument: it maps one
> read-only page and writes a byte through /proc/self/mem.  A refused forced
> write copies zero bytes and mem_rw() reports that as -EIO, but any other
> zero-byte remote access reports the same, so -EIO can indicate a refusal
> without proving one.  Only the two decisive results are cached; anything
> else is inconclusive, returns allowed and is not cached, so the test below
> still runs and can fail.
> 
> This is deliberately not a check of errno on the tests' own write: that
> was raised in the April discussion of the mm/config fix, and checking the
> result of the operation under test cannot tell a policy refusal from a
> failure of the operation itself.  The probe isolates the question, and
> the test then either runs unchanged or is skipped at its entry.
> 
> Tested with this series on x86_64 against a kernel built from this base
> whose .config has
> CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
> CONFIG_USERFAULTFD=n, CONFIG_KSM=y:
> 
>   default boot
>     mkdirty              pass:3 skip:3 (2 probe skips, 1 no uffd)
>     ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)
> 
>   boot with proc_mem.force_override=always
>     mkdirty              pass:5 skip:1 (no uffd)
>     ksm_functional_tests pass:9 skip:1 (no uffd)
> 
> When the probe causes a skip, the test reports "FOLL_FORCE write got EIO
> (CONFIG_PROC_MEM_ALWAYS_FORCE)", and no other test changes its result.  The
> name is a hint rather than a diagnosis: a kernel booted with
> proc_mem.force_override=never denies the write even when
> CONFIG_PROC_MEM_ALWAYS_FORCE is set.
> 
> Changes in v4:
>  - Extend the skip message to point at CONFIG_PROC_MEM_ALWAYS_FORCE, as Xu
>    Xin suggested.
> 

You sent out a v4 way to fast and created a mess.

-- 
Cheers,

David
