Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444593;
	b=Eh6a5anqE5FSRf5G+b+T1lv3Z6GbXXeGCgKHjoPc3BFHjKwuY+JVfVCZOo8YXf0ev/fT
	 fBwjY44jR46jhBh1YJlpu4NTqgLdvK6vgX9CCbNWSIs/splMosPjEoEBf+Dt3ANO7Xlo8
	 XCGZI3oOJp4RM8LAJcWwXYwgklyvka4fa5/ye7p8QJ6ybVFzTbd3oVh/TWXN+NwLg2WFY
	 BLEAsQxsg7Vj5hErkKcmYyizxHsYgxR6Dj3MV4326hmL4EZtY7AIKlowqwhRQXfFbkrTD
	 CWfzcE6HEWm7YSpb4prPhPVDwqzLnAW7ixB6f/nLYtNVMy+yfL/35O12cXpSct3Y8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
	b=eaXoFmXTNsywDmw/x9aRohOVOfhsLAOLK5PILnE7I2M1pkZq3OqJ+19G0HZWRtM0Qc0r
	 GIkCfIOUDMJpPd5XDWdqO71+gN6up+c0spzDZi8kJ7Cx2IijctiQ6QICKSQ3GDGvF8Nr5
	 MDKNnV+5qlY9R+2B9m2cHrlvuNPUu+0H1QANh8uWNkMGa+aAhVKivosdRdQ8GgoMTw+oJ
	 ZjYdpp4dgwjYZBPGr6LMuGzbEH6uq39wlURkD4gErAjCkmzmvMoRVIS9fBCsaOZrovwLn
	 l94wGYURA0KCYEjNX9Sb0lAPB268tUrbGIoaxF4DmTicv8O3pMOsKk9iU7HcI4n5eTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E5A606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 04:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E5A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso642577a91.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 20:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444592; x=1797049392; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=tZ8A1JXBRqxCG9u0LySDqU/Wp+Y66bPhMnOyETyhW2zzcoagCBJ0WfgYsy4xM6p5zX
         pKT4KlWSve21rgBzYodrV5uR1P43ZLdNseDoQlRv2FlWtKUvifuictSAe+mnHNuJEpb4
         /S24xoqx6wmzrxEe6YFqhedNy7j9XtzcjP986Krr8PSdQxXwfBbZFcSJA3ob6FS16D4I
         Tx1eRjHOU2Cvx4RrhBszEhyCowi91kxes33Z3TTGfp9ldSQ0nMoo9LfKQxONbuSD8Y3I
         eTiQxToh7BpErcDBAIeMj4+gMxWn61YYPqgj2jk5laV/sU2s98ZMZbTnd7oxAQREcyqG
         cjnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444592; x=1797049392;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=oG4NDGNd6F9cenW+cCCvz2V7mvNaX9iNNJHXHP3vQuENs1+sMVTTXxkRrmAn8vIl0R
         ucoliUW5vj4D0D1P8dvL3ZUUc1Y9xPjfrnMsQYZUjG13MSv7tj4oM3rQiyshEni7NToy
         f5WkysYiV9XTrFJ1UVtLNvI3pg4OYrjh32fH8E/XKhQGLLdOvxs+JOgBQO4hlH4Y2BQz
         xrC/9brqqE4rDr8crzSP+OwzorK1sdFR1s7P9gte3T4P6Ddp18fHp7PCiEQ566Y5XHaL
         hjDlB23ZE7BjVeK/VUbPvyB5+nJgBsUnQBu0Q7PIur0IMJlRYjAEKmSAJE9gfYNuR7aZ
         l83g==
X-Forwarded-Encrypted: i=1; AL+hErFYCGTSPQmTR/IY86ojHL+mB+xWBcpBDmaHm42pHawQqbm6jGiWapQXqMjAlYa9dXpFWDkOH5BZkljxVNVteFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEstZRW7jh/Igf+V+pQdjI4udLROCGsdDbkhEOjpbIk8mN8XjM
	y/wXC4iYKG3RXSL7uqLhnzSrG1g6ZcULXSaSj0vfksLjJ1O/og9l7EWR
X-Gm-Gg: AZFdTZeSgTIX6UCluBQiopZ+y7LpEm2DF7KQrg4l2ZBn0oMyyqDUN/GIHyeSXrtVcR2
	ESNwmnupGrVNBCHm7eUnUdI8JsgbwAtiAajzS31Wo4vEkMfNrduI90T/hkQaIH67blcyfawjDgF
	bN4g+S1CyvYvUVOibP9b8BteZtRGtQwrOqUPVTE7yyFoJ1kY+UvMMhPSBEG8ZlJ5MKoKnzppYhl
	pe9NPK0Q9mRJiWHJjYHxuyy14/4W/l+VcaKx3alDedpk/RXHxTQEw3+ZPqega6NUVdVOu01UQ8R
	kmfrrkc68pbSL8S8dntm/No3G6RaK9lP6N70Qqzc6DjIAKodOL8A1wxlWB5a/eTPqdcN1UCW0wo
	TxQbslah7nu/sKGDkygJkrJLkkB9Y/jR3uIOGUKaLh8jp+UR2LXZD+cygLG3y6RSwokljmIUMdf
	KysoM4wybcN75SxxbvIbsWxRFxoiaZPOkNavrP2CvGDQAtl5W61aDxU2+bvDs7bxLVVJNnqKBkU
	NpNZ+5qZUfhIsI7g7wBfFuNUV+K2/FKLjIb3unOSrC7Msc0TkTEBHstMkRzJoyGXqRjAaVIguZk
	ijev4ZBBnrF6UXifwACw+2lOTLG4nn64zkNidJWf1YqBKHcnVsRN3aEIbr0etKX5KPOma+G9KQO
	JqKdCWzXx7q2P0fyKEEw41FQHZfxYFyH4boA=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr3479546a91.31.1796444592089;
        Fri, 04 Dec 2026 20:23:12 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12170591a91.16.2026.12.04.20.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:23:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:23:10 +0000
Message-Id: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>, "Thomas Graf"
 <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tz2294@columbia.edu>
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Herbert Xu" <herbert@gondor.apana.org.au>, <mt4022@columbia.edu>
In-Reply-To: <axJF-QDb1VlRdOLl@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu> <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu> <axJF-QDb1VlRdOLl@gondor.apana.org.au>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:47 PM Herbert Xu <herbert@gondor.apana.org.au> wrote:
> Please call it something more obvious like used_in_nmi.

It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
with the bit set. With lockdep a prog on the lock_acquire tracepoint
runs there and in_nmi() is false.
How about "reentrant" ?

> But I have to say that I'd rather draw a line and say that rhashtable
> should not be used in NMI handlers and if you guys need that please
> design your own data structure.

BPF_MAP_TYPE_RHASH is uapi since 7.2.
Are you suggesting to copy paste the whole rhashtable logic
into kernel/bpf/ ?
We can, but that's silly. no?

Can you live with the flag under a better name?

