Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112774;
	b=WHqDtm7zt1W4tHIRJkZn/LGTkf7ItXM09CjOi5vu9SYabLPKy6KBg33So0nwwLILF18z
	 Sbmtb322F8hUoC8MGmNclxM0wmyZqQaDZQOtrFEOiWObueXuMtcLT5gdHTnnycEOtQxrJ
	 4jlWEV70+4FZ8bEZmyaEI72OITpJl4gux2ogNpb3NiGLWgzp6291mK1eS7016Y27qZ5gd
	 V7UKMtMpfW+EfZ4LSXmTPX1uKniRBQs4RWC9wjGGasKDJdLsQ6FfVJbBxFg3KBm8g81TC
	 1m9rd16n/Kcsqt6RLDuA8a4UBi/pSS+6WiRDK+NFIC8TWrd5ejby25khL133llocvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112774;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=;
	b=zNJ3zeJUvdPqBIiIWkQCZ/BwYSABwk4TRxs+jiEUisMnar+oSZSfC7ntEz8IWNrOWM9g
	 Bgep+LnWJZVLI3w0F56OE80VLuN3vTdzUDfnv3YBE/bY/vy6T2AV5j9EmDECLGhmK4y09
	 EvMYmc6pnZH2IGWDpLi7BEy8X+MUp/whSHmq3KNdZhW8deItp9UYTw68CBc9nSr5tLPey
	 xDMdQbiWF19laVGp/UKRRO/XduTog5hq+uh1IUgZ0bpNYMjPn6WigZEa+zRuHDVjuIaYm
	 vz6I+HoJ7pigeuMoxMnte/RyrsDfebm9WzEsRH7/8HefMTFUDBf11k2KMuqJ5HpTJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU69CWSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E240606A326;
	Thu, 24 Dec 2026 11:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU69CWSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF51B1F000DA;
	Thu, 24 Dec 2026 11:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112773;
	bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nU69CWSlTQEyS5Wfs4zUmuDtA1cu8f0ZrMSY5J+jPFfRUpghq2oT5GdNAcvUlOgDc
	 cB4lvlE+GrGyAvmgcv2Ul2nl8SyCObtPn5fPWfKZJ/cHNyruHevbFpES3kU6RK1LLQ
	 HL9YO480PjLO4sCh8Tx4LoLebTl5AAgFfi3inUby6a3uCCYYDDWceFNznAz6clN8K9
	 kEMOe41hXjh8Z7oxHWvXPBY+iS12hKPtODM1A5F1EA/NIECKyf+G1vFPMyeRNct9w5
	 CEOWo5oQHeSeURE5K+Sa+gCGY1lk8hCW+IrAspiGGkZJy76kmNupVijvPrHKOvjvHl
	 TS4NFG9qhLBVw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 03/18] selftests/liveupdate: Add tests for preserve
 and retrieve user argument
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-4-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-4-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.6488676130386092791.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi David,

> Verify the user argument support in LIVEUPDATE_SESSION_PRESERVE_FD and
> LIVEUPDATE_SESSION_RETRIEVE_FD. Add luo_session_preserve_fd_arg() and
> luo_session_retrieve_fd_arg() helpers to libliveupdate so tests can pass
> a handler-specific argument.
> 
> Add a preserve_memfd_with_arg test case to verify that memfd
> preservation rejects a non-zero argument with -EOPNOTSUPP, accepts an
> explicit zero argument, and remains compatible with callers passing the
> legacy struct size up to the token field.
 
Maybe add a test for E2BIG as well?

-- 
Sincerely yours,
Mike.

