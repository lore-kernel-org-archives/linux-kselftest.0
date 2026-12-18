Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622397;
	b=0SEj+hz725R8U9Sb0Sd4sHMDQKPJ0kabKONHjmjXgbSrV4gWZG/Fc+agkO2YLrSCsckn
	 V2qePS4WIy3TvGX2gOuknXvILriIdxxpvBLqI//NqddUP0g+MWz26Qsk9QdqSiprz5E/l
	 8uBJUYKk84fdgKDmcfrjMiwsOWojkhbWrNR1nFMv8Yz3BtgoUxt1WFYwLHcbe8pBr+6Sw
	 35bbi9Kc/kAaCmqVkhtYiekimBUscM1yWCPFNFvwRKs20b6k/bKz5XNWVLThucBYx5N0f
	 /ZsxU3ZEidyI+q4cLm0uOFR9mb313xHysFWFAESU6niJyoRufB/iaCXLlUb3FDq21aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
	b=RwGUU4IcFJqqGsDOS1fJo2N/yCXuhGMGzBI/qlTK5/POR6YfQMg9qo8kFxMeXWedfFcJ
	 9UXkaQryxecBXPsiF/zDA2Wr0eYHKy/7cLUnESmASdBL8DcYjvINdRU7rNPH7DhMcTsCz
	 ieqcrjtT031s465LJohfUqZVT6+au5t35aEaVDXZRAQFi0lT06pZVFqUtdrzYdOJOP7KV
	 TR4d7fuTHxUA2ynpJjqbJtruISHSbfL7ZSLNXE9qt82q9KOe5jIwUthbnk8+g9PDdJCpZ
	 I+ZGQDDUKA+cVrEcT4Jepehu0Veuzg5PvWzxwClXGf22qQQxHdBkfl1Gmb373hzJffw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2xufuqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B8F606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2xufuqE
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53644b28706so26461301cf.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622396; cv=none;
        d=google.com; s=arc-20260327;
        b=eGp06xVrBI/0wS9kHDK9WVP79ba0RsEljhajklC0KEaMwE+sUjkgyRf+Fe0cwyH79z
         b8j5f6EoENUFdPYulCOwommAkUlQxNqQQCxFevW+yDlTczW/vzoeoGiF43VgPbRdDoTA
         mt5BRBdCUuhX7EQwqdSBmVrvD3XVAthmQlWuHypiMWzrBPOrouoFGVuY6Jsw0GS365FI
         pp4V/WevXGsrpqNOKftwxs14iHYrkkrstRwgNNlQFP1spTadXn4AOrbxd7gK+yJ8wUi6
         xD+yXWTs8DPxgcL5t4jgJkZ6TqqT49D6YfIRzEYtk+saM/gaN3KWkzyKniWOsgpFYVIO
         cV6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        fh=HvNcRqQHuz+ppaPqpxZzQ+mJBC6mvDM8xfRj0xT14Gk=;
        b=iLCaR3rDGID7cwXqV5Co+aw4dJYhCXRMOrJpM7scllSktCsNyl3OJvgS7KXnVbS7cc
         zca9BtIfUWw+7ePtooD9ZXSxqAnlwPAm8M0nmWdgkxQB0bYxSjqTR3VUtbNE3L3O/vov
         ulJk4roZax6Uv/WASVcxg5PzgJ1x9Ai9Rysdm6mD9VMW5QUeEASrNsx79QnxDKwd2yDX
         ZQifiGOzgjTo+9UwRqBLbSWrLB9D2hWU/s5Nmq3KDbGdlVCSetEK4xpy0pvVkj/yQsus
         y0fIIhO+j0CWpyuV5fh3oQJmplkMzCblUVDIjsEF0bEzPdJx2Lf7ELqXe/P7KSRQpQrC
         LzZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797622396; x=1798227196; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=m2xufuqEqNn915s4eRoa4sM+XLABiVXnIuL2ygDdkEGDjYbqbqcZPpamPKU1xtn6Fh
         68r1l5tRj7MWsIYJbvZnUdzJPSX42m20goVynAsS8KT4n2HCWOBFAnsrm2T/QY9mQUjd
         08CehzcEQgj6BSOcukxvTIllfBNKuLnQIjrZjRBble6vd6tAq68sI7rHjegBKGz1vUhx
         M4KzzdkPitb0CrVKQAAExle5IV1Deup663KFMf4HFRzpejIL6wWoFwaiDH5RsX/b7Tmw
         UIKFZ/CD8W2MWPGb/NzBBpbXQ/zMF+vJe7kElsDk4DJ+iwsWqelgeRn3XL2Vk/QFhF6N
         FIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622396; x=1798227196;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=fGuOz8xbsMWKGmkVVYuSFf+u1IfjadK3bqqEfjI/c+qGndNKD6VMUWmOdtbRAa7Y/5
         mJAdiUS3OhE6RXngc18WAZ0vKtNxTDBpqlctQJSR59MXkOD5WCI9vJczmcTEaL5YZdR2
         IYWN74yCk4ArsHnv3XsoNxKAZXowxeVjgBjpz5WP47/Jy0pRWHPT8GX1JZQCf1W4eDXl
         shtUsCpmfsx6Yn5gwf9u0Kh4Z+cikiAq7mW6OspSz/rIlx8a4T9LjFkvW9Aqb57nLCQh
         2rBNuDcrmwFKlEhMQtOKtXpweyp4xf2DovuMocAQ5hkxKNAbBHSC3cxnbk5d6h96epB7
         zw3A==
