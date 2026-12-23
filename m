Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986441;
	b=USujakILKrcWMQJJRlxlZ6/fTPSQI4CSH4qcRXBzJiiGpMvS0xvx/1egkyLz/+mKmXAW
	 yZWvDV7ztFAHyxr/F9QaTmywCxrE3Bv3D42RXaUR/OK3A0dRupzEeGJ5pbHK8wJ1HneFU
	 TdFecJM9dIhc1XsDB0ow2K+AwRHOR2Fe0gWINp/Y8kcQ5s/H8ZhYf5f7zdpvEJQ3D8wVY
	 Md9bf4BHELfi7WTtycXr8RwVVvNonm6mEN8/59TY8m6XDl2jFt0QlVhuslar6JCEUWD/v
	 cxhs6HG6wHAHLGssR5vuQiQuV4XlqJm2BNi7nU55wsQFhG26lYDBAIRvERwQIR+8igg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
	b=c6RhWERdU1GKqzobztj+aI3aqoBiBWyFbANGtVpBmU5i2/6AAZfMwWaIJvUoJ2WGDpWm
	 GNkZCxF4PwRcB5AChNLNXgridx2dqlHEA9RzcabG3jn2k+y6lUcoGyt0zuBPOWS+TcKzE
	 kI4bxoCG+Hbc2Ky4vbVG+/+2SmFEr/Xgvhl7ComJMzdVDyCJsejJXULno/vK+FyuQaPH7
	 a/2DIkrLAWx+vEK23hFHw+TK2dknwJ+Zfv3PonednbuckmrrYQW8DpSMlesWzBGBsIpFC
	 DwiLFvFm5Td42mcCA57BY3dkcTlgm03zYB4nLUOQNoTjeF1AOL5XbmXwX6KR2J61w0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLOcEzOP;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BE3606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLOcEzOP
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso663971241.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986440; x=1798591240; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
        b=jLOcEzOPi+l8nLOYgFrK4vcKvTh1wyxoTZlVgYHnaovvsR4kpIJB9KBqvwIDtIURdw
         BJipAOAGGBMDyqAwUDFOmTFEAI9OCqFZTA9nJBWpB3Yo1JdF0we76pu+spXDa9xrf/Sw
         oqVCnv0RduGCVeTsxBACweJiBQv117FqEY+qxC2tFGOfSwUxSRp+QRWN2JnzEbdrXiYA
         7boV91gcnk65WfKg8upM51rZ0MeqhEWswY80gn1S1eU7rZ4ZhIyRRRtiV0QLKjqug4NC
         7CwNouq+DBM7nnWF2DBX4JDMhV5Kdno80Xx8b8n1i7Qq0exT4PApnd37BJqcTbDbvOFd
         MA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986440; x=1798591240;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=089edMGNnGiJPVAFK/FOLbzvMH27Z27lrLp+oS/VPEU=;
        b=FmZKEaxWmLXL3QVm7QNEYEKrhUKT76R5fHBufO+he/9ZRBIGJs54MyRU3egv9pJGwn
         /bLy3ZMDWHqbCNq5dyF3SN+QNN8BSD6aGG42tKaWCQQk389VQfWXJIQWN9v/jZ0IZ7KY
         gJ740w/p+DgOhu/4NWnWC6cVKy6C2wJQGcTqIi08MgSBsE6X5qRiVjecK766McKmrDKh
         cmnMtBx1t0b6d8lBEBl7IxkxnHzBGRq8e9chZrUtwy6+srSQrYMD9fANBChesDroheUD
         G27xH64TlG4DaEkmjY01g25jU8ZT/CegzTvjTZTGj/s9i2CNOGcJkJ55z4h18KsBTsAy
         FeKQ==
