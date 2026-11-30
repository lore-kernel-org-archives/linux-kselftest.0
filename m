Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037408;
	b=1w3IbDbcJn9fUr+/b3jQO0HxsRXfIt0vcZayq4sIwZOB8OJT6p0BEC0pSvqqLTiib9F+
	 GLlzimCx3i3rdqoM5PrGlBVAAr1JOiBsEdblkfSqZxNTR+Y6d0cSA47dp4FQ5JAwezyfi
	 kyH0JAQd8QaMbyB0eIH1k3JzWoOQXA3rkUXbgecH5m/O9wxeYBtycxG3aDkLq5WdaNEdt
	 F0dWiw5m1SBe4KIpALv1R+NSf6j4TJ7bwMv+yBLyo/qlxHWBl1UGAP4bylBr2Ke9nT9ts
	 QDmyNu97PxP8edO0zNFP47RCyHehQXKJJzgr6P3Qbk2v/B3XQVaBgDX9gZZmgW1Q+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037408;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2HH0YjloFpL7KtWHPa7vFsZWuUSeFCQ395TeUxVaQjE=;
	b=yTXO9NKsyAQAYOJFxE2t3P3k6K19qj73UzNrxQ/N/3PqOjAI1cqqQdMpctu5TKGLLWzu
	 AtLzbj8AagWlO+CDqzd78s6ifJMXcrDLW1Ek0Faz3pqt2iek1HzWektWJJ/cZgiANfnjv
	 hpfpOXTBzaqfW6eVFadTM4jb7gqQUMav1oTjgWrsMcsTMlXfWKxxz/rMkhstuE6DkVDi9
	 95lnXiDLmpUQyADPgBdTPKBauRS9/0rfy0RUDTKt0K+TQc17rbP1LQSRUCvt+ytT8a1ei
	 4levwxyRckibi5WzXrbc4BSnkZ1hlSBwDX8ol4nlP36LwmR5ykU+p+zkHkxM4Rzo98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okDMJJSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D14606A327;
	Mon, 30 Nov 2026 11:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okDMJJSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645271F000C1;
	Mon, 30 Nov 2026 11:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037407;
	bh=2HH0YjloFpL7KtWHPa7vFsZWuUSeFCQ395TeUxVaQjE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=okDMJJSrraLiTn8fSTPzY9grze4gwYVEid7mQ5rCSBygQdhc6htqh1LdZdJwjeqng
	 pYA97UacW6J1LupSIoR7W9zqrRzlKfuvpGl2DgEDG3R41DU7rS/MSrOVI4dNj19sW/
	 5A3B7bSF2vv+PP6gKWoV3DkSpZgixvtNRixaCVr1fXPg/oqxd4L8f8V4DVkLYniBw/
	 VlU+jtpVehwQcixDLT4xD2Ond2qMsasNFKfMUnh+i3DyqE4cmVoAN1XQa4SaWdEUY6
	 YQR/wV/G4JhGipJyfd2LShPW1Q5v3xjyYOTv7IiyRNWWdozreN2psG2yJqQsAr3f2p
	 vIXEqSaseX/9A==
Message-ID: <5dc75efc-7141-4e6d-afd4-00699a62dc07@kernel.org>
Date: Mon, 30 Nov 2026 12:16:40 +0100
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
Subject: Re: [PATCH 1/3] selftests/mm: add a probe for FOLL_FORCE writes
 through /proc/self/mem
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129040025.37113-1-ndokutovich@gmail.com>
 <20261129040025.37113-2-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129040025.37113-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 05:00, Nikolai Dokutovich wrote:
> A write through /proc/self/mem into a mapping that is not writable is
> performed by the kernel as a forced write.  Since commit
> 41e8149c8892 ("proc: add config & param to block forcing mem writes")
> such a write is refused with -EIO unless the writing task is tracing the
> target task, the kernel was built with
> CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
> proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
> PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
> so it is the common case on distribution kernels.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
> for dedicated selftest builds.  That fragment is merged into the kernel
> configuration only when it is requested, so it does not cover a test
> binary run against a distribution kernel.
> 
> Add a helper that reports whether such a write is permitted.  A refused
> forced write transfers zero bytes and mem_rw() reports it as -EIO; any
> other zero-byte remote access reports the same.  The helper therefore
> treats -EIO as a refusal, but keeps every other outcome separate, so a
> caller skips only on that error and a real fault in the test below still
> fails.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/vm_util.c | 42 ++++++++++++++++++++++++++++
>  tools/testing/selftests/mm/vm_util.h | 16 +++++++++++
>  2 files changed, 58 insertions(+)
> 
> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
> index 515031b8283d..f80188f500a2 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c
> @@ -1119,3 +1119,45 @@ void shm_limits_prepare(unsigned long length)
>  		shmall = val;
>  	}
>  }
> +
> +enum proc_mem_force_write proc_mem_force_write_probe(int prot)
> +{
> +	const size_t pagesize = getpagesize();
> +	ssize_t ret;
> +	char data = 1;
> +	char *mem;
> +	int fd;
> +
> +	mem = mmap(NULL, pagesize, prot, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem == MAP_FAILED)
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +
> +	fd = open("/proc/self/mem", O_RDWR);
> +	if (fd < 0) {
> +		munmap(mem, pagesize);
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +	}
> +
> +	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
> +		close(fd);
> +		munmap(mem, pagesize);
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +	}
> +
> +	ret = write(fd, &data, 1);
> +	if (ret < 0)
> +		ret = -errno;
> +	close(fd);
> +	munmap(mem, pagesize);
> +
> +	if (ret == 1)
> +		return PROC_MEM_FORCE_WRITE_ALLOWED;
> +	/*
> +	 * A denied forced write transfers zero bytes and mem_rw() reports
> +	 * that as -EIO.  So does any other zero-byte remote access, hence
> +	 * the refusal is only recognized, not proven.
> +	 */
> +	if (ret == -EIO)
> +		return PROC_MEM_FORCE_WRITE_DENIED;
> +	return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +}
> diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
> index b5d59729d432..5b05763945da 100644
> --- a/tools/testing/selftests/mm/vm_util.h
> +++ b/tools/testing/selftests/mm/vm_util.h
> @@ -68,6 +68,22 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
>  
>  bool detect_huge_zeropage(void);
>  
> +/*
> + * Result of probing a write through /proc/self/mem into a mapping that is
> + * not writable, which the kernel performs as a forced (FOLL_FORCE) write.
> + *
> + * proc_mem_force_write_probe() takes the protection of the mapping to try;
> + * it must not include PROT_WRITE, or the write succeeds without going
> + * through the forced path.
> + */
> +enum proc_mem_force_write {
> +	PROC_MEM_FORCE_WRITE_ALLOWED,
> +	PROC_MEM_FORCE_WRITE_DENIED,
> +	PROC_MEM_FORCE_WRITE_UNKNOWN,
> +};
> +
> +enum proc_mem_force_write proc_mem_force_write_probe(int prot);

Why not KIS and do

bool proc_mem_force_write_allowed()

?

-- 
Cheers,

David
