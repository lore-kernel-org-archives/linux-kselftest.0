Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623587;
	b=P1EvsAO7cPgAmEblOebbcp+9VvpwEKX//scpzXat9xZEC1JCmFMZ1LrSN6swVx/TsYt7
	 boj7B9w+4WXNoKHi1Tfv3Ng3d7yrrcQAPlTcEtwszjQubq6lirDAUoJ8pfhV81c7E8LOY
	 SDiiVNlOL1F4n34L10dgTzAeGNk0fgLtXgT2mIL2DuJIOARfYErrfy6lX4hXKNoTJyEit
	 ZYK7LZ5rgJBaQ3HhVmrQA90gk0FIlN6aL1Vm4x5G9KMcDMatJedxxBq8F1D3L5MqW7s94
	 p9ZpfS7rh50juSIs2b2gty8Wx8Iup/ymvULv6HpPEnm0feDISsaISOrP5fjO1v/V5rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
	b=JoouIRre96At2Uc2Qm867PP8TyVrMuLV2qOcWESN6ZGHLgTjIrOiNnsrnDRaGwmP/OrT
	 kZDLQcW6xiEed+sgbKYQ312vhDSgXk5vAJWBQ5jec6IpvTjNOSESEosyPdf+fIB77P4Ku
	 LBvsBgxbZ/iadun5URdBjkgTz+xKxxCSMerN+Fh0jOmsaPEHytLqNbT8R8Dfxe3+cPNVh
	 HtrYfwxjq4skTIttDXXVJZ80EwPv18fZZdLvivsuOGgW8FEwFgZN4qR513xd6QNBzuj9B
	 F1ly6cIaBKItGmCeez+YUmympfWX5OGWfbMt2qHP4Hmq6pWit7KWn85rEW8XB7FxUzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wuid6MXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A9B606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wuid6MXb
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923b32790c6so23091196d6.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:53:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623586; cv=none;
        d=google.com; s=arc-20260327;
        b=Rplp/vgBG0lf+7AOpMtxuo5MyZ82ZOv49xnhDnpBOuT/qiL68ZO/tvXmho7hZVVxtV
         vxt+qslIZpJ6No5jDdPQ1VnU/fUbJMt3FMOajaxrKEA6b8hm/ZALe/reeotyRB+95lVs
         OoAx3WzAR6NMG24p9di+0/SlJ71h162qcMPV+3TJpfDKEaXIs+gZXflPtmBWI6Jyikp0
         5WfDm0rcVzMP1zSjdJILHzd9htyiyqAOoYZR6y6qVNjwvIRGPR9WUDjb6R/UiG/kmbMT
         7WMRl1c4p3ZOtvsuptxJMsTgUPpp4pG8dcyImMlBhwa8LmXZIwGKSidB/iPTU56JMZ90
         6irQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        fh=Ti8FhgHtFdUw6pQj33/sxiWwZqlFKckLX8thOGnuPZY=;
        b=hzbSgHOQKDd1jxHElIBkgktKKUzSpKK7SBsSidWA0tqMqU6zSvt3B1VlfBtXELU9Id
         21e1YpESeWn6WRMfIPA+/tV8i9gY2dg4pUMLXsNHCOFbjBDUGSPyzl+peehFJOPMsnPd
         YPgy8AWpnVu7vJRpkSzEMnxjn/oDd0iEUjBo3Yh1Izk/1dw9Sm6LIflQd1GN97FFZ4rp
         /MHof3KYlMFmqGQikTXvtOAF7fIX4h2WIL0U6NMfuN6FaKBKCz2W5b7tFOI8carDiGEl
         wWhGMCAwe7ZDFhkpiin0oLhDoukayVLV36yRu+uBxSNQvBAUC6u75x4Girxa4Z2GtTDR
         kKUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797623586; x=1798228386; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=Wuid6MXbRPYKT7HSL7d0yzEIv7t2pTGJyd2nLu/bOJV/36H+IXp3aIYji4jVQ34zjd
         Z+nLKzLY7Zew0NqkMnOdkpoUICVXyg83Eh8PYNtpDRyLVfjtdw2dvJpkJiZgu+j+xR62
         AcSRINxXa+ZuYvVbgfcyPfpTXgKhCHIdwWeOqt+WQ3JFClHyJno2zw034lgiIzW9XRas
         bNnfFPQr//+vr6De14oZclqba7V5x76Ido9xf4yEY87emV2HRGbzVxr6tZxbl36ZetXG
         8tSJ5Qt53vTwk6YTHmYeT1rhIuCQcPVvG4MrvraPHRF4H7prRdCMjPr0J9vLobdhI6hk
         4iAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623586; x=1798228386;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=PFfR0ABCGTQIrxrsnLIrkMq9TWLS0qDveE3aSTNf1VeUvLlxWm26bHttxZlM23k718
         UId2oNvTBUtLYE63gjukyuDpcBEErubdXyaOLWgKqJstOlq6KEq4GUuL3wrobKns28qm
         9/cJjRmAalHLMgAz7CfZ3svqb9HoRpNLt262xrHFznhbxjsJ3rI47zBndcBGTRySZb7I
         54DY2cu73XmiYV7eUyjfnaGfji9c2fEoYx2n90ED9ABx1Q4knpM7E9mY8V8sYNrCAxbS
         LRWVxMplZfxRoG6f1svbxk6lK1H/bzC2rOUCEtabaKtG874tpQ/R/JvkS4orurjR/1vo
         cn7A==
