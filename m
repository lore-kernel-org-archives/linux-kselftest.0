Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124557;
	b=u2KIB+Z6xcZxIUbDXLwXE/hHbZ0JXRAbhtclbgbWZjOzA4c+7Mld+0rorpeQvI8ASPbr
	 iyd/JPmkj2bUdoFihv5s/5Gg/UJsmd7NAg1dSKAi7mzRl/72LfegKtve27PZMbVFYM2gi
	 YLqbWXotnjSk1Uakw81VnCeTYzRf6K7/n19kySYzp3AU1QIlhdbFfyvX4/CNqZMBlZ+7O
	 rMI8Y3soEGYOqQ9iSm2tO2sFHUWb9hFBrJZnecLrZfm1AeMRBJRjLDmHlJ1B/dvDbkTur
	 AAMaqewi5P6DRrl+O7MUW0hGfsu1zIOV4igWvdMQcE5PqaNrYukbLOFUfC2bprL7G4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
	b=10fo1TjdTSIGv16Jr5p3B9DvKVHhU9wVV3hEcn0HEA34NpNdrzZO4JXgGavHGrH7ryyC
	 Vplze0Z4NoqSTwftrra+J4BaByIP0T1zxzFSAkfsa+9GUAynBAx9AY+7HgP8/7vPoV55b
	 wwJptNWwwe4A5MeG28hF53XEbDL5dmPnX0h3ffvS6Q3/37XexT1tYcgVJvfiNEjL8F6LX
	 BGfoOQt9eWwuq+OATwLxCHNx/8TE560ye2cwzUS9qlkBcHTIwI8W/iDebRSMfsFG/l4J0
	 meYkRBC9dfdUalLo6WepGO0nG/5jKJt/2QtzCxGnYA4g4cU+9hWXzCqDA6XYwA5hL6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKoZB6j4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B46606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 15:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKoZB6j4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso320100f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 07:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124555; x=1798729355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
        b=bKoZB6j4wVvkzsqE4/MGSjVa+b72n71kghQIqsf9evyRDcaNsoiJ0kcGiQOCrBlF34
         ykp1aUO0sHuK6dMA1t1lKu5uha3CsHjdKr+Uqwin/7D9MNW8gDsFGZlb05g7zZEt+6H0
         IV5/ggs/FICtvs9KOf+OwpaGmHoAyOS4Nc+SrISoJt+EsniZcU0EI6sV+2tFu+ZQnZj4
         6+IrCfLAF9A6p5yDf+L4bWnHNdGk6zzjWIvbc3GsdIbq28tN7EEdMI+wQEZBa/422DT6
         fdl8sShKMjUKYvv5L1DsF8md0qqmtCkGHFtz5Gj0KmketoRyiBJIwrvoScQwYFwgMRrZ
         OE7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124555; x=1798729355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
        b=tAuacTJp2OpneKov9AFEscPaoE0YHkzZbbohYCbFPeQIKgtaHvdXyyoG/p/fVZdHDX
         4dFqvXGI7iEtjZKvgpRfqYdqnEl9vbZrNv3NdeKoJvRA4H2N9DrFDsjHc9Xs8Mj+/Wh/
         nge9QWNwgrq/0nm1rAuvaugMIsUkzQILgt5P8ZUlUl2KcB532302IdeB07RfA5QUzwIt
         NP8++y7eWbn4Xx+4ntNjAbZNJ1EsQSIov0H6DhCnbZrmDMzeuHkexUhIYuRolheYLthU
         irxBr1edDlD++DpAVRJqCff6p4YsAwJFYHLexurt9gM2pB/dIy4w+I7ru4rifJ1auPyq
         6gWQ==
