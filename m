Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592480;
	b=ubyGLes382aqEI18NWawvD8+V3VWiupYcNX6zHjIaQ+aZmSXhqqgBjZyANjqBs4zD8Qd
	 CeATi7x89LzjzvaUaCw2fBhcZHlRc1opfwuaZtHD1c3OOaR2Pu+F/kpeMY3pikITZmuUD
	 6Fq5sN6HMzvL7BLwPXvqlgbkF3IHkZdKGLr6P68ICwIIOv8qgfulmsbPm+L+JWkY5fR2h
	 GOqM7TptzEAQiMUTM/WjF/ZfWaNnEDooyc45yhcA1TMF6hvh24r5HsCQqitzatzpAs7Zz
	 GC8ns0AwJWzWgzvhH7Kkej9sUEtnH2UQ7akZbCtA9WA4f4E5EOBoYbvV9M8i4BAacRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
	b=uNl7lxwi8NANbTxPOWi++iqIRK+ZyoulWPKNCK25b3K607NVs9hE4nbcxB91lqlFC/ci
	 /wv3pMxl1STQY+C0WwYlykFNm8VaTmzNLflUhKwusDPjzkPNkaN/j3YvbvJKUcFIV0SHW
	 koLOoATJYVlUJSLFUby4zUpTnhZp1pefIjvZoeexigz2VqieCO4lECU6eCmITxHU/NFx6
	 UEwA5xn6B8Q3ucdsJKkKFG2rGGBue4biFTVY1dPTUMfbefRRBsslrMMvOPsauVsKUmGQd
	 Pt4vT987hwjlibuqUosgSch1hZvrc2q5jUTCbTV6ZXZR9z4zVqKa3/5uZapfyUvujEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D560606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 21:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D560606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso1001075a12.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 13:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592479; x=1797197279; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=ZV5b71RKClT8H0qiLgkzdXqxW4CZGeudre+V20XXU25WWvw7Lc1JEPJVEzsQXR4pbE
         I1zARY+8V2tqCZXuCV7S7Jvh2A53gc+h6uJ8FWloexYU/EN5Y2cIZA7e9s03FOBDxUsY
         iG6E7vG+z1nJ7m+L7USJ4u40t+7+nFmUPH+vOd6Q4hamLhmpOcBJHA38Kv0o2yXkL4BM
         BQmp/8w9Lhqr6EypJRVdfd7phCWNROVmVa/3a3CXcfYmVntnBP7c89s4oSvsv4r9oGeL
         vK1/rl5ELCqVHE+rTXbh6OnCFqMIGLgGoTI1pOhXYb8suDHSf5ua/yhVm+AYixAnplXp
         qyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592479; x=1797197279;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=HZRL08YHLj29dTUXlXeZfXtcrO22Vvpeo03BXVdF5diDUvKqsfhfkvIJ6hMFnXaINB
         H6BL5F8AKVvrZ+x3m2h4COFzner6nb1Cx4gC6w8weWOVL8R4ij7jaej2TrcbOI6A5lfT
         FZcrjQwGf7NB08+InGjldG0V0cWUAX/8mtosPulOMdDqZv7akPh5fGkXFIidpYIY9rms
         7rqEtRSlO1i/BTD0jR789SM3F/5kUQXrChpU4hbGeNSYUQ1N1pR0IjwiLWjUeCJ4A65F
         3QY7gyANByDUEKhHdIrSYQeALR8n4YE1n9TXSd/2e1HpLWnXw63PpNTucIDx6RbwjPtc
         gtqg==
X-Forwarded-Encrypted: i=1; AL+hErHtWQQyFUDFWFY28/J3IHT3m3dwicOwAzQnC5MrtY673zIn9aV1pgqhL0hLJjZMb+bKeSxRlRonL1bbrOfY7R0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeGx5BLOv5VRv6UF41MJzJJVjirqdzPVwjHbzPVwQugO81SLIG
	mF2ygecIe5g8Iat9a8ifzMc2Y7icIjAh4lIbVsX1EdPXfWIx4FAFZk2M
X-Gm-Gg: AZFdTZfDuSxwGNacmBcMmLuDfoeYqIkrXSDgB4JW9lt6yOFv67WoNH/pDdFOERppbd2
	VsIaD6loTiIE0whTVRekR9ljFQhKC77l9OBUQWGhY7jRT8rVLd2NSWAPtZsAvJKNGHMy2hjyijZ
	TOnKcDsxq3rGuAo2UCBES/ESJKmYT80JxPnoloYTLfdRk2Yf7GkXIR0zaT2uzE+02yuHZM/b+HT
	fvFV0k77eLNPQjhw10ghiqFL0kaWQcYpb0XCaucu67TC6UiR/x8+VoMeguF2di9TzqMZCAva+lc
	D10h0Cspsk9EjL6kAtWo7agZehA6j0DOvLPTTFftIishXV/xXMCrqJS+m8QXzMeNLSvM1AbIx5F
	Uea9eNNAwB02QHMqNLDPe69aSsPbaWKxqyAzhVB6z8xm7ouFDn5CZ/oJDzZ1gYEhiguB1ZqBG1p
	/LFX0rOjDCXIuzCZMfX1OKqsLgT9xAuj8tpKq0DtIOIO7YgTMys7YBpEmA+aFe3/AZPSxx0sEcV
	V93rPlRdRKHk62sq7/MjIP8TNuJfrg2QYXZ6M9bBbPfZ657Tm7At5deOM5v6jR6nuDBZKhxyQDp
	rfoiL/X8/hZ3MnPs+afGbrt6l2iquLt5OZgceogRkuVZmtgdjZ5umzq2GVSic6GzSeTHvoSgXZk
	5pRaEV09g21vQFlepL/0b4tRZBupJwJSKqg==
X-Received: by 2002:a17:90b:4990:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b5e053a18amr6717109a91.7.1796592479181;
        Sun, 06 Dec 2026 13:27:59 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm5805041a91.1.2026.12.06.13.27.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:27:58 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 21:27:58 +0000
Message-Id: <DNDYVQI3Z4Z1.AUFZATNHSSUN@gmail.com>
Cc: <bpf@vger.kernel.org>, <varunrmallya@gmail.com>, <kc@kcsrk.info>,
 <ngs@cse.iitm.ac.in>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <yonghong.song@linux.dev>,
 <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
 <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
In-Reply-To: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>

On Sun Dec 6, 2026 at 10:48 AM UTC, Pragyansh Chaturvedi wrote:
> Hi, yes. The attached files are not patches, they are the bug
> reproducers. The patches have been sent as replies to the first mail.
> Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b8=
51bfcdc1510bd57f054b404089fd516

Pls do not top post.

rebase and resend properly.