X-Forwarded-Encrypted: i=1; AL+hErH5EkmCTw7/0B/iZA5o0Zxkh3YW1wQ2R3jvvjHWSXL5w4wWVXz7SBiLDLzqXD55QvNYMVweg0kAKKOITB1hgS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8bwm0kut2UOUm4oNUhkLogmTMnTSfKU+gZPAMXqRdj6oPylDK
	J4n2pKuKnvlPjkLKrh8w3XqR4pDE2/CCUgTTHiWCTIC57/lsxk/IcBkr
X-Gm-Gg: AZFdTZfpKCUXSPKFsReZcG5fCPk4Nq+5A8obp5mwxV22L8b4sEOC9J0ak/TIDzx8J4E
	j3lvOe777Amq8KmVHcLYwDhqc6InqrBp4QcbFP9Eu1TG4NKVfhjwF1JMJt3nF+hJVxD8zbBr1Ed
	zbwI0i8ToZ8/Xh0ycZNsVaeZf2uH8rRTV/xVPZV8FPHC3CHeD9QdIIZIMQXfdzjw+Ri/2sLKtQ5
	knnXaIYbUalinA5z03HtAWTi31hvdqSBZbIil/T0FaykBi6npi40qlsCa7TBTF+UD2p5Aevgccr
	MjF/1oE91cEr5eRwOsmnXBVM8pkYhO+cjKpZU9FYcSUg7RW8BvZgncS1V0YDo4QVBPnYGF5A5+g
	RiVb+kotPAZrsJ2EvBFyw1LR9x0xkQcwSbgX4MHJKKsZSYiHzlYdO8cKqpGpmYzB7v/bjVpywv6
	klbyX/VsuOvbZ+VcvKVIcHoGN8Szz6e1nmwAuKCSh1yGjf1P5E7NlUxXFLULnSYrrs91pIApZa1
	w2TqlCvIBRUhc5TAJ+R8sC74HqQJvY32KaBZghSiw/VrDqDEgVImToDomhN6uvFKANJNXEj1rV3
	nQRAWZKnYrPEKahS3VNmN8x5+WKuRKbM4h0y+nZwfnS2kK8YqTFwHaGbwbxbQZijJgq3vsfUW/L
	4YhMURQxCdwi9wJHQcGeDYcxmIny0cK+wCUYOMocF10UcJNa3STNPYE8tzVGX0bJqyDHTIzWskQ
	==
X-Received: by 2002:a05:6102:f8b:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7ddbffd91eemr1560066137.8.1797986440175;
        Tue, 22 Dec 2026 16:40:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922cfb5sm3147884241.4.2026.12.22.16.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:40:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:40:36 -0800
Message-Id: <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack
 write at a variable offset
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261222230743.19188-1-priya13swarn@gmail.com>
References: <20261222230743.19188-1-priya13swarn@gmail.com>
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

On Tue, Dec 22, 2026 at 03:07 PM Swarn Priya <priya13swarn@gmail.com> wrote:
>   volatile u64 v[4] = {};
>   if (x >= 64)
>           return 0;
>   v[y & 3] = x;
>   return table[v[0]];       /* table has 64 entries */

The example is contrived. It's not worth 170 lines in the verifier.
Change one line and the series still rejects it:

  volatile u32 v[4] = {};       4-byte store
  v[y & 3] = 5;                 BPF_ST with -mcpu=v4
  return table[v[y & 3]];       read at a variable offset

All of them load today with a mask on the index:

  return table[v[0] & 63];      r1 = *(u64 *)(r10 - 32)
                                r1 &= 63

llvm keeps that mask, even without volatile.

> syzkaller-based generator of BPF programs. It is the write counterpart
> of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
> stack" (a read at a variable offset); the two do not depend on each
> other.

Patch 5 also handles u64 arrays only. The same mask works there.

> - veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
>   233,325 load with and without the series; no program changes in
>   verdict, instructions or states.

So none of these progs needs it.
I see one change in 389587 progs, and it's a selftest:

  prog              insns               states
  ----------------  ------------------  ----------------
  ring_above_spill  1029 -> 1008 (-2%)  530 -> 515 (-3%)

Focus on the cases that real progs hit.

pw-bot: cr