X-Forwarded-Encrypted: i=1; AL+hErGpBlRugmUnCIwh8j63VXMBTatsw49iPH1s8yzwkME3kSB+oIM/92ezPe5aepRXQ/IN0U3/ohYFq2f5WlNmMxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2lUwdEuwkdDsWF124XpAl6gOItUn15+nJ5er7qqO2AoMvFYwh
	B2NjYJ+HcQk/YIJ9VX3PXeTXA+POrlg2Epb6EWJgofenHOUlX6Sjr1eQm6ymTWMVLXLQFDG5SSs
	LalUhTlf0tpYfgD47BBzTpg9NRcFFJrWP4UB4qJp1
X-Gm-Gg: AZFdTZexQdrV0B7HNB8EQ987jSB25aLudsNZiDf6JIKBEZMr+D9SghUEQ0oi/1ciRHg
	/NtlAt3geHbHfih10Kd8D193Gyikko06Y26IY0OYyIIuBQ8q2OPvOnbc6rwWSMRXN6kpBWIhTP6
	x3grz0BgoUWecIA81cMGtROowB7LJnlFJfhgrqt0obwurrxCWwpe/mN+BGthoCp3Akl3TLZXrhZ
	v+c9PMOByGSg6o6CzJ9qXIb0dxhMBPAEQSiQFdzvZfhIFq7arosElEvZo9jm3F1Dc/MTyO/1Pa2
	OFvysDoYQvtZiGplnNdGUdcos7+2tnAfDa3doZT+g6zCt18z5UE9k1xdpwpMize5/c3CYpZltbl
	uoksLhrwmfFnDBq+4UaZQqt9oYZMDFgKO3+ULv2bM+JtIwtn//IBOdBJO/DGFcm19sWWGzmetlz
	qaL1Y6y/iCCAfuRgd4omeJns9kr+b+AgjR93XsL8JmZJ9K
X-Received: by 2002:a05:6214:5913:b0:921:69ec:ebb1 with SMTP id
 6a1803df08f44-9246044a5aemr59897586d6.12.1797623585272; Fri, 18 Dec 2026
 11:53:05 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:53:04 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com> <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:53:04 -0800
X-Gm-Features: Aa3M54rq6GyVmhWFa5ek2Rl1qplzP3LoWNN6v6Q9Sqwf4oftX3sGufSsk9Am9HM
Message-ID: <CAEvNRgGM8o2s8xrvzQH6tp_CsvRV4ue_ywfMJ8YxrCXRDcCR0Q@mail.gmail.com>
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"

"Jose A. Perez de Azpillaga" <azpijr@gmail.com> writes:

> On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
>> From: Ackerley Tng <ackerleytng@google.com>
>>
>> When an unreserved shared mapping allocates a hugepage using a subpool
>> minimum reservation and then fails before instantiating the page, the
>> error path removes the reservation map entry while leaving the
>> restore-reserve flag set on the folio. Freeing the folio then
>> increments the global reservation count without returning the page to
>> the subpool, draining subpool minimum reserves and leaking subpool
>> usage and global reservations that survive unmount.
>
> if I'm not wrong, with the flag set the entry stays in the reserve map,
> and truncation gives it back to the subpool, so nothing survives unmount.
>
> [snip]
>
>> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
>> +	for (i = 0; i < nr_rollbacks; i++) {
>> +		uffd_copy.dst = (unsigned long)addr;
>
> all the copies hit the same index, so the floor never drains and
> min_only passes even without David's fix.
>
> maybe use a different index each time, min_hpages + 1 of them?
>

You're entirely, right, thanks for your review!

Even after hitting multiple indices, min_only still passes because with
min_only, statfs always returns -1 and doesn't expose the subpool's
used_hpages state (which is what caught the error for the min_and_max
case).

I'll be adding an additional allocation so that we can use the global
reservation count to expose the accounting error.

I'll hold back on sending out the new revision for now to get more
reviews and opinions on the direction. :)

Also, actually imo this test is a little too dependent on uffd to
exercise something deep within the kernel, I think we should probably
use a kunit test.

That would require more refactoring of the kernel and the accounting,
which is perhaps the next phase.

I'm thinking to use this test to check the process of refactoring
HugeTLB accounting, then as part of that refactoring, also make it
testable from ground up.

> --
> cheers,
> jose a. p-a