X-Forwarded-Encrypted: i=1; AL+hErHOJ19iPMe0EasAAoimtxRR0bADIAIh2RbvnpgMpbwuYFRZyn8HXHu6/t6GoE7dvjr0d4rjI8b0WW/JwrU8sSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOTQBLV4lY38ahJ3vwsRv+IKQ9BRLOxZnBlcS5OWReiBYUlDDK
	WKpLym2rws6DxVUdyaU25yVjRS60PW0+jXOUARlGSML0yBn/3M0Djx2PtfN6F3VKkxwrX8TWlyH
	54NH6ofLaDW3v00OdPum9X9qKVBGQkPpuQ98oE1o9
X-Gm-Gg: AZFdTZfaR6cu6dfcPjj56/vzCHr/h6z6O+V9lTDKEAs+Tz4xchqVC6ad27ZE6xFswd1
	tmXbhW1WtaVaO+8vWXMulH3MFlvxCNm0cemvSwXarQQyYtKkwqh8m4wnEAWWGhKNtr78nh0l0Wq
	HYGzPB9C9Gh9R0bTDvj8XU/IXVlQ1hT6hjlK2L1it9p2BjdJk4UTf3XURDCVjdXrtDEYH74qhiv
	GYd+WlTcHIi0ZpPyy761QmXpuld4M2FYAlDd8vt8lJpGPbZyHx22AFpa/D/LD1nkzMsFh0V7MTO
	OxT6dbnfePHPVGMi3j+c6Y1JdSfjwLnv7J/FRCmmPvgU1Tmicf4kjAmKByUSGf8/79Taqec0oka
	moW4v9/BeFL1763Z82n3cYMaNlVbI7GeoGegxZQJ404v1QPkNLynTMd/CwAwWvk/ic3nUiCjt+3
	b3HItGeKF1S7urxZzKCKXWaji0LZ9mZwQ1nii36iHcfNW5sg==
X-Received: by 2002:a05:622a:99b:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-56050a1eb0bmr108312571cf.24.1797622395249; Fri, 18 Dec 2026
 11:33:15 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:33:14 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <20261214110452.500509-1-joshua.hahnjy@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com> <20261214110452.500509-1-joshua.hahnjy@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:33:14 -0800
X-Gm-Features: Aa3M54qkD2nquwz0Yqdn1iw8nSkdXnl0dyTsRrVDckVnEKNCmqi6536QiRHZr20
Message-ID: <CAEvNRgHggx1ep0JgYcWJXg1hcCnQcpBY5di=6gVUeNXJmgda_g@mail.gmail.com>
Subject: Re: [PATCH RFC 00/21] HugeTLB Accounting Selftests
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Josef Bacik <josef@toxicpanda.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

>
> [...snip...]
>
>> == Going forward/asks
>>
>> Given that we're in a patching frenzy now, to make backporting to stable easier,
>> I think we should go ahead with any fixes and smaller fixes first. My series [9]
>> will fix some more failures and the splat, but that does involve some
>> refactoring so if others get to it first, we should probably just patch whatever
>> we can?
>
> Sounds good, I'll try to put some time aside to review that this week!
>
>> What do people think of this testing setup (userspace model)? Keep going, or in
>> some other direction?
>
> I am a fan, for the reasons above : -)
>
>> Patch 1 in this series is a cleanup to allow mm selftests to use min() and
>> max(), and I think that can merge first.
>
> I know in general a lot of folks prefer to see these selftests grouped
> together, but I think it might be worth just separating 1 out so that
> it can be discussed separately. And I'll be sure to review that before
> the rest of the series so it can be merged first (since the rest of the
> series seems to rely on it?)
>

Here you go!

https://lore.kernel.org/all/20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com/

> Thanks a lot for your time, Ackerley! Have a great day!
> Joshua
