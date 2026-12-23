Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991478;
	b=JEi9DKB3I4UBjYrLVqkKaiuYtB0yVirXuBJgAwKIxGPjt0RW/ex9uNPBXDFm8iANPznE
	 0soHWYNtYtOuXlcOgTfLNC91oGDarDehgQGNKA2+2XulfVgPP9bX24/0c+qKa5KBfRI/7
	 18GsBcxuwS0wTXpDxeEkWPv3vHY++2RBezTOK9oN2Ug7Zn8RkZPr37KAZMOoqIKagmXcu
	 B489bGa3YaoaOH5kirUDKacFtTuKgAp7pH+VSuAL4rnoeTcqJWeol1sXtGjVBVDL8hFP7
	 lPylfzrq4i4yZ6BHWu1jmvzzwyHT0jcGS7lD2CJacyUiF9zGmAZlpHTeNv8I/bhHt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JVamTfVtkmzQE/SYdTHKUnUoaR6Ff/iRG2dlDDhYpKc=;
	b=CGGKWnZfXiV48zwhs9PBP2DFYG5iUXfNMRv8xZa5MwIFglr148Xqo1sJ4Dfs+/VBUXfE
	 +TxzhwACuM6AlAhWQHpwdU1tLKpR0SUSTAYoUX332/jE9sSj0YnDcmJpNZdsSVu/HaCew
	 wD2oCqgH4JqHjCpUfRAzrIc5h5LYgPHEfnN9Q90M+LREwxy3aoKrW0a7Rtslu0UUWGKeb
	 hdzNonao6tqrhIszM3RSRyoRQMmM4naBQgyIpIRxyKB8vumT+YdixFFZJNcDg++A5brkO
	 BHxBLm/crACtsTWdYvlRIGItlMqTPFxbfGrnEjrsLBNqMwUk5lvcL85tVO5n9or3uOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRWpFJyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0B0606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 02:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRWpFJyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90AF91F000D9;
	Wed, 23 Dec 2026 02:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991478;
	bh=JVamTfVtkmzQE/SYdTHKUnUoaR6Ff/iRG2dlDDhYpKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IRWpFJynuvqVNkuEg8A5pQrRid1MKloBUnHJPLyicWIhgiqKp4FNazN5VV+xJB4X4
	 tAchYMUyiTNjewU1K2o4NQnueW/wMQe3XP/43s4085X3khgO00+ItSchcZ3uloUKkE
	 RHBompniozXkrgErhkk2sQ4AX2pdKRzytQHLAtS9i+ti8uzII4UaR8M24kBq9UQTE2
	 BYGQp3Equm/KSiZ/eEcUfg7xwLLsyFhWoNtaatUkKKoci0GvB6MYN011l46ruO1Zyn
	 AD7O9V0ldr2Fg1PpIzIybjjS7K5eIaRUmpFZW0brFHMtowCMa/InpCm3y4ZoKwcvjR
	 oLWBz2R4RJWpA==
From: SJ Park <sj@kernel.org>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 18:04:30 -0800
Message-ID: <20261223020430.95602-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
References: 
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 17:30:41 +0100 Lorenz Barta <lorenz.b.barta@gmail.com> wrote:

> Check for NULL return values from malloc() in child_memcmp_fn(),
> 
> child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and
> 
> test_cow(), and free allocated buffers on all exit paths.
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
> ---
>  tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
>  1 file changed, 52 insertions(+), 12 deletions(-)
> 
> diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
> index 3264a82857..2c0df7f625 100644
> --- a/tools/testing/selftests/mm/cow.c
> +++ b/tools/testing/selftests/mm/cow.c
[...]
>  
> +
>  typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);

Seems the above new empty line is unnecessary.

Other than this, looks correct to me.

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
