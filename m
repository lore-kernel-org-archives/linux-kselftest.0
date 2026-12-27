Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798401798;
	b=bAVA1MxMyUNnHjI4jDfZ4rObtTbQ/8+OvTcSEdRL26Enx4V+splcAEKiXvnApzkUgvuz
	 2Mjgnd3ZBwQjy0HT63McTuoC10oHfDAWabG3LYpusEBnXtN2z48ocP4SzP7Ov3cEMtxcV
	 QZnoMyUOcncCf6TvhBZJzxphENh3bNHgWIKgQfONmEVFAnwOya4ZleY6jdc2HYr5aUxV/
	 dIPA8FFCDUyy0/toJbXx4cU+0rZmfRPgdsPCuXYAsXoN1yPhjiCSsnE1VVf620sKnDLk8
	 Id+a3k08mD+hIono78alxIFV2jAUa3r9Dzq3UsSC4lbiHnqzODgh8sBsKwEfk9Ze1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798401798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8BxiK3tYy9WSDl/QJsdZQCMm4tWOqjTBQxJlr0mJojE=;
	b=YWQfV6nLC8iuPFGqdL3ErYJ0f7Vst0INlmw5GQ8rYiRaq9SK/cRVxGp+q2DH22aEvGFW
	 kkkC2fKlj1Jg5q5rm8prhkJFkCk6/RO2P/myEQ/LjX52uPaHwpMUxWP6YQc7F8fBtDH4M
	 mEXJO9jv+bQeAbut3KabRLZunzdM7+7rqP5ImQe0AV0aYFmem8nChL8aQf4Y4k5RySFFI
	 uWZ8qSEmfCTKRk4tsLUwgu2y/R6U63589QOlwc89bffsyr8s4DnctadXipsgZH2WjQVky
	 EsKI/d+Xyjt+KH/fbY6iIpYnT2GAAx4tk4b3szW7Lcp+YrEl7LC1H3OllhEP7rTtDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ja5eOiJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE672606A31A;
	Sun, 27 Dec 2026 20:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ja5eOiJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C921F000D9;
	Sun, 27 Dec 2026 20:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798401798;
	bh=8BxiK3tYy9WSDl/QJsdZQCMm4tWOqjTBQxJlr0mJojE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ja5eOiJLja35K/6dtLLacn9t8SnTGuFk3kY/ohW0abL5aUWsVIx4lD1UZSx0ai9hv
	 KtxiXoE8CjsIulSwHZIQ5JyWVB4FufH0K3Lkipl3F3E6s7+HW1+DN3k6vfjBTUJgiP
	 8CA76x90LkWtAyKYcpj3F80Ks9ueIj1wcAf002V3IrALwQIcCW7mUAk3CKqLxuD7n2
	 OEv67PDvesiAABMYVBvgwti0gfvMdwqnbDOeh7JmcRiR2r9l5l2oj4VLZ4futAnGoQ
	 9uPAcYyg/r0isZ3TiMv66QG3EGw+sP5T+1VarmsrPKbzFxi4ayOFzn4cNMFNYSDw48
	 0UIZyhc1wSmtA==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: install _common.py
Date: Sun, 27 Dec 2026 12:03:00 -0800
Message-ID: <20261227200301.1514-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227-selftests-common-py-v1-1-a2bf148ec641@gmail.com>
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

Hello Guilherme,

On Sun, 27 Dec 2026 19:59:33 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Tests that use _common.py fail when those are installed, because _common.py
> is not installed:
> 
>     ModuleNotFoundError: No module named '_common'
> 
> Add it to TEST_FILES.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.
Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]