X-Forwarded-Encrypted: i=1; AL+hErH4tQ/RahsdZhb2UVmbx4liqMgiZgHA65C/LpkUTKzc56uufxQE7hTFBBK+pHZyJunUkRa0cE/Uei6maUBHkOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkwM6D51s8AKOsAEMk5aYU2NXWgrT5CbXDl2f9553DYEjI+TX+
	zEwihXC64NJXg8jLysbwsZgfFbVx8GIzF6vT65Qoml2oTXZWJdlRYY9Q
X-Gm-Gg: AZFdTZdPomzWFoYRfER/a9nnQqMokFNJygM447rJiPtYRKYF9XOxdWI1SVTZ+XGhdW0
	1cbi/WweBDgJ8gjIB6/TbqK0mSg4RB69FJCYDBiuGvqb2V45VFV6hsqU+HC1r8RvjHqiTAAbaYs
	yLuKo+kO1JrAMYFAX5kbFzaySOPX1cbfUEVBaDgYW4rD4Qu9v0NGK8OaTkyofWtkyU+AMw6dRRA
	aCT7gwdqCGZOpZRzElHO1DdC4xeTW4Xu7aoWjS+yxII1Srgc8y7xw4++gTz1dN/oifsk7ryYph1
	rVc5GYRWZQfbthUdMW8nbi2wCEyTk7KPgwyu0d1N5G7UwaCyvFj+1gHDwx1LzJf0wya/wjvlK2R
	wty55cebYItdBeQqzQ8lfqzlZKxi7V2j8Rsz53xShS6n2lexmUozWwtNYzHsmuYlPbK+YPypK9M
	4Qut3Pp2kwxlFaq9/rDL6MzrwsN0HeS7ev7IBXXqYPeBkw0UdsDWnNFOE1w87yPNIG7btsVPcEE
	KP//ggnTBfF+NpSj8zDrTVLQ7h0ItfQilMPY8wqi4eHTJC48TpqcXVNdbubZllCMSygnBQzALIA
	XffXbH6R9SQV59+hbhK5X/ut330XY4OH1we8fuWsaSOpb4BTIb+RTxHqs5sotohTkv3E1vk5DgS
	PvGZy
X-Received: by 2002:adf:e00d:0:10b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4effb7a611dmr12110795f8f.5.1798124555422;
        Thu, 24 Dec 2026 07:02:35 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm34463511f8f.12.2026.12.24.07.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:02:35 -0800 (PST)
Date: Thu, 24 Dec 2026 15:02:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261224150233.07b3d84d@pumpkin>
In-Reply-To: <20261224121351.2748-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
	<20261224110815.3d13a9fa@pumpkin>
	<20261224121351.2748-1-danishkhateeb03@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 17:43:51 +0530
Danish Khateeb <danishkhateeb03@gmail.com> wrote:

> On Thu, 24 Dec 2026 11:08:15 +0000, David Laight wrote:
> > Not this patch, but do all these strncmp() get inlined and reduced to
> > simple comparisons?
> > Otherwise the code might be better something like:
> > 	if (nptr[0] == '0') {  
> 
> With gcc -Os, which nolibc-test uses, they don't get inlined and three
> strncmp() calls stay. gcc -O2 and clang do inline them. So your version
> would be a bit smaller.
> 
> Danish
> 

I just fed it into godbolt with:

static int strncmp(const char *a, const char *b, int len)
{
    if (*a != *b) return 1;
    if (len == 1) return 0;
    return (a[1] != b[1]);
}

Somewhat smaller with -Os.
A few instructions bigger with -O2 (and rather larger overall).

Moving the nptr[0] == '0' check first should sill give no code
when the base is a constant 10 (common) and minimal code for a
constant 16 when the whole thing is inlined into the caller.

I do think that some of these inline wrappers are getting a bit big.
It might be worth compiling a nolibc.o with -ffunction-sections
(possibly for each separate program) and getting the linker to discard
the unused ones.
Compiling them all isn't going to take a noticeable time on any modern
system.
That will also solve the problem of printf("...\n") being converted to puts().

David
