Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006706;
	b=pwJ7aTkXISVixewQTmj9k4fm/5gPmL+iaezkzxdYw7YMwPfqLKDQH811IStMtYwufYM6
	 H2Xk+UVyKqbkm1HNR2H5/x4xnXd+F+VM628+dhVO82K/GGe9WvaBJ9PYs7TyA6M7/piDi
	 QND2J7ip886MrebWfTnisUASbZj9x21qroK7g+Fg/aapbg/LCZNmBfD0MmgB1s2jzqEt+
	 vHcTePqUoO5EQ3xb5LQdD9j3fEYzh64NE/c8KjlHZjCYIdyUXpHRH9iTSOJGss2nEZJhn
	 QoIuFM7lZIjVkd4n3xJixxuuEX6kZrgQQYwTtDSrYxfqZvRlubbaolqwrRLh/XTf1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006706;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=C4sGXxye8LaSqLp2yzsXCNU2ZAweHV/JLEEpFdyjrEk=;
	b=mGxnqk+dnq+IQjgc20NKIqSyGd5mvpBX02FJuHyn8bgvU7UhrHpvcT4mBeCLd2EaFMtL
	 tSqFk1I36D0x+dFDTNeewIzVADl6nH4w+UpKn2VQz8qVp3tl8qfNPQvX5AxXys44A/nGj
	 z8xyasZrpKGCUSUfpTrH7gvao+VlRglFTKxy7jLTROZNoYESWlDw3NOvqwHGevta4nOUQ
	 VNQZdJRmm0iurqYTEfyCJO0DCij+K6pIffcbmfSrnDPtRA+g8efjcCR5mSsXF6w+90fxc
	 7+QNKLUFmb9pV+2yUJOIdz1Gea3qDRGAGlZ2vv3dZ84V53VvnCmyNQlbXT7lBQ6M/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MxWRyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334B8606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 06:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MxWRyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89741F000D9;
	Wed, 23 Dec 2026 06:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006705;
	bh=C4sGXxye8LaSqLp2yzsXCNU2ZAweHV/JLEEpFdyjrEk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j1MxWRylZtqQR+6T9/yxmV85bwhtf/CJYUChdPGwgQdcQXkq4gO9awP/bHnzlVnWD
	 m6/Fpu3qWLbpJOX9buVcq3CGt9zsG9mChIeVNGoG3BdAmN3spVZ7+ycS7GTuKhXteX
	 7mPGtnom9oy4PEhUlAbFENPlWSsBNLX5QlPATjkNYcHIVu2mqmVFJyD0YJchsz0vGV
	 4Qklx6ZH1n/YwY4IGKS2CmIOI6yK2MEW15t9YBqtm4iV0/Bulip0RkZ0z7mDeNhxU9
	 9hmWjsVrOeerKDLnGl6ieaUW6JFrlIf7YqLHK3IwTcqMg3Ia51/N1Lj/BG5qmGMRyD
	 H5chHvw14y6Rw==
Message-ID: <eb774f10-e148-4102-9d2a-466c2a04a79f@kernel.org>
Date: Wed, 23 Dec 2026 07:18:19 +0100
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
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix
 memory leaks
To: SJ Park <sj@kernel.org>, Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261223020430.95602-1-sj@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223020430.95602-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 03:04, SJ Park wrote:
> On Tue, 22 Dec 2026 17:30:41 +0100 Lorenz Barta <lorenz.b.barta@gmail.com> wrote:
> 
>> Check for NULL return values from malloc() in child_memcmp_fn(),
>>
>> child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and
>>
>> test_cow(), and free allocated buffers on all exit paths.
>>
>> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
>> ---
>>  tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
>>  1 file changed, 52 insertions(+), 12 deletions(-)
>>
>> diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
>> index 3264a82857..2c0df7f625 100644
>> --- a/tools/testing/selftests/mm/cow.c
>> +++ b/tools/testing/selftests/mm/cow.c
> [...]
>>  
>> +
>>  typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);
> 
> Seems the above new empty line is unnecessary.
> 
> Other than this, looks correct to me.
> 
> Reviewed-by: SJ Park <sj@kernel.org>

Yet it will be ignored during the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

And so should you, because we don't want to encourage flooding us now with
non-urgent stuff (and this one here has priority < 0 ) :)

-- 
Cheers,

David
