Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372323;
	b=HQzERc3paua3IcQ0mSqnD3kQTfB8obOs4S2KG3QC2kRDm84ONahs/sOupCLVkjZBAznc
	 PK7P57ngW8kYY72bT1lGtg6cpFBQ+msM2g+RZ9vS4LpKVYHOT4ET2aoAPXecNs8sUUBYP
	 4oyIzYKaBaT7sYBKA/PKKKNIcko8Oo3qpbCXXT1S4SO2V4tYZXbYbvZ1QG9N5hlKjdXfH
	 vskrVL5kVzrycKhuNVqyct0w0Roj+nUKN+ajzOkcegQLgvx2BrzgFAQioCJzBhRNMuUxA
	 KfEkPvV1bgvS+XEQvLlfo/lUmaWHPzDNVXFBI3LIuY+3FrmrbBrQh7vlfItZ0PG3pJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372323;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HwljIBJNK2SIn6qfoiooN2Kgb/HNIQ+xa2nm4Z2NtJ8=;
	b=CxaJk/qiOPgkbYfmMwythw91nzV4fUzPKPejhyfdeZPLqqWPafivBpVYjQWk0loBPe/I
	 FgslmJMnv9fR9YC0yYE8xdZfe+9fPp3bBQb1I86Y+LKPx0brT6W7C2ZNoohnWNXfhCAef
	 vcXKT1ER75sjhzJX8405WZam5uV7TH8E41hn2v9wNTy64IPx1ftT1/MI7Mt6YEfWyBQYf
	 1TgcuTRQBpqVHRuKVVTJEVnq0cDN798036IZ8+Lvt171o69vRpEZm5AfFTDpx6+jNtWvN
	 68K+0x9Gve2OaqFWXWvqldBlAiauSL3ci8hu4lQf4rm9+zR2STFSpjvmmb2Pv1LENww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=XVTmUaBx;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F964606A31A;
	Sun, 27 Dec 2026 11:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F964606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=XVTmUaBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798372320;
	bh=uicFxwD3bsKsyZNt70aMsVktHKlSH3Fw7Xrh9jkZqto=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XVTmUaBx3+yn7WvmtLhHaivapy5OCQpUtHifeR7vWdc/70zCke880kxiNHImh1yZP
	 MZNBoaFEcahjvstw+aq5yEuk4+AOf1PHCVV4ecLxwpkEI06jo6mag5x02S4TbBBfN4
	 b8uEYrgtWAn+L6t37hzU6ZkWCbrGBDfcb+MumB24=
Date: Sun, 27 Dec 2026 12:51:59 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
 <20261224110815.3d13a9fa@pumpkin>
 <20261224121351.2748-1-danishkhateeb03@gmail.com>
 <20261224150233.07b3d84d@pumpkin>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224150233.07b3d84d@pumpkin>

On 2026-12-24 15:02:33+0000, David Laight wrote:
> On Thu, 24 Dec 2026 17:43:51 +0530
> Danish Khateeb <danishkhateeb03@gmail.com> wrote:
> 
> > On Thu, 24 Dec 2026 11:08:15 +0000, David Laight wrote:
> > > Not this patch, but do all these strncmp() get inlined and reduced to
> > > simple comparisons?
> > > Otherwise the code might be better something like:
> > > 	if (nptr[0] == '0') {  
> > 
> > With gcc -Os, which nolibc-test uses, they don't get inlined and three
> > strncmp() calls stay. gcc -O2 and clang do inline them. So your version
> > would be a bit smaller.

As the compiler recognizes this pattern then it can already choose
whatever tradeoff the users wants. So I think the strncmp() can stay.

> I just fed it into godbolt with:
> 
> static int strncmp(const char *a, const char *b, int len)
> {
>     if (*a != *b) return 1;
>     if (len == 1) return 0;
>     return (a[1] != b[1]);
> }
> 
> Somewhat smaller with -Os.
> A few instructions bigger with -O2 (and rather larger overall).
> 
> Moving the nptr[0] == '0' check first should sill give no code
> when the base is a constant 10 (common) and minimal code for a
> constant 16 when the whole thing is inlined into the caller.
> 
> I do think that some of these inline wrappers are getting a bit big.

Modern compilers shouldn't really care about the inline keyword.
They have their own heuristics when to inline functions. Which is why
we have __always_inline in the kernel. The 'inline' in nolibc also
serves to inhibit unused function warnings.

> It might be worth compiling a nolibc.o with -ffunction-sections
> (possibly for each separate program) and getting the linker to discard
> the unused ones.

Most nolibc applications consist of a single compilation unit. This
should not make a difference for them. Also we try to avoid forcing
special compiler flags on our users. We could have an opt-in mode where
nolibc only provides declarations. Then users can build their own nolibc.o.

The functions which are required to be out-of-line already use manual
section attribute (and 'weak') for this reason.

> Compiling them all isn't going to take a noticeable time on any modern
> system.

Agreed.

> That will also solve the problem of printf("...\n") being converted to puts().

Which problem specifically?


Thomas
